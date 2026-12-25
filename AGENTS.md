# Working rules for agents in this repository

These rules apply to every agent session that changes this repository.
Each rule says why, so use judgement where its reason does not reach, and propose a change to a rule that looks wrong.

## Check a change

- Run the checks CI runs before you push, since a pull request lands only once `CI result` passes on its head.
- Give new behaviour a test that fails without the change, so the change stays proven.
- Never print, log or commit a secret.

## Land a pull request

- Open one pull request per task and name its issue in the body, so the factory can route its review and close the issue when it lands.
- Land it through the factory, which merges it once its review gates approve the head and its required checks pass on it.

## Read next

- Before touching an area, read its note in [`docs/agents/`](docs/agents/README.md).
