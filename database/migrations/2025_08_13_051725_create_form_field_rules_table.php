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
        Schema::create('form_field_rules', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->string('source_field_key');
            $table->string('target_field_key');
            $table->string('rule_type')->comment('equals, not_equals, contains, not_contains, greater_than, less_than, calculation, click, change, check, uncheck.');
            $table->string('value')->nullable();
            $table->json('formula')->nullable();
            $table->string('action')->comment('show, hide, enable, disable');
            $table->boolean('required')->default(false);
            $table->timestamps();
            $table->softDeletes();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('form_field_rules');
    }
};
