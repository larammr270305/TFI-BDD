// ======================================================
// AGG1
// Promedio de duración de rutinas por tipo de entrenamiento
// ======================================================

db.training_routines.aggregate([
    {
        $group: {
            _id: "$trainingType",
            averageDuration: {
                $avg: "$duration"
            }
        }
    }
]);

// ======================================================
// AGG2
// Top 10 socios con más check-ins por mes
// ======================================================

db.access_logs.aggregate([
    {
        $match: {
            event: "check-in"
        }
    },
    {
        $group: {
            _id: {
                year: {
                    $year: "$timestamp"
                },
                month: {
                    $month: "$timestamp"
                },
                memberDni: "$memberDni"
            },
            totalCheckIns: {
                $sum: 1
            }
        }
    },
    {
        $sort: {
            totalCheckIns: -1
        }
    },
    {
        $limit: 10
    }
]);

// ======================================================
// AGG3
// Evolución del peso promedio de socios por mes
// ======================================================

db.progress_logs.aggregate([
    {
        $match: {
            "measurements.weight": {
                $exists: true
            }
        }
    },
    {
        $group: {
            _id: {
                year: {
                    $year: "$date"
                },
                month: {
                    $month: "$date"
                }
            },
            averageWeight: {
                $avg: "$measurements.weight"
            }
        }
    },
    {
        $sort: {
            "_id.year": 1,
            "_id.month": 1
        }
    }
]);

// ======================================================
// AGG4
// Equipos que necesitan mantenimiento
// ======================================================

db.equipment_iot.aggregate([
    {
        $match: {
            $or: [
                {
                    "sensors.hoursUsed": {
                        $gte: 300
                    }
                },
                {
                    "sensors.vibration": {
                        $gte: 2
                    }
                }
            ]
        }
    },
    {
        $project: {
            _id: 0,
            equipmentId: 1,
            equipmentType: 1,
            hoursUsed: "$sensors.hoursUsed",
            vibration: "$sensors.vibration"
        }
    }
]);

// ======================================================
// Datos auxiliares para AGG5
// (equivalentes a las tablas clase y empleado)
// ======================================================

db.classes.insertMany([
    {
        id_clase: 1,
        nombre: "Spinning"
    },
    {
        id_clase: 2,
        nombre: "Yoga"
    }
]);

db.teachers.insertMany([
    {
        legajo: 1,
        nombre: "Juan Pérez"
    },
    {
        legajo: 2,
        nombre: "María Gómez"
    }
]);

// ======================================================
// AGG5
// Rating promedio por clase y por profesor
// ======================================================

db.class_feedback.aggregate([

    {
        $unwind: "$ratings"
    },

    {
        $lookup: {
            from: "classes",
            localField: "classId",
            foreignField: "id_clase",
            as: "class"
        }
    },

    {
        $lookup: {
            from: "teachers",
            localField: "teacherLegajo",
            foreignField: "legajo",
            as: "teacher"
        }
    },

    {
        $group: {
            _id: {
                classId: "$classId",
                teacherLegajo: "$teacherLegajo"
            },
            averageRating: {
                $avg: "$ratings.score"
            },
            className: {
                $first: {
                    $arrayElemAt: [
                        "$class.nombre",
                        0
                    ]
                }
            },
            teacherName: {
                $first: {
                    $arrayElemAt: [
                        "$teacher.nombre",
                        0
                    ]
                }
            }
        }
    }
]);