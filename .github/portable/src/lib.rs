pub mod core {
    pub mod content_index;
    pub mod task_scheduler;
    pub mod utils;
    pub mod search_engine {
#[derive(Debug, Clone)]
pub struct SearchResult {
    pub path: String,
    pub name: String,
    pub size: u64,
    pub modified: i64,
    pub is_dir: bool,
}
    }
    // No Apple event sources in this unit-test target. Tests mark paths dirty explicitly.
    pub mod fsevents {
        #[derive(PartialEq)]
        pub enum WatcherStatus { Active, Inactive }
        pub fn status() -> WatcherStatus { WatcherStatus::Inactive }
    }
}
