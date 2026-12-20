# Renewing the GitHub Token for BattleCalc on Mac

Use this procedure when the GitHub classic personal access token used by your `doddme/BattleCalc` Git repository is near expiration, has expired, or has been revoked.

This procedure applies because the BattleCalc remote uses HTTPS:

```text
https://github.com/doddme/BattleCalc.git
```

and this Mac's Git credential helper is:

```text
osxkeychain
```

The token is stored by Git in the macOS **login Keychain**. It is not stored in the BattleCalc folder.

---

## Before starting

- Have Terminal available.
- Open the local `BattleCalc` Git repository in Terminal. You should be in the folder where `git remote -v` reports the BattleCalc GitHub URL.
- Do **not** paste a token into a document, source file, email, or chat.
- A GitHub token is a password-equivalent credential. Never share it.

Optional confirmation that you are in the correct repository:

```bash
git remote -v
```

Expected shape of the result:

```text
origin  https://github.com/doddme/BattleCalc.git (fetch)
origin  https://github.com/doddme/BattleCalc.git (push)
```

---

## 1. Create the replacement token on GitHub

1. Open this page while signed into GitHub:

   <https://github.com/settings/tokens>

2. Under **Personal access tokens (classic)**, choose:

   ```text
   Generate new token → Generate new token (classic)
   ```

3. Fill in the token form:

   ```text
   Note:        BattleCalc Mac Git
   Expiration:  Choose the period you prefer
   Scope:       repo only
   ```

4. Under **Select scopes**, check only:

   ```text
   repo
   ```

   Do not select `workflow`, Packages, organization administration, Gists, notifications, audit, delete-repository, or other scopes for ordinary BattleCalc Git use.

5. Click **Generate token** at the bottom of the page.

6. GitHub will display a newly generated long token value one time only. Click the **copy** button.

   Keep the token in the clipboard until the Terminal steps below have succeeded. Do not paste it into any file or chat.

---

## 2. Remove the old GitHub credential and enter the new token

With the new token copied to the clipboard, open Terminal in the local BattleCalc repository folder.

Copy and paste this complete block into Terminal, then press Return:

```bash
echo "Checking the configured Git credential helper..."
git config --show-origin --get-all credential.helper

echo
echo "Removing the old HTTPS github.com credential from macOS Keychain..."
printf "protocol=https\nhost=github.com\n\n" | git credential-osxkeychain erase
echo "Old credential removal request completed."

echo
echo "Git will now contact GitHub and should ask for credentials."
echo "At the prompts, enter:"
echo "  Username: doddme"
echo "  Password: paste the NEW GitHub token, then press Return."
echo "The token will not display while pasted. That is normal."
echo
git push origin
```

### Respond to Terminal prompts

When Terminal displays:

```text
Username for 'https://github.com':
```

type:

```text
doddme
```

Then press Return.

When Terminal displays:

```text
Password for 'https://doddme@github.com':
```

1. Press **Command–V** to paste the newly generated token.
2. No text, dots, or asterisks will appear. This is normal.
3. Press Return.

The `git push origin` command does not create a commit or change files. It sends any commits already waiting to be uploaded. If there are none, it usually reports:

```text
Everything up-to-date
```

That is a successful result. It shows GitHub accepted the token.

### What happens automatically

Because Git is configured with `osxkeychain`, after you supply the token Git stores the credential in the **macOS login Keychain**. Future Terminal Git commands—and normally Xcode Source Control operations using this same HTTPS repository—can retrieve it automatically.

---

## 3. Confirm the token works from Keychain

Run this in the BattleCalc repository:

```bash
git fetch origin
```

Success means:

- No username prompt
- No password/token prompt
- No `fatal:` error

A quiet return to the Terminal prompt is normal.

Note: a public repository can sometimes be fetched anonymously. The prior successful `git push origin` is the stronger confirmation that the token was accepted for write access.

---

## 4. Confirm the credential exists in Keychain

The newer macOS **Passwords** app does not necessarily show Git's saved Internet-password item. Use the technical Keychain Access utility instead.

### Open Keychain Access from Terminal

Run:

```bash
open -a "Keychain Access"
```

If that does not open the app, run:

```bash
open "/System/Library/CoreServices/Applications/Keychain Access.app"
```

### Find the GitHub entry

1. In Keychain Access, select **login** in the sidebar.
2. Choose **Passwords** or **All Items**.
3. Search for:

   ```text
   github.com
   ```

4. Look for an entry approximately like:

   ```text
   Kind:       Internet password
   Server:     github.com
   Account:    doddme
   Keychain:   login
   ```

Do not reveal, copy, or share the password field. That hidden password is the GitHub personal access token.

### Optional no-token-display check in Terminal

This command checks whether the Keychain helper returns a matching password without printing the token:

```bash
printf "protocol=https\nhost=github.com\nusername=doddme\n\n" | git credential-osxkeychain get | grep -q '^password=' \
  && echo "SUCCESS: A GitHub credential exists in macOS Keychain." \
  || echo "NOT FOUND: No matching GitHub credential was returned from Keychain."
```

Expected response:

```text
SUCCESS: A GitHub credential exists in macOS Keychain.
```

---

## If something goes wrong

### Git says `Invalid username or token`

The password prompt received something other than the actual new token—for example, an ordinary GitHub account password, a blank paste, a token name, or an old/expired token.

1. Go back to <https://github.com/settings/tokens>.
2. Regenerate or create a replacement **classic** token.
3. Select only `repo`.
4. Copy the newly displayed token.
5. Repeat Section 2.

GitHub never accepts the normal GitHub website password for Git HTTPS authentication; use the token at the password prompt.

### Terminal does not prompt

If `git push origin` displays `Everything up-to-date` without a prompt after the old credential was removed, do not generate another token. Confirm the Keychain entry with the optional check above. If necessary, make and commit a genuine BattleCalc change later, then run:

```bash
git push origin
```

### Token expires again later

Repeat this entire document. The short version is:

```bash
printf "protocol=https\nhost=github.com\n\n" | git credential-osxkeychain erase
git push origin
```

At the prompts, enter username `doddme` and paste the newly generated GitHub token as the password.

---

## Security reminders

- Treat the token exactly like a password.
- Keep it only in the secure macOS Keychain or a reputable password manager.
- Do not store it in the BattleCalc repository, a text file, a shell script, Notes, email, or chat.
- If you suspect the token was exposed, revoke it on GitHub and repeat the procedure with a new one.
