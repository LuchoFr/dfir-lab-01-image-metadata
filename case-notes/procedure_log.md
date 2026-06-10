# Procedure Log

## Case

Forensic Image Metadata Lab

## Analyst

Luciano Franzoni

## Environment

- Working directory: `~/DFIR/labs/forensic-image-metadata-lab`
- Time zone: Argentina UTC-03:00
- Tool versions: see `output/tool_versions.txt`

## Procedure

| Step | Action | Output |
|---|---|---|
| 1 | Raw evidence placed in `evidence/raw/` | `evidence/raw/foto-case-1.jpg` |
| 2 | Raw evidence marked as read-only | `chmod 444` |
| 3 | Working copy created | `evidence/working/foto-case-1-working.jpg` |
| 4 | SHA-256 manifest generated | `hashes/sha256_manifest.txt` |
| 5 | Hashes compared | `output/integrity_verification.txt` |
| 6 | File format identified | `output/file_identification.txt` |
| 7 | Filesystem metadata extracted | `output/filesystem_metadata.txt` |
| 8 | Metadata extracted with ExifTool | `output/exiftool_metadata.txt` |

## Notes

The file in `evidence/raw/` is treated as the original evidence source for this training exercise.

The use of `chmod 444` reduces the risk of accidental modification, but it does not replace a forensic write blocker.

The SHA-256 match confirms that the raw file and working copy contained the same bytes at the time of verification. It does not prove authenticity, origin, or chain of custody.
