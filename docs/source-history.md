# Source history

This edition reorganizes the formalization; it does not strengthen, weaken, or
replace the mathematical statement. One finite-moment proof script uses
explicit associativity/commutativity normalization instead of relying on the
simplifier's name-sensitive ordering; the displayed equality is unchanged. The
[verified source baseline][proof]
is the exact source checked by the [baseline workflow][ci]. The
[pre-release research snapshot][snapshot] preserves the previous working tree
and its verification notes. Both snapshots retain their original commits,
and the release branch descends from them. Other research refs were not
modified.

The repository identifier in [CITATION.cff](../CITATION.cff) attributes the
artifact as a repository, not as a statement of individual scholarly
authorship. Git metadata records the provenance of the changes. External
mathematical work is attributed separately in [Dependencies](dependencies.md)
and in the [bibliography](../paper/references.bib). The project-wide licensing
status is stated in [LICENSE](../LICENSE).

[proof]: https://github.com/redlydi/Erdos-Sum-Product-Research/commit/856869244f76ae1c922bcdc788384b4d623ff551
[snapshot]: https://github.com/redlydi/Erdos-Sum-Product-Research/commit/83cad4c470f45389da709a3497c61d296487bf4c
[ci]: https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50327863808
