import std;
import integration_notion from "..";

fn main() {
    let db = "01234567-89ab-cdef-0123-456789abcdef";
    // 01: paginate 150 rows with page_size=100
    let p1 = integration_notion::query_pages(db, 150, 0, 100, 200, 0);
    assert(p1.ok && p1.returned == 100 && p1.has_more && p1.next_cursor == 100);
    let p2 = integration_notion::query_pages(db, 150, 100, 100, 200, 0);
    assert(p2.ok && p2.returned == 50 && !p2.has_more && p2.next_cursor == -1);

    // 02: diagnostics for bad db_id, page_size=101, 429 rate limit
    let e1 = integration_notion::query_pages("short-id", 10, 0, 10, 200, 0);
    assert(!e1.ok && e1.rc == 1 && integration_notion::notion_diagnostic(e1.rc) == "invalid_notion_database_id");
    let e2 = integration_notion::query_pages(db, 10, 0, 101, 200, 0);
    assert(!e2.ok && e2.rc == 2 && integration_notion::notion_diagnostic(e2.rc) == "invalid_page_size_or_offset");
    let e3 = integration_notion::query_pages(db, 10, 0, 10, 429, 4);
    assert(!e3.ok && e3.rc == 3 && e3.retry_after_sec == 4 && integration_notion::notion_diagnostic(e3.rc) == "notion_rate_limited_429");

    // 03: empty database returns 0 rows
    let p0 = integration_notion::query_pages(db, 0, 0, 10, 200, 0);
    assert(p0.ok && p0.returned == 0 && !p0.has_more);
    // diagnostic coverage
    assert(integration_notion::notion_diagnostic(0) == "ok");
    assert(integration_notion::notion_diagnostic(1) == "invalid_notion_database_id");
    assert(integration_notion::notion_diagnostic(2) == "invalid_page_size_or_offset");
    assert(integration_notion::notion_diagnostic(3) == "notion_rate_limited_429");
    assert(integration_notion::notion_diagnostic(99) == "unknown_notion_error");
    assert(integration_notion::notion_diagnostic(-1) == "unknown_notion_error");
    print("E2E OK");
}
