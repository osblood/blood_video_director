# OSchema Binary RPC Reference

The `hvideo --server` daemon exposes 34 typed binary RPC methods across four domains (`project`, `timeline`, `export`, and `system`) defined in `services/blood_video_director/oschemas/` and automatically bridged to JSON-RPC and MCP by `hero_router`.

The SVG data-model and RPC flow diagrams below are rendered directly from the live `.oschema` contract at build time.

!!oschemas path:../../services/blood_video_director/oschemas order:project,timeline,export,system name:'OSchema Contract'
