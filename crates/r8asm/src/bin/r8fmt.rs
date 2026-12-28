use anyhow::{Context as _, Result};
use clap::Parser;

use std::{fs, path::PathBuf};

use r8asm::{asm::Assembler, token::tokenize_without_includes};

/// An assembler for the R8 fantasy retro CPU.
#[derive(Debug, Parser)]
struct Args {
    /// Paths to the source or binary files.
    #[clap(required = true)]
    paths: Vec<PathBuf>,
    /// Write output to stdout instead of file.
    #[clap(short, long)]
    stdout: bool,
}

fn main() -> Result<()> {
    let args = Args::parse();
    for path in args.paths {
        let tokens = tokenize_without_includes(&path)?;
        let mut asm = Assembler::new(tokens);
        asm.path = path.display().to_string();
        asm.pass()
            .context(format!("syntax error in {}:{}", asm.path, asm.line_no))?;
        if args.stdout {
            print!("{}", asm.source);
        } else {
            fs::write(path, asm.source)?;
        }
    }
    Ok(())
}
