# ms_delta
Calculates and applies delta patches using windows's [MSDelta API](https://learn.microsoft.com/en-us/windows/win32/devnotes/msdelta).

# Usage
```
Creates delta diffs between name matching files in two folders.
General usage:
        ms_delta <command> -s <source> -t <target> -p <patches>

        <command> - create/apply
        -s,--source    - source catalog path REQUIRED
        -t,--target    - target catalog path REQUIRED
        -p,--patches   - patches catalog path REQUIRED
        -e,--extension - patches file extension, ".patch" by default OPTIONAL
        -mt            - threading - how many files will be processed in parallel OPTIONAL
Example create:
        ms_delta create -s "C:\source_data" -t "C:\target_data" -p "C:\patches"

Example apply:
        ms_delta apply -s "C:\source_data" -t "C:\applied_data_patches" -p "C:\patches"
```

# Building
C++20 is required.
From vcvarsall developer terminal, run `.\build.bat` to build release version. To build debug, run `.\build.bat debug`.
