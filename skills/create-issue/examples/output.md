# Direct SSO users from password reset to sign-in

**tl;dr:** Give SSO users a way to sign in when they reach password reset.

## 1. The Problem

Users wait for a reset email that never arrives. Support handles these requests weekly.

## 2. What Done Looks Like

1. After entering their email, SSO users see why they won’t receive a reset link.
2. They can open their organization’s sign-in page from that message.

## 3. Suggested Approach

Reuse the SSO detection already used at login.

## 4. Out of Scope

Redesigning password reset or the SSO sign-in page.
