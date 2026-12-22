require "fileutils"
require "minitest/autorun"
require "open3"
require "tmpdir"
require "yaml"

class InstallTest < Minitest::Test
  REPO = File.realpath("..", __dir__)

  def setup
    @fixture = File.realpath(Dir.mktmpdir("pm-skills-test"))
    @commands = File.join(@fixture, ".claude/commands")
    @claude = File.join(@fixture, ".claude/skills")
    @codex = File.join(@fixture, ".agents/skills")
    @amp = File.join(@fixture, ".config/agents/skills")
    @legacy = File.join(@fixture, ".codex/skills")
    @config = File.join(@fixture, ".config/pm-skills/config.yml")
    FileUtils.mkdir_p([@commands, @claude, @codex, @legacy])
    # Give each child its own user directory and only standard system utilities.
    @env = { "HOME" => @fixture, "PATH" => "/usr/bin:/bin" }
  end

  def teardown
    FileUtils.remove_entry(@fixture)
  end

  def run_script(name, input: "")
    output, status = Open3.capture2e(@env, File.join(REPO, "script", name),
                                    stdin_data: input, unsetenv_others: true)
    assert status.success?, output
    output
  end

  def test_install_rerun_and_uninstall
    team = "Growth: O'Brien #2"
    run_script("setup", input: "No\nname@example.test\n#{team}\n")
    assert_equal({ "name" => "No", "email" => "name@example.test", "team" => team },
                 YAML.safe_load_file(@config).fetch("profile"))
    assert_includes run_script("setup"), "Growth: O''Brien #2"

    skills = Dir.children(File.join(REPO, "skills")).sort
    [@claude, @codex].each do |root|
      assert_equal skills.map { |s| "pm-skills:#{s}" }, Dir.children(root).sort
      skills.each do |skill|
        file = File.join(root, "pm-skills:#{skill}", "SKILL.md")
        assert_equal File.join(REPO, "skills", skill, "SKILL.md"), File.realpath(file)
      end
    end
    router = File.join(@commands, "pm-skills.md")
    assert_equal skills, File.read(router).scan(%r{^- `/pm-skills:([\w-]+)`$}).flatten
    run_script("uninstall", input: "n\n")
    assert File.file?(@config)
    refute File.exist?(router)
    assert_empty Dir.children(@claude)
    assert_empty Dir.children(@codex)
    run_script("uninstall", input: "y\n")
    refute File.exist?(@config)
  end

  def test_amp_installs_valid_names_and_refreshes_skills_and_resources
    run_script("setup", input: "\n\n\n")
    skills = Dir.children(File.join(REPO, "skills")).sort
    assert_equal skills.map { |s| "pm-skills-#{s}" }, Dir.children(@amp).sort
    skills.each do |skill|
      name = "pm-skills-#{skill}"
      file = File.join(@amp, name, "SKILL.md")
      assert_equal name, YAML.safe_load_file(file).fetch("name")
      assert File.file?(File.join(@amp, name, "examples/output.md"))
    end

    tidy = File.join(@amp, "pm-skills-tidy-project")
    file = File.join(tidy, "SKILL.md")
    original = File.read(file)
    assert_includes original, "`pm-skills-status-update`"
    refute_includes original, "pm-skills:"
    File.write(file, original.sub("pm-skills-status-update", "old-name"))
    File.unlink(File.join(tidy, "references"))
    run_script("setup")
    assert_equal original, File.read(file)
    assert File.file?(File.join(tidy, "references/status-requirements.md"))
    run_script("uninstall", input: "n\n")
    assert_empty Dir.children(@amp)
  end

  def test_amp_conflicts_leave_user_files_and_other_installs_alone
    personal = File.join(@amp, "pm-skills-create-issue")
    FileUtils.mkdir_p(personal)
    file = File.join(personal, "SKILL.md")
    File.write(file, "Personal skill\n")
    link = File.join(@amp, "pm-skills-status-update")
    File.symlink(personal, link)
    output = run_script("setup", input: "\n\n\n")
    assert_includes output, "SKIP ~/.config/agents/skills/pm-skills-create-issue (conflict)"
    [@claude, @codex].each do |root|
      assert File.file?(File.join(root, "pm-skills:create-issue/SKILL.md"))
    end
    run_script("uninstall", input: "n\n")
    assert_equal personal, File.readlink(link)
    assert_equal "Personal skill\n", File.read(file)
    assert_equal ["SKILL.md"], Dir.children(personal)
  end

  def test_setup_still_works_without_a_config_directory
    File.write(File.join(@fixture, ".config"), "unavailable")
    run_script("setup", input: "\n\n\n")
    run_script("setup")
    assert File.file?(File.join(@fixture, ".pm-skills/config.yml"))
    assert File.file?(File.join(@codex, "pm-skills-status-update/SKILL.md"))
    assert File.file?(File.join(@codex, "pm-skills:status-update/SKILL.md"))
    run_script("uninstall", input: "y\n")
    assert_empty Dir.children(@codex)
  end

  def test_user_router_link_is_preserved
    user_file = File.join(@fixture, "personal command.md")
    router = File.join(@commands, "pm-skills.md")
    File.symlink(user_file, router)
    run_script("setup", input: "\n\n\n")
    refute File.exist?(user_file)
    File.write(user_file, "My command\n")
    run_script("setup")
    run_script("uninstall", input: "y\n")
    assert_equal user_file, File.readlink(router)
    assert_equal "My command\n", File.read(user_file)
  end

  def test_upgrade_waits_for_each_replacement
    name = "frame-problem"
    working_link = File.join(@legacy, "pm-skills:#{name}")
    File.symlink(File.join(REPO, "skills", name), working_link)
    namespace = File.join(@legacy, "pm-skills")
    File.symlink(File.join(REPO, "adapters/codex/pm-skills"), namespace)
    conflict = File.join(@codex, "pm-skills:#{name}")
    Dir.mkdir(conflict)
    retired = []
    [@claude, @codex, @legacy].each do |root|
      %w[my-status team-status].each do |old_name|
        [":", "-"].each do |separator|
          link = File.join(root, "pm-skills#{separator}#{old_name}")
          File.symlink(File.join(REPO, "skills", old_name), link)
          retired << link
        end
      end
    end
    user_link = File.join(@codex, "pm-skills:my-status")
    File.unlink(user_link)
    File.symlink(File.join(@fixture, "user-owned"), user_link)

    run_script("setup", input: "\n\n\n")
    assert File.file?(File.join(working_link, "SKILL.md"))
    assert File.symlink?(namespace)
    assert File.directory?(conflict)
    assert File.file?(File.join(@claude, "pm-skills:#{name}", "SKILL.md"))
    [@claude, @codex].each do |root|
      assert File.file?(File.join(root, "pm-skills:status-update/SKILL.md"))
    end
    assert_equal [user_link], retired.select { |link| File.symlink?(link) }

    Dir.rmdir(conflict)
    run_script("setup")
    assert File.file?(File.join(conflict, "SKILL.md"))
    refute File.symlink?(working_link)
    refute File.symlink?(namespace)
    run_script("uninstall", input: "y\n")
    assert File.symlink?(user_link)
  end

  def test_uninstall_recognizes_both_wrapper_names_and_preserves_user_files
    { "pm-skills:my-status.md" => "my-status", "pm-skills-team-status.md" => "team-status" }.each do |wrapper, skill|
      File.write(File.join(@commands, wrapper),
                 "<!-- managed-by: pm-skills -->\nUse the `#{skill}` workflow for this request.\n")
    end
    user_file = File.join(@commands, "pm-skills-personal.md")
    File.write(user_file, "My personal command\n")
    run_script("uninstall")
    assert_equal [File.basename(user_file)], Dir.children(@commands)
  end
end
