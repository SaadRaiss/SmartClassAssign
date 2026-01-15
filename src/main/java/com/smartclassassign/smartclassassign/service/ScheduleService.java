package com.smartclassassign.smartclassassign.service;

import com.smartclassassign.smartclassassign.dao.CourseSessionDAO;
import com.smartclassassign.smartclassassign.entity.*;
import org.bson.Document;

import java.time.DayOfWeek;
import java.time.LocalTime;

public class ScheduleService {

    private final CourseSessionDAO dao = new CourseSessionDAO();
    private final AuditService audit = new AuditService();

    public void create(Long moduleId, Long roomId,
                       DayOfWeek day, LocalTime start, LocalTime end,
                       SessionUser actor) {

        if (!start.isBefore(end)) throw new IllegalArgumentException("Heure début doit être < heure fin.");

        // conflit salle
        if (dao.hasRoomConflict(roomId, day, start, end, null)) {
            throw new IllegalArgumentException("Conflit: salle déjà occupée sur ce créneau.");
        }

        CourseSession cs = new CourseSession();
        cs.setModule(new CourseModule(){{
            setId(moduleId);
        }});
        cs.setRoom(new Room(){{
            setId(roomId);
        }});
        cs.setDay(day);
        cs.setStartTime(start);
        cs.setEndTime(end);

        dao.create(cs);

        audit.log("SCHEDULE_CREATE", actor,
                new Document("moduleId", moduleId)
                        .append("roomId", roomId)
                        .append("day", day.toString())
                        .append("start", start.toString())
                        .append("end", end.toString()));
    }
}
