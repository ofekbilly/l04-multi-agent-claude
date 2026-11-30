---
name: qa-cls-version
description: QA family for Project Sentinel used by the Detector: CLS version consistency against the standard version (EX02 Table 2; BOOK s.15.3).
---

# qa-cls-version

Used by the `detector` within `report-detector`. Record confirmed defects only, as findings
(`../../report/qa/README.md`); never fix.

Checks (scan `-Family cls-version`): `\ProvidesClass` version = `\SentinelClassVersion` = the last
changelog line; the build log shows the same class version (the PDF was built with the current CLS); every
CLS fix since the last version has a changelog line naming its finding ID.