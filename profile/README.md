# App Groupe Fuchsia

**Écouter moins en streaming, posséder ce que l'on aime.**

Application mobile qui analyse vos écoutes [Last.fm](https://www.last.fm) des
30 derniers jours, estime le CO₂ et l'argent que vous pourriez économiser en
achetant vos morceaux favoris plutôt qu'en les streamant, puis vous indique sur
quels albums les trouver.

> Nom provisoire. Projet réalisé par l'équipe Fuchsia dans le cadre de la
> SAÉ S5.01 du BUT Informatique, à l'IUT Paris Rives de Seine.

## Le projet

Le streaming retransmet chaque morceau à chaque écoute, même quand on écoute
le même titre pour la cinquantième fois. Pour les morceaux que l'on réécoute
le plus, l'achat peut être à la fois plus sobre et plus économique.
L'application permet de le vérifier à partir de ses propres écoutes :

- **classement** des morceaux les plus écoutés du mois ;
- **estimation du CO₂ évitable** et des **économies possibles**, avec des
  hypothèses de calcul sourcées et modifiables ;
- **liste des albums** contenant chaque morceau, avec leur prix et un lien
  vers la boutique ;
- **suivi dans le temps** des économies potentielles.

**Respect de la vie privée** : aucun compte à créer, aucune donnée personnelle
conservée sur nos serveurs. L'historique et les préférences restent sur le
téléphone.

## Fonctionnement

```mermaid
flowchart LR
    A["Application mobile<br/>React Native · Expo"] -- HTTPS --> B["API<br/>Python · FastAPI"]
    B --> C["API Last.fm<br/>écoutes"]
    B --> D["API iTunes Search<br/>albums et prix"]
```

## Dépôts

| Dépôt | Contenu | Technologies |
| --- | --- | --- |
| [**mobile**](https://github.com/SAE-S5-01-Fuchsia/mobile) | Application mobile | React Native, Expo, TypeScript, NativeWind |
| [**backend**](https://github.com/SAE-S5-01-Fuchsia/backend) | API | Python, FastAPI, httpx, Docker |
| [**.github**](https://github.com/SAE-S5-01-Fuchsia/.github) | Documentation du projet et e-portfolios | Markdown, Typst |

Chaque dépôt de code contient un README qui explique comment installer et
lancer sa partie du projet.

## Documents

- 📄 [Dossier de présentation](https://github.com/SAE-S5-01-Fuchsia/.github/blob/main/docs/Fuchsia.pdf) : sujet, positionnement et fonctionnalités par lots
- 📋 [Document client](https://github.com/SAE-S5-01-Fuchsia/.github/tree/main/docs/client)
- 🎤 [Supports de soutenance](https://github.com/SAE-S5-01-Fuchsia/.github/tree/main/docs/soutenances)
- 🎓 [E-portfolios](https://github.com/SAE-S5-01-Fuchsia/.github/tree/main/e-portfolio)

## Suivi du projet

L'avancement, organisé par lots, est suivi dans le
[tableau GitHub Projects](https://github.com/orgs/SAE-S5-01-Fuchsia/projects/1).

## Équipe Fuchsia

| Membre | GitHub |
| --- | --- |
| François-Xavier de Beketch | [@pseudo](https://github.com/pseudo) |
| Prénom Nom | [@pseudo](https://github.com/pseudo) |
| Prénom Nom | [@pseudo](https://github.com/pseudo) |
| Prénom Nom | [@pseudo](https://github.com/pseudo) |
