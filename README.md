# Lattice hello

Hello serves a configured greeting at GET / and readiness at GET /health.
The app has no dependencies. Run its tests with Node 26.

    cd content/app
    node --test
    GREETING='Hallo' node main.ts

The app listens on port 8080. Lattice uses product.cue and config.cue to
resolve the instance and content/bundle.cue to render it. These files
join the platform's components package and use its #Instance, facts,
#Inputs and #Web contracts: config.cue declares in #Instance what a
booking sets, the greeting, and fixes its egress among its facts. Its
exposure and Service both take the instance's component, the name it is
booked under. Book
the repository's commit and root tree to deploy it, and set the
instance's greeting in the installation.
