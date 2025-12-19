<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up()
    {
        Schema::create('application_buttons', function (Blueprint $table) {
            $table->uuid('id')->primary();
            $table->string('label');
            $table->string('btn_class')->nullable();
            $table->string('action')->nullable();
            $table->boolean('status')->default(true);
            $table->integer('sort_order')->default(1);
            $table->timestamps();
            $table->softDeletes();
        });
    }

    public function down()
    {
        Schema::dropIfExists('application_buttons');
    }
};
