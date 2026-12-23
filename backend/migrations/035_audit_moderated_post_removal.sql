ALTER TABLE community_moderation_events
    DROP CONSTRAINT community_moderation_events_action_check,
    ADD CONSTRAINT community_moderation_events_action_check
        CHECK (action IN (
            'leader_added',
            'leader_removed',
            'member_removed',
            'ownership_transferred',
            'feedback_status_changed',
            'post_removed'
        ));
