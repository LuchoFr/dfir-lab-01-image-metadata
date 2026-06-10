# Mini Forensic Report - Image Metadata Analysis

## 1. Case Summary

A basic forensic review was performed on an image file presented as digital evidence.

The purpose of this lab was to:

* preserve a received image file as raw evidence for the exercise;
* create a working copy for analysis;
* calculate and compare SHA-256 hashes;
* identify the file format;
* review filesystem metadata;
* extract available metadata using ExifTool;
* document findings, limitations, and conclusions.

This report is part of a training lab and does not represent a full forensic acquisition process.

---

## 2. Evidence Description

### Raw Evidence

* **File name:** `foto-case-1.jpg`
* **Location:** `evidence/raw/foto-case-1.jpg`
* **Role:** File received or designated as original evidence for this exercise

### Working Copy

* **File name:** `foto-case-1-working.jpg`
* **Location:** `evidence/working/foto-case-1-working.jpg`
* **Role:** Copy used for analysis

All analysis steps were performed against the working copy, not directly against the file stored in `evidence/raw/`.

---

## 3. Preservation and Integrity Verification

The file stored in `evidence/raw/` was marked as read-only using:

```bash
chmod 444 evidence/raw/foto-case-1.jpg
```

This measure reduces the risk of accidental modification inside the lab. It does not replace forensic acquisition procedures, hardware write blockers, or a complete chain-of-custody process.

A working copy was created with:

```bash
cp evidence/raw/foto-case-1.jpg evidence/working/foto-case-1-working.jpg
```

SHA-256 hashes were calculated for both the raw evidence file and the working copy. The results were stored in:

```text
hashes/sha256_manifest.txt
```

The integrity comparison result was stored in:

```text
output/integrity_verification.txt
```

### Integrity Result

The SHA-256 digest of the raw evidence file matched the SHA-256 digest of the working copy.

This confirms that both files contained the same sequence of bytes at the time of verification.

This result does not prove authenticity, origin, or that the file was never modified before being received for this exercise.

---

## 4. File Format Identification

The file format was identified using the `file` command.

Output file:

```text
output/file_identification.txt
```

Relevant result:

```text
JPEG image data, JFIF standard 1.01, aspect ratio, density 1x1, segment length 16, progressive, precision 8, 900x1600, components 3
```

### Interpretation

The file content was identified as compatible with a JPEG/JFIF image.

The `.jpg` extension is consistent with the detected file format.

This identification does not constitute an exhaustive structural validation of the image file.

---

## 5. Filesystem Metadata

Filesystem metadata was extracted using the `stat` command.

Output file:

```text
output/filesystem_metadata.txt
```

Relevant fields reviewed:

* file size;
* permissions;
* access time;
* modification time;
* inode change time;
* creation/birth time, when available.

### Interpretation

The filesystem timestamps correspond to the local analysis environment.

These timestamps should not be interpreted as the original capture date of the image. They may reflect when the file was copied, accessed, or created within the local filesystem.

---

## 6. Metadata Extraction with ExifTool

Metadata was extracted using ExifTool.

Output file:

```text
output/exiftool_metadata.txt
```

Relevant observed fields:

```text
File Type                       : JPEG
File Type Extension             : jpg
MIME Type                       : image/jpeg
JFIF Version                    : 1.01
File Size                       : 128 kB
Image Width                     : 900
Image Height                    : 1600
Encoding Process                : Progressive DCT, Huffman coding
Bits Per Sample                 : 8
Color Components                : 3
Y Cb Cr Sub Sampling            : YCbCr4:2:0 (2 2)
Image Size                      : 900x1600
Megapixels                      : 1.4
```

ExifTool did not report EXIF capture tags such as:

* `Make`
* `Camera Model Name`
* `Date/Time Original`
* `Create Date`
* `GPS Latitude`
* `GPS Longitude`
* `Software`

### Interpretation

The analyzed file contains technical image information such as format, dimensions, encoding process, and color components.

However, ExifTool did not report EXIF tags associated with original capture date, camera make/model, GPS location, or editing software.

This limits the ability to determine the image origin, capture date, capture device, or location from the analyzed file alone.

The absence of EXIF capture metadata does not prove that the image was edited or maliciously altered.

---

## 7. Findings

Based on the performed analysis:

1. The received file was stored in `evidence/raw/` and treated as raw evidence for the exercise.
2. A working copy was created in `evidence/working/`.
3. SHA-256 hashes confirmed that the working copy matched the raw evidence file at the time of verification.
4. The file content was identified as compatible with JPEG/JFIF.
5. The `.jpg` extension is consistent with the detected format.
6. The image dimensions were reported as `900x1600` pixels.
7. Filesystem timestamps correspond to the local analysis environment.
8. ExifTool did not report EXIF capture metadata.
9. No GPS metadata was observed.
10. No camera make/model metadata was observed.
11. No `Software` tag was observed.

---

## 8. Limitations

This analysis has several limitations:

* The file in `evidence/raw/` is treated as original evidence only for the purpose of this lab.
* The analysis does not prove that the file came directly from the original capture device.
* `chmod 444` reduces accidental modification risk but does not replace forensic write protection.
* SHA-256 matching confirms byte-level equality between the raw file and working copy at the time of verification, but does not prove authenticity or origin.
* Filesystem timestamps reflect the local environment and should not be treated as capture timestamps.
* Absence of EXIF metadata does not prove manipulation.
* Messaging platforms, social networks, compression processes, editors, cloud services, or export workflows may remove metadata.

A stronger conclusion would require additional context, such as:

* the original capture device;
* acquisition method;
* transfer history;
* platform logs;
* corroborating evidence;
* comparison with other versions of the same image.

---

## 9. Conclusion

The analyzed file was identified as compatible with a JPEG/JFIF image, and its `.jpg` extension is consistent with the detected format.

The SHA-256 comparison confirmed that the working copy matched the raw evidence file at the time of verification.

However, the analyzed file did not contain EXIF capture metadata that would allow confirmation of original capture date, camera device, GPS location, or editing software.

Therefore, based on the available evidence, the analysis is inconclusive regarding the original capture date, device, location, and full authenticity of the image.

The absence of EXIF metadata should be treated as a limitation of the analysis, not as direct evidence of manipulation.
