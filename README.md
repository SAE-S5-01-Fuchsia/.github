# .github — Équipe Fuchsia

Ce dépôt a deux rôles :

1. **La page d'accueil de l'organisation.** Le fichier
   [`profile/README.md`](profile/README.md) est affiché automatiquement par
   GitHub sur la page de l'organisation
   [SAE-S5-01-Fuchsia](https://github.com/SAE-S5-01-Fuchsia).
2. **La documentation du projet** qui n'est pas du code : dossier de
   présentation, document client, supports de soutenance et e-portfolios.

Le code se trouve dans les dépôts
[`mobile`](https://github.com/SAE-S5-01-Fuchsia/mobile) et
[`backend`](https://github.com/SAE-S5-01-Fuchsia/backend).

## Contenu

```
profile/
└── README.md          page d'accueil de l'organisation
docs/
├── Fuchsia.typ        dossier de présentation (source Typst)
├── Fuchsia.pdf        dossier de présentation (version compilée)
├── client/            document client
└── soutenances/       supports de présentation des soutenances
e-portfolio/           e-portfolios des membres de l'équipe
```

## Modifier la page d'accueil

Modifiez `profile/README.md`. Attention : sur la page de l'organisation, les
liens relatifs ne fonctionnent pas. Utilisez toujours des liens complets
(`https://github.com/SAE-S5-01-Fuchsia/...`).

## Modifier le dossier de présentation

Le dossier est écrit en [Typst](https://typst.app). Les informations à
personnaliser (membres, liens, nom de l'application) sont regroupées en haut
du fichier `docs/Fuchsia.typ`.

Pour le compiler :

- **En ligne**, sans rien installer : importez le fichier dans
  [typst.app](https://typst.app), puis téléchargez le PDF ;
- **En local** :

  ```bash
  # installation (une fois) : https://github.com/typst/typst#installation
  typst compile docs/Fuchsia.typ
  ```

Commitez toujours le `.typ` **et** le `.pdf` mis à jour, pour que les
référents puissent lire le PDF directement sur GitHub.

## Contribuer

Les mêmes règles que les dépôts de code s'appliquent : une branche par
modification, des messages de commit au format `type: description` (en
général `docs: ...`) et une pull request relue par un autre membre.
