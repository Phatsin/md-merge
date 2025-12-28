# Markdown Aggregator Script

A lightweight Bash script designed to recursively merge all Markdown (`.md`) files from a target directory into a single, organized file. Perfect for consolidating distributed notes, documentation, or research papers into one searchable document.

## Features

* **Recursive Search**: Automatically traverses all subdirectories to find `.md` files (replaces the old `-maxdepth 1` limitation).
* **Smart Auto-Naming**: Generates output filenames based on the target folder and current time (e.g., `folder-name_20251228_083000.md`).
* **Source Labeling**: Automatically adds a header with the original file path before each content block for easy reference.
* **Infinite Loop Protection**: Uses `realpath` validation to ensure the script doesn't accidentally ingest its own output file during execution.
* **Natural Sorting**: Files are sorted alphabetically before merging to maintain a logical order.

## Usage

1. **Grant execution permission** (if you haven't already):
```bash
chmod +x md-merge.sh

```


2. **Run the script** by specifying the target directory:
```bash
./md-merge.sh "/path/to/markdown/folder"

```



## Output Example

The merged file is created in the same directory where the script is executed, structured as follows:

```markdown
### Source: /path/to/folder/sub/note1.md
[Content from note1]

---

### Source: /path/to/folder/other/note2.md
[Content from note2]

---

```

## Internal Logic

* **Target Directory**: Accepts the path as the first argument.
* **Output Management**: Creates the output file in the current working directory to avoid directory pollution and potential `find` conflicts.
* **Path Validation**: Compares absolute paths to skip the output file itself if it resides within the target search path.
* **Clean Separation**: Inserts horizontal rules (`---`) between files to ensure the final document remains readable.

---
