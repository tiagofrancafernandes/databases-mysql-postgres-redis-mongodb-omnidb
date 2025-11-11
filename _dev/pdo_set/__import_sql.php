<?php
require_once(__DIR__ . '/pdo_set.php');

/* BEGIN EXAMPLE CONFIG *
$pdo_config = [
    'pgsql' => [
        'driver'   => 'pgsql',
        'host'     => '127.0.0.1',
        'port'     => 5432,
        'user'     => 'postgres',
        'password' => 'postgres',
        'database' => 'postgres',
        'more'     => '',
    ],
    'mysql' => [
        'driver'   => 'mysql',
        'host'     => '192.168.15.10',
        'port'     => 3306,
        'user'     => 'root',
        'password' => 'mysql',
        'database' => 'ata_database',
        'more'     => '',
    ],
];
/* END EXAMPLE CONFIG */

$_config = [
  'driver'   => 'pgsql',
  'host'     => '192.168.15.10',
  'port'     => 1010,
  'user'     => 'postgres',
  'password' => 'postgres',
  'database' => 'local_pontomais',
  'more'     => '',
];

$pdo = getPdoCon($_config);

if ($pdo ?? null)
{
    $sql_file = __DIR__.'/../pontomais_si_2021-01-07.sql';

    if(!file_exists($sql_file))
        throw new \Exception('Failed to open stream. No such file or directory:  "'. $sql_file. '"');

    $sql = file_get_contents($sql_file);

    // works regardless of statements emulation
    $pdo->setAttribute(PDO::ATTR_EMULATE_PREPARES, 0);
    $pdo->exec($sql);

    echo PHP_EOL ."The SQL file \"$sql_file\"  was imported to the \"". $pdo_config[$type]['database'] ."\" database successfully! ". PHP_EOL.PHP_EOL;
}
