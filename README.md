# Lattice hello

Hello serves a configured greeting at GET / and readiness at GET /health.
The app has no dependencies. Run its tests with Node 26.

    cd content/app
    node --test
    GREETING='Hallo' node main.ts

The app listens on port 8080. Lattice uses product.cue and config.cue to
resolve the instance and content/bundle.cue to render it. These files
join the platform's components package and use its #Envelope, #Inputs
and #Web contracts. Book the repository's commit and root tree to deploy
it, and set the instance's greeting in the installation.
