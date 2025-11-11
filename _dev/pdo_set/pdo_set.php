<?php

/*
|--------------------------------------------------------------------------
| PDO Connection
|--------------------------------------------------------------------------
*/
/* START Example 
** /

$type = 'mysql'; //mysql/postgres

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
        'host'     => '127.0.0.1',
        'port'     => 3306,
        'user'     => 'root',
        'password' => 'mysql',
        'database' => 'mysql',
        'more'     => '',
    ],
];
//getPdoCon($pdo_config[$type])
/* END Example */
function getPdoCon(array $pdo_config = null, $aditional_options = [])
{
    $driver   = $pdo_config['driver']    ?? '';
    $host     = $pdo_config['host']      ?? '';
    $port     = $pdo_config['port']      ?? '';
    $database = $pdo_config['database']  ?? '';
    $user     = $pdo_config['user']      ?? '';
    $password = $pdo_config['password']  ?? '';
    $more     = $pdo_config['more']      ?? '';
    
    try {
        $dsn = "$driver:host=$host;port=$port;dbname=$database;$more";

        $options = [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION];
        $options = array_merge($aditional_options, $options);
    
        // make a database connection
        return $pdo = new PDO( $dsn, $user, $password, $options);
    
    } catch (PDOException $e)
    {
        die($e->getMessage());
    }
    /*
    |--------------------------------------------------------------------------
    | END PDO Connection
    |--------------------------------------------------------------------------
    */
}