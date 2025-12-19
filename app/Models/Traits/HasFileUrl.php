<?php

namespace App\Models\Traits;

trait HasFileUrl
{
    protected function fileUrlOrNull($file)
    {
        if (!empty($file)) {
            if (filter_var($file, FILTER_VALIDATE_URL)) {
                return $file;
            }
            return asset('storage/' . ltrim($file, '/'));
        }
        return null;
    }
}
