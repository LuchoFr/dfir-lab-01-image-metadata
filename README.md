# Forensic Image Metadata Lab

## Objective

This lab demonstrates a basic forensic workflow for reviewing an image file presented as digital evidence.

The goal is to:

* preserve a received image file as raw evidence for the exercise;
* create a working copy for analysis;
* calculate and compare SHA-256 hashes;
* identify the file format;
* review filesystem metadata;
* extract available metadata using ExifTool;
* document findings, limitations, and conclusions.

This is a training lab and does not represent a complete forensic acquisition process.

---

## Scenario

A party provides an image file and claims that it represents original digital evidence.

The analyst must determine what can and cannot be supported based on the available file, metadata, and basic forensic checks.

The analysis focuses on answering questions such as:

* Does the file extension match the detected file format?
* Does the working copy match the raw evidence file?
* Are there EXIF tags related to capture date, device, GPS location, or editing software?
* What are the limitations of the available evidence?

---

## Repository Structure

```text
forensic-image-metadata-lab/
├── .gitignore
├── README.md
├── commands.sh
├── case-notes/
│   └── procedure_log.md
├── evidence/
│   ├── raw/
│   │   └── README.md
│   └── working/
│       └── README.md
├── hashes/
│   └── sha256_manifest.txt
├── output/
│   ├── exiftool_metadata.txt
│   ├── file_identification.txt
│   ├── filesystem_metadata.txt
│   ├── integrity_verification.txt
│   └── tool_versions.txt
└── reports/
    └── mini_report.md
```

---

## Requirements

The following tools are required:

* `sha256sum`
* `file`
* `stat`
* `exiftool`

On Debian/Ubuntu-based systems, ExifTool can be installed with:

```bash
sudo apt install libimage-exiftool-perl
```

---

## Evidence Handling

The file placed in `evidence/raw/` is treated as the raw evidence source for this training exercise.

The raw evidence file is marked as read-only using:

```bash
chmod 444 evidence/raw/foto-case-1.jpg
```

This reduces the risk of accidental modification within the lab environment.

This measure does not replace forensic acquisition procedures, hardware write blockers, or a complete chain-of-custody process.

---

## How to Run

Place an authorized sample image in:

```text
evidence/raw/foto-case-1.jpg
```

Then run:

```bash
chmod +x commands.sh
./commands.sh
```

The script will:

1. check required tools;
2. record tool versions;
3. verify that the raw evidence file exists;
4. mark the raw file as read-only;
5. create a working copy;
6. generate a SHA-256 manifest;
7. compare hashes;
8. identify the file format;
9. extract filesystem metadata;
10. extract metadata using ExifTool.

---

## Integrity Verification

The script creates a SHA-256 manifest at:

```text
hashes/sha256_manifest.txt
```

The manifest can be verified with:

```bash
sha256sum -c hashes/sha256_manifest.txt
```

A matching hash confirms that the raw evidence file and the working copy contained the same sequence of bytes at the time of verification.

This does not prove authenticity, origin, or that the file was never modified before being received.

---

## Outputs

The script generates the following outputs:

| Output file                         | Purpose                                                 |
| ----------------------------------- | ------------------------------------------------------- |
| `output/tool_versions.txt`          | Records date, system information, and tool versions     |
| `hashes/sha256_manifest.txt`        | Stores SHA-256 hashes for the raw file and working copy |
| `output/integrity_verification.txt` | Stores the result of the hash comparison                |
| `output/file_identification.txt`    | Stores file format identification using `file`          |
| `output/filesystem_metadata.txt`    | Stores filesystem metadata using `stat`                 |
| `output/exiftool_metadata.txt`      | Stores metadata extracted with ExifTool                 |
| `reports/mini_report.md`            | Contains the final technical report                     |

---

## Key Findings

In this lab execution:

* the working copy matched the raw evidence file at the byte level;
* the file content was identified as compatible with JPEG/JFIF;
* the `.jpg` extension was consistent with the detected format;
* ExifTool did not report EXIF capture metadata such as capture date, camera make/model, GPS location, or software tag.

The absence of EXIF capture metadata limits the analysis but does not prove editing or malicious manipulation.

---

## Limitations

This lab has several limitations:

* the file in `evidence/raw/` is treated as original evidence only for the purpose of the exercise;
* the workflow does not prove that the file came directly from the original capture device;
* `chmod 444` is not equivalent to forensic write protection;
* SHA-256 matching confirms byte-level equality between two files at the time of verification, but not authenticity or origin;
* filesystem timestamps reflect the local analysis environment;
* metadata may be removed by messaging platforms, social networks, compression processes, editors, cloud services, or export workflows.

---

## Report

The final report is available at:

```text
reports/mini_report.md
```

---

## Disclaimer

This repository is for educational and portfolio purposes.

Do not publish real evidence, personal images, or sensitive files unless they are synthetic, public, authorized, and safe to share.
