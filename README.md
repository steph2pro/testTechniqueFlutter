# text_technique

A new Flutter project for Technical Exam.


 # Architecture & State Management

 Pour une application e-commerce, je mettrais en place une architecture inspirée de Clean Architecture et DDD, afin de bien séparer la logique métier (domain), la gestion des données (data) et la présentation (UI). Côté state management, je choisirais une combinaison pragmatique : BLoC pour les fonctionnalités critiques qui nécessitent une gestion d’état prédictible comme le panier, le paiement ou l’authentification, et Riverpod/Provider pour les états plus locaux ou simples comme des filtres ou la gestion de formulaires. Je distinguerais les états globaux (session utilisateur, panier, préférences) gérés par des providers/blocs au niveau racine, et les états locaux gérés directement dans les écrans. Cela permet de garder une application modulaire, testable et évolutive.

1. Approche d’architecture globale

utilisatio de la Clean Architecture / Domain-Driven Design (DDD) de facon simplifier sous la structures suivante: 

Domain  : entités, use cases (business logic pur, sans dépendances Flutter).

Data  : implémentations concrètes (API REST, SQLite, cache local, repositories).

Presentation  : UI (widgets) + state management.
Dans le but d'avoir une séparation claire des responsabilités, testabilité, scalabilité (utile pour un gros projet comme e-commerce).

2. Choix du state management

BLoC / Cubit

Convient bien aux applications avec des flux d’événements complexes (panier, commandes, paiement, authentification).

Très prévisible et testable grâce aux Events et States.

Standard de fait dans beaucoup de projets d’entreprise.

Riverpod

Plus moderne, léger et flexible que Provider.

Très adapté pour la gestion d’états globaux (authentification utilisateur, panier).

Moins verbeux que BLoC, mais garde une bonne structure.

une Réponse équilibrée sera de fusioner plusier State managment pour beneficier des point fort de chacun:

Pour les fonctionnalités critiques (auth, panier, paiement) : BLoC/Cubit (clarté, separation claire).

Pour des états plus simples ou locaux (filtres de recherche, formulaires) : Riverpod ou Provider.

3. Gestion des états globaux vs locaux

États globaux (authentification, panier, préférences utilisateur, session) → gérés via Riverpod ou BLoC placé à la racine de l’app.

États locaux (UI locale comme un champ de recherche, un toggle, pagination d’une liste) → gérés avec StatefulWidget, Provider, ou Cubit simple.

🔹 4. Séparation claire des responsabilités

UI = stateless → se contente d’afficher les données reçues.

State management → orchestre les changements d’état et notifie l’UI.

Use cases (domain layer) → contiennent la logique métier (ex : AddToCart, Checkout).

Repository (data layer) → gère la communication avec l’API et la persistance locale.

# Performance Optimization

Pour optimiser les performances d’une application Flutter avec de grandes listes et animations complexes, j’utiliserais ListView.builder avec itemExtent pour limiter le coût du rendu, et je mettrais en place un système de lazy loading ou pagination pour ne charger que les données nécessaires. J’optimiserais les rebuilds en utilisant des const widgets, en découpant l’UI et en utilisant des mécanismes comme Selector ou BlocBuilder avec buildWhen. Pour les animations, j’utiliserais AnimatedBuilder ou des widgets implicites afin de reconstruire uniquement ce qui est nécessaire. Enfin, je veillerais à bien libérer les ressources en appelant dispose() sur les contrôleurs et en optimisant la gestion mémoire et le cache des images  


Optimisation des grandes listes

ListView.builder ou ListView.separated → construit les éléments uniquement au moment où ils sont visibles, contrairement à ListView classique.

Définir itemExtent ou prototypeItem → permet à Flutter de calculer plus efficacement la taille des items, évitant des calculs de layout coûteux.

Mise en place de lazy loading / pagination → charger les données au fur et à mesure du scroll (par ex. via un ScrollController ou un package comme infinite_scroll_pagination).

🔹 Réduction des rebuilds inutiles

Utiliser des const widgets autant que possible → empêche les reconstructions inutiles des éléments immuables.

Découper l’UI en petits widgets → permet de reconstruire seulement la partie qui change.

Utiliser ValueListenableBuilder, Selector (Provider) ou BlocBuilder avec buildWhen → pour reconstruire seulement quand l’état pertinent change.

Utilisation de Keys stables → évite que Flutter recrée un widget quand ce n’est pas nécessaire.

🔹 Optimisation des animations complexes

Utiliser AnimatedBuilder ou AnimatedWidget → permet de reconstruire uniquement la partie animée et pas tout le widget tree.

Préférer les ImplicitlyAnimatedWidgets (AnimatedContainer, AnimatedOpacity…) pour des animations simples.

Limiter le travail dans build() → garder la logique d’animation dans les controllers et non dans le rendu.

Éviter les surcharges graphiques (ombres multiples, images lourdes, gradients complexes).

🔹 Gestion mémoire et ressources

Appeler dispose() sur tous les AnimationController, ScrollController, TextEditingController pour éviter les fuites mémoire.

Utiliser RepaintBoundary pour isoler des zones stables et réduire les repaints inutiles.

Optimiser le chargement d’images (ex. cached_network_image pour éviter de recharger du réseau à chaque scroll).

Limiter le nombre de listeners actifs en supprimant ceux qui ne sont plus nécessaires.


# Native Integration

Pour gérer l’intégration avec des fonctionnalités natives iOS et Android, j’utilise principalement les Platform Channels, qui permettent de faire communiquer le code Dart avec du code Kotlin ou Swift. Lorsque c’est possible, je privilégie les packages existants comme camera ou geolocator, mais si aucune solution n’existe, je crée un plugin Flutter qui encapsule le code natif. Je fais aussi attention à la gestion des permissions cross-platform, en utilisant des outils comme permission_handler et en configurant correctement AndroidManifest.xml et Info.plist. Les principaux défis rencontrés sont les différences de comportements entre iOS et Android, la compatibilité des SDK natifs, et le debugging, qui nécessite parfois d’ouvrir Xcode ou Android Studio pour tracer les problèmes. Ces intégrations demandent une bonne communication entre les équipes mobile et backend, et une veille sur les mises à jour des dépendances natives.


## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
