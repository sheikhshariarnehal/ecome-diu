<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Support\Facades\Storage;

class Ad extends Model
{
    use HasFactory;

    protected $guarded = ['id'];

    public function media(): BelongsTo
    {
        return $this->belongsTo(Media::class, 'media_id');
    }

    public function thumbnail(): Attribute
    {
        return Attribute::make(
            get: function ($value, array $attributes) {
                $banner = $attributes['banner'] ?? $this->banner ?? null;
                if ($banner && Storage::exists($banner)) {
                    return Storage::url($banner);
                }
                if ($this->media && Storage::exists($this->media->src)) {
                    return Storage::url($this->media->src);
                }
                return asset('default/default.jpg');
            }
        );
    }
}
