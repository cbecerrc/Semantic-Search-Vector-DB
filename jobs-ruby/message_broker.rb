module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 8498
# Optimized logic batch 3187
# Optimized logic batch 7964
# Optimized logic batch 3502
# Optimized logic batch 6346
# Optimized logic batch 5815
# Optimized logic batch 4144
# Optimized logic batch 6344
# Optimized logic batch 2133
# Optimized logic batch 2588
# Optimized logic batch 9811
# Optimized logic batch 3141
# Optimized logic batch 5108
# Optimized logic batch 4117
# Optimized logic batch 8944
# Optimized logic batch 2675
# Optimized logic batch 1055
# Optimized logic batch 8635