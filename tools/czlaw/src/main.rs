use anyhow::Result;
use clap::{Parser, Subcommand};
use czlaw::check::run_check;
use czlaw::export::run_export;
use czlaw::fetch::{run_fetch, FetchOptions};
use czlaw::gen_lean::run_gen_lean;
use std::path::PathBuf;

#[derive(Parser, Debug)]
#[command(
    name = "czlaw",
    version,
    about = "Czech e-Sbírka ingestion, 5-family fault detection, Lean 4 codegen, and export CLI"
)]
struct Cli {
    /// Repository root directory containing build/, data/, CzLaw/, results/
    #[arg(long, global = true, default_value = ".")]
    root: PathBuf,

    #[command(subcommand)]
    command: Commands,
}

#[derive(Subcommand, Debug)]
enum Commands {
    /// Download e-Sbírka open-data catalog (002 + 006) and fetch AKTUALNI act fragments
    Fetch {
        /// Predefined corpus selection: starter (18 core acts), laws (3,280 primary laws), full (8,954 PRAVPRED)
        #[arg(long, default_value = "starter")]
        corpus: String,

        /// Comma-separated explicit acts to fetch (e.g. "1/1993,2/1993,89/2012")
        #[arg(long)]
        acts: Option<String>,

        /// Polite delay in milliseconds between uncached e-Sbírka requests
        #[arg(long, default_value_t = 150)]
        delay_ms: u64,

        /// Ignore disk cache and re-download raw files
        #[arg(long, default_value_t = false)]
        refresh: bool,

        /// Optional max number of acts to fetch (useful with --corpus laws|full)
        #[arg(long)]
        limit: Option<usize>,

        /// Optional MV ČR e-Sbírka API key (also reads ESBIRKA_API_KEY env var)
        #[arg(long, env = "ESBIRKA_API_KEY")]
        api_key: Option<String>,
    },

    /// Run 5-family Czech fault detectors and emit data/faults.jsonl (21 SCHEMA.md columns)
    Check,

    /// Emit sharded Lean 4.35.0 modules (CzLaw/Acts/*, CzLaw/Structure.lean, CzLaw/Faults/*, CzLaw/Faults.lean)
    GenLean,

    /// Export data/faults.jsonl to results/{faults,by-family/*,proved,mechanical,logical,summary,SCHEMA.md}
    Export,
}

fn main() -> Result<()> {
    let cli = Cli::parse();
    match cli.command {
        Commands::Fetch {
            corpus,
            acts,
            delay_ms,
            refresh,
            limit,
            api_key,
        } => {
            let opts = FetchOptions {
                root: cli.root,
                corpus,
                acts,
                delay_ms,
                refresh,
                limit,
                api_key,
            };
            run_fetch(&opts)
        }
        Commands::Check => {
            run_check(&cli.root)?;
            Ok(())
        }
        Commands::GenLean => run_gen_lean(&cli.root),
        Commands::Export => run_export(&cli.root),
    }
}
