use strict;
use warnings;

my $regex = $ENV{BLOCKLIST} ? "blocklist dropped" : "dropped";

our %args = (
    client => {
	header => {
		"User-Agent" => "crawlbot"
	},
	nocheck => 1,
	noresp => 1
    },
    httpd => {
	http => [
	    'header drop "user-agent" "crawlbot"',
	],
	loggrep => {
	    qr/$regex/ => 1,
	},
    },
);

1;
