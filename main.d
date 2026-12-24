/+
 + Copyright (c) 2025-2026 Brian Callahan <bcallaha@monmouth.edu>
 +                         Jenna Esposito <jennaesp.ml@gmail.com>
 +                         Aaila Arif <aailaarif03@gmail.com>
 +                         Miriam Abecasis <abecasis.miriam@gmail.com>
 +
 + Permission to use, copy, modify, and distribute this software for any
 + purpose with or without fee is hereby granted, provided that the above
 + copyright notice and this permission notice appear in all copies.
 +
 + THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
 + WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
 + MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
 + ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
 + WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
 + ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
 + OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 +/

import std.file;
import std.stdio;
import std.string;

import loadform.config;

int main(string[] args) {
    import loadform.process;

    int usage() {
        stderr.writeln("usage: loadform [-h] [-v] [-o out.s] [in.s ...]");
        return 1;
    }

    int v_and_exit() {
        stderr.writeln(v());
        stderr.writeln("\nCopyright (c) 2025-2026 Brian Callahan <bcallaha@monmouth.edu>");
        stderr.writeln("                        Jenna Esposito <jennaesp.ml@gmail.com>");
        stderr.writeln("                        Aaila Arif <aailaarif03@gmail.com>");
        stderr.writeln("                        Miriam Abecasis <abecasis.miriam@gmail.com>\n");
        stderr.writeln("Permission to use, copy, modify, and distribute this software for any");
        stderr.writeln("purpose with or without fee is hereby granted, provided that the above");
        stderr.writeln("copyright notice and this permission notice appear in all copies.\n");
        stderr.writeln("THE SOFTWARE IS PROVIDED \"AS IS\" AND THE AUTHOR DISCLAIMS ALL WARRANTIES");
        stderr.writeln("WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF");
        stderr.writeln("MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR");
        stderr.writeln("ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES");
        stderr.writeln("WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN");
        stderr.writeln("ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF");
        stderr.writeln("OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.\n");
        stderr.writeln("This optimizer was configured for a target of `" ~ target() ~ "'.");
        return 0;
    }

    string[] infiles;
    string input, outfile;

    int saw_output;
    foreach (arg; args[1 .. $]) {
        if (saw_output == 1) {
            outfile = arg.idup;
            saw_output = 2;
            continue;
        }

        if (arg == "-o") {
            if (saw_output == 0) {
                saw_output = 1;
                continue;
            }
            return usage();
        }

        if (arg == "-v") {
            stderr.writeln(v());
            continue;
        }

        if (arg == "-h" || arg == "--help")
            return usage();

        if (arg == "--version")
            return v_and_exit();

        if (arg[0] == '-' && arg != "-") {
            stderr.writeln("unknown option: " ~ arg);
            return usage();
        }

        infiles ~= arg.idup;
    }

    if (saw_output == 1)
        return usage();

    if (outfile == "-")
        saw_output = 0;

    if (infiles.empty) {
        foreach (string line; lines(stdin))
            input ~= line;
    } else {
        foreach (infile; infiles) {
            if (infile == "-") {
                foreach (string line; lines(stdin))
                    input ~= line;
            } else {
                input ~= cast(string)std.file.read(infile);
            }
        }
    }

    string[] assembly = input.splitLines;
    string output;
    foreach (line; assembly) {
        if (line.empty) {
            output ~= "\n";
        } else if (line[0] != '\t') {
            output ~= line ~ "\n";
        } else {
            if (loadform.process.process(line))
                output ~= "\t{load} " ~ line[1 .. $] ~ "\n";
            else
                output ~= line ~ "\n";
        }
    }

    if (saw_output == 0)
        stdout.write(output);
    else
        std.file.write(outfile, output);

    return 0;
}
