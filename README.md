# PREMIAX

Group health insurance premium billing & accounts-receivable subledger.
Mainframe batch (COBOL/JCL, VSAM KSDS + sequential GDG). Targeting IBM
Enterprise COBOL for z/OS 6.x with DB2 stored-procedure call-out for
the eligibility datastore.

## Functional scope

* Composite & age-banded premium rating (EE, EE+SP, EE+CH, FAM)
* Tobacco / wellness surcharge & employer subsidy split
* Mid-month enrollment proration (1/30ths method, NAIC convention)
* Retroactive adjustment book (look-back 90 days, configurable)
* COBRA continuation premium (102% of group rate; 150% during disability extension)
* Aggregate & specific stop-loss accumulator feeds
* List-bill PDF render hand-off (PMXBILRP -> PSF/MO:DCA stream)
* NACHA PPD/CCD ACH origination for direct-pay groups
* GL posting (premium, agent commission, broker fee, suspense)
* Account aging (0-29 / 30-59 / 60-89 / 90+) and dunning trigger

## Module map

| Program    | Role                                              |
|------------|---------------------------------------------------|
| PMXMAIN    | Driver / cycle controller                         |
| PMXEDIT01  | Inbound enrollment edit (834-derived flat file)   |
| PMXRATE01  | Rate lookup, age-band resolution                  |
| PMXBILL01  | Monthly bill generation                           |
| PMXRETR01  | Retro adjustment book                             |
| PMXCOBR01  | COBRA continuation premium                        |
| PMXAGE01   | Receivable aging                                  |
| PMXACH01   | NACHA file build                                  |
| PMXPOST01  | GL distribution                                   |
| PMXCLOS01  | Cycle close & GDG roll                            |

Copybooks under `COPYLIB/`. Sample JCL under `JCL/`. Compile with
`IGYCRCTL`, link-edit with the standard LE runtime; DB2 pre-compile
required for PMXEDIT01 and PMXPOST01.

## Build & run

See `DOC/RUNBOOK.md`. Cycle is invoked nightly via `PMXMNTH` job
stream; mid-cycle retro is `PMXRETRO`. Output GDG bases live under
`PROD.PMX.OUT.*`.

## License

Proprietary. Internal use only.
