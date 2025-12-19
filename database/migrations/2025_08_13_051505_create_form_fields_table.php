<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('form_fields', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->uuid('form_section_id')->nullable();
            $table->string('identifier');
            $table->string('name');
            $table->text('label');
            $table->string('type')->comment('text, textarea, select, checkbox, radio, file, date, time, datetime, email, number, url, password, hidden');
            $table->json('options')->nullable();
            $table->text('default_value')->nullable();
            $table->boolean('required')->default(false);
            $table->boolean('visible')->default(true);
            $table->boolean('computed')->default(false);
            $table->boolean('readonly')->default(false);
            $table->boolean('disabled')->default(false);
            $table->string('class')->nullable();
            $table->string('fid')->nullable();
            $table->string('placeholder')->nullable();
            $table->string('pattern')->nullable();
            $table->boolean('add_more')->default(false);
            $table->integer('sort_order')->default(1);
            $table->integer('max_length')->nullable();
            $table->integer('min_length')->nullable();
            $table->json('validation')->nullable();
            $table->string('info_text')->nullable();
            $table->string('tooltip')->nullable();
            $table->string('table')->nullable();
            $table->string('column')->nullable();
            $table->json('attributes')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('form_fields');
    }
};
