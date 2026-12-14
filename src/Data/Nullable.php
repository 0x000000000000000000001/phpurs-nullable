<?php
declare(strict_types=1);

#[\PhpursExport('null')]
function nullValue(): mixed
{
    return null;
}

function notNull(mixed $x): mixed
{
    return $x;
}

function nullable(mixed $a, mixed $r, callable $f): mixed
{
    return $a === null ? $r : $f($a);
}
