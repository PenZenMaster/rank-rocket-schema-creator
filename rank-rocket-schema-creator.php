<?php
/**
 * Plugin Name: Rank Rocket Schema Creator
 * Description: Creates valid schema markup for your WordPress site to improve SEO and enhance search engine visibility.
 * Version: 0.0.2
 * Author: George Penzenik
 * Author URI: https://rankrocket.co
 *
 * @package RankRocketSchemaCreator
 */

// Prevent direct access.
defined( 'ABSPATH' ) || exit;

add_action( 'admin_menu', 'rank_rocket_add_settings_page' );

/**
 * Registers the plugin settings page under Settings.
 *
 * @return void
 */
function rank_rocket_add_settings_page() {
	add_options_page(
		'Rank Rocket Schema',               // Page title.
		'Rank Rocket Schema',               // Menu title.
		'manage_options',                   // Capability.
		'rank-rocket-schema',               // Menu slug.
		'rank_rocket_render_settings_page'  // Callback function.
	);
}

/**
 * Renders the plugin settings page.
 *
 * @return void
 */
function rank_rocket_render_settings_page() {
	?>
	<div class="wrap">
		<h1>Rank Rocket Schema Creator</h1>
		<p>This is the beginning of greatness.</p>
	</div>
	<?php
}
