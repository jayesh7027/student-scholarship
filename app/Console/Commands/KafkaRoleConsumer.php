<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Junges\Kafka\Facades\Kafka;
use Junges\Kafka\Contracts\ConsumerMessage;

class KafkaRoleConsumer extends Command
{
    // THIS is what registers the command!
    protected $signature = 'kafka:consume-roles';

    protected $description = 'Consume messages from roles-topic';

    public function handle()
    {
        $consumer = Kafka::consumer(['roles-topic'], 'laravel-group')
            ->withHandler(function (ConsumerMessage $message) {
                logger()->info('Received Kafka message: ', $message->getBody());
            })
            ->build();

        $consumer->consume();
    }
}
