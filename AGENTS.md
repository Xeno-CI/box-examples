# Agent guide: build these apps with box

Every folder here builds for the iOS Simulator with no Apple account, no signing and no Mac on your side. box sends the folder to a Mac, builds it there and brings the result back.

## Start

```bash
box status            # signed in? balance? `next` names the command to run
box login             # only if status says to sign in; show the user the link it prints
```

## Fastest first build

```bash
cd swift
box build --platform ios
box test --platform ios
```

`swift/` is a SwiftUI app with no dependencies and two XCTests, so it is the shortest job. With no checkout at all, `box build --example` builds a sample app from any folder.

## The other folders

| Folder | Command |
| --- | --- |
| `flutter/` | `box test --platform ios` |
| `expo/` | `box screenshot --platform ios out.png` |
| `react-native/` | `box build --platform ios` |
| `capacitor/` | `box build --platform ios` |

These install npm, CocoaPods or Flutter packages on the Mac first, so their first build takes several minutes.

## Long jobs and shell time limits

A job prints a `still working` line when the Mac is quiet. If your shell kills commands after a fixed time, start the job with `--detach`: it prints the job id and returns. Then:

```bash
box logs <job id>      # follow it until it ends
box results <job id>   # save its files to .box/out/<job id>/
```

## When a job fails

| Exit code | Meaning | What to do |
| --- | --- | --- |
| 1 | The build or the tests failed | Read the `file:line:col` errors it printed, or `.box/out/<job id>/why.txt`; fix the code and run the same command again |
| 2 | The command was wrong | Read the message: it names the option to fix |
| 3 | A problem on our side, or the server refused the job (for example an empty balance) | Read the message first: if it says the balance is empty, follow it (see below); otherwise run the same command again, and if it repeats, `box report-issue` |
| 4 | Not signed in | `box login`, show the user the link |
| 5 | A person has to decide | Ask the user what the message asks |
| 130 | Cancelled | Nothing to fix |

Common messages:

- `no iOS app project at its top`: run box from the app's folder (for example `cd swift`), not from the repository root.
- `Choose an organization to bill this folder`: run `box org use <number or login>` from the list it printed, then the same command again.
- `insufficient_balance`: the balance is empty; `box topup --org <login> --print` gives the user a top-up link.

## Cost

iOS jobs are billed by the second from the balance; waiting for a Mac is not billed. `box status` shows the balance.
