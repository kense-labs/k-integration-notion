namespace integration_notion;
import std;
import .internal.integration_notion_core;

struct NotionPage {
    ok:              bool = false,
    rc:              i64  = 0,
    returned:        i64  = 0,
    has_more:        bool = false,
    next_cursor:     i64  = -1,
    retry_after_sec: i64  = 0,
}

inline fn notion_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_notion_database_id"; }
    if rc == 2 { return "invalid_page_size_or_offset"; }
    if rc == 3 { return "notion_rate_limited_429"; }
    return "unknown_notion_error";
}

inline fn query_pages(
    db_id:        const u8[:],
    total:        i64,
    start_cursor: i64,
    page_size:    i64,
    http_status:  i64,
    retry_after:  i64,
) -> NotionPage {
    if !integration_notion_core::valid_hex32(db_id) {
        return NotionPage { ok: false, rc: 1, .. };
    }
    if total < 0 || start_cursor < 0 || start_cursor > total || page_size < 1 || page_size > 100 {
        return NotionPage { ok: false, rc: 2, .. };
    }
    if http_status == 429 {
        let w = if retry_after > 0 { retry_after } else { 1 };
        return NotionPage { ok: false, rc: 3, retry_after_sec: w, .. };
    }
    let rem = total - start_cursor;
    let take = if rem > page_size { page_size } else { rem };
    let more = start_cursor + take < total;
    return NotionPage {
        ok:              true,
        rc:              0,
        returned:        take,
        has_more:        more,
        next_cursor:     if more { start_cursor + take } else { -1 },
        retry_after_sec: 0,
    };
}
