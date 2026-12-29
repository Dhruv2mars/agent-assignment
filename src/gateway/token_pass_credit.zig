//! A team's Vercel Token Pass credit, as AI Gateway's credits endpoint
//! (`GET /coding-agent/v1/credits`) reports it to `/credits`, `fx credits`
//! and the Token Pass check. Pure; the caller owns all I/O.
//!
//! Every value reaches the terminal, so only a plain decimal amount and an
//! ISO 8601 time are kept; anything else reads as unknown.

const std = @import("std");

pub const credits_path = "/coding-agent/v1/credits";

/// What is left of the team's monthly credit, and when it resets.
pub const Credit = struct {
    remaining: ?[]const u8 = null,
    resets_at: ?[]const u8 = null,
};

/// Reads a `token_pass` object. Borrows from `object`.
pub fn read(object: std.json.ObjectMap) Credit {
    return .{
        .remaining = creditAmount(object.get("remaining")),
        .resets_at = isoTime(object.get("resets_at")),
    };
}

/// A plain decimal amount such as `79.92906` or `-1`.
fn isCreditAmount(text: []const u8) bool {
    if (text.len == 0 or text.len > 32) return false;
    const digits = if (text[0] == '-') text[1..] else text;
    var seen_digit = false;
    var seen_point = false;
    for (digits) |byte| switch (byte) {
        '0'...'9' => seen_digit = true,
        '.' => {
            if (seen_point) return false;
            seen_point = true;
        },
        else => return false,
    };
    return seen_digit;
}

/// A time such as `2026-12-05T08:00:00.000Z`.
fn isIsoTime(text: []const u8) bool {
    if (text.len == 0 or text.len > 40) return false;
    for (text) |byte| switch (byte) {
        '0'...'9', 'T', 'Z', ':', '.', '-', '+' => {},
        else => return false,
    };
    return true;
}

fn creditAmount(value: ?std.json.Value) ?[]const u8 {
    const text = jsonString(value) orelse return null;
    return if (isCreditAmount(text)) text else null;
}

fn isoTime(value: ?std.json.Value) ?[]const u8 {
    const text = jsonString(value) orelse return null;
    return if (isIsoTime(text)) text else null;
}

fn jsonString(value: ?std.json.Value) ?[]const u8 {
    const field = value orelse return null;
    return if (field == .string) field.string else null;
}
