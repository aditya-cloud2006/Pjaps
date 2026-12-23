<?php
/**
 * CLI helper to seed all 17 Probecell Science static pages into an OJS database
 * (requires OJS Static Pages plugin enabled).
 *
 * Usage on server (from OJS root):
 *   php scripts/seed_ojs_static_pages.php <journal_path>
 */

if (php_sapi_name() !== 'cli') {
    exit("Run from CLI.\n");
}

$journalPath = $argv[1] ?? null;
$dataDir = __DIR__ . '/../data';
$journalData = json_decode(file_get_contents($dataDir . '/journal_data.json'), true);

define('INDEX_FILE_LOCATION', getcwd() . '/index.php');
require_once(getcwd() . '/lib/pkp/includes/bootstrap.inc.php');

$journalDao = DAORegistry::getDAO('JournalDAO');
$journal = $journalPath ? $journalDao->getByPath($journalPath) : $journalDao->getAll()->next();
if (!$journal) {
    exit("No journal found.\n");
}

$staticPagesDao = DAORegistry::getDAO('StaticPagesDAO');
if (!$staticPagesDao) {
    exit("Enable the Static Pages plugin in OJS first.\n");
}

$locale = $journal->getPrimaryLocale() ?: 'en_US';
$count = 0;

foreach ($journalData['pages'] as $slug => $meta) {
    $htmlFile = $dataDir . '/pages/' . $slug . '.html';
    if (!file_exists($htmlFile)) continue;

    $pageSlug = strtolower(str_replace('_', '-', $slug));
    $existing = $staticPagesDao->getByPath($journal->getId(), $pageSlug);
    $staticPage = $existing ?: $staticPagesDao->newDataObject();
    $staticPage->setContextId($journal->getId());
    $staticPage->setPath($pageSlug);
    $staticPage->setTitle($meta['title'], $locale);
    $staticPage->setContent(file_get_contents($htmlFile), $locale);

    if ($existing) {
        $staticPagesDao->updateObject($staticPage);
    } else {
        $staticPagesDao->insertObject($staticPage);
    }
    $count++;
    echo "Seeded static page: /{$pageSlug} ({$meta['title']})\n";
}

echo "Done! Seeded {$count} static pages into journal '{$journal->getPath()}'.\n";
