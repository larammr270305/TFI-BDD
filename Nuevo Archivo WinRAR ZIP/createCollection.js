// ======================================================
// 1. training_routines
// ======================================================

db.createCollection("training_routines", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["memberDni", "trainingType", "duration", "date", "exercises"],
      properties: {
        memberDni: {
          bsonType: "int",
          description: "Dni del socio"
        },
        trainingType: {
          bsonType: "string",
          description: "Tipo de entrenamiento"
        },
        duration: {
          bsonType: "int",
          minimum: 1,
          description: "Duración en minutos"
        },
        date:{
            bsonType: "int",
            description: "Fecha de la rutina de entrenamiento"
        },
        exercises: {
          bsonType: "array",
          minItems: 1,
          items: {
            bsonType: "object",
            required: ["name", "sets", "reps"],
            properties: {
              name: {
                bsonType: "string"
              },
              sets: {
                bsonType: "int",
                minimum: 1
              },
              reps: {
                bsonType: "int",
                minimum: 1
              },
              weight: {
                bsonType: ["int","double"]
              },
              rest: {
                bsonType: "int"
              }
            }
          }
        }
      }
    }
  }
});

// ======================================================
// 2. progress_logs
// ======================================================

db.createCollection("progress_logs", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["memberDni", "date"],
      properties: {
        memberId: {
          bsonType: "int"
        },
        date: {
          bsonType: "date"
        },
        measurements: {
          bsonType: "object",
          description: "Las mediciones son variables según el socio"
        },
        notes: {
          bsonType: "string"
        }
      }
    }
  }
});

// ======================================================
// 3. body_measurements
// ======================================================

db.createCollection("body_measurements", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["memberDni", "timestamp", "measurementType", "value"],
      properties: {
        memberId: {
          bsonType: "int"
        },
        timestamp: {
          bsonType: "date"
        },
        measurementType: {
          bsonType: "string"
        },
        value: {
          bsonType: ["int","double"]
        },
        unit: {
          bsonType: "string"
        }
      }
    }
  }
});

// ======================================================
// 4. access_logs
// ======================================================

db.createCollection("access_logs", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "memberDni",
        "branchId",
        "turnstile",
        "event",
        "timestamp"
      ],
      properties: {
        memberId: {
          bsonType: "int"
        },
        branchId: {
          bsonType: "int"
        },
        turnstile: {
          bsonType: "string"
        },
        event: {
          enum: ["check-in","check-out"]
        },
        timestamp: {
          bsonType: "date"
        }
      }
    }
  }
});

// ======================================================
// 5. equipment_iot
// ======================================================

db.createCollection("equipment_iot", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "equipmentId",
        "equipmentType",
        "timestamp",
        "sensors"
      ],
      properties: {
        equipmentId: {
          bsonType: "int"
        },
        equipmentType: {
          bsonType: "string"
        },
        timestamp: {
          bsonType: "date"
        },
        sensors: {
          bsonType: "object",
          description: "Los sensores cambian según el tipo de equipo"
        }
      }
    }
  }
});

// ======================================================
// 6. class_feedback
// ======================================================

db.createCollection("class_feedback", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "memberDni",
        "classId",
        "teacherLegajo",
        "ratings"
      ],
      properties: {
        memberId: {
          bsonType: "int",
          description:"DNI del socio"
        },
        classId: {
          bsonType: "int",
          description:"ID de la clase"
        },
        teacherLegajo: {
          bsonType: "int",
          description:"Legajo del profesor"
        },
        ratings: {
          bsonType: "array",
          items:{
            bsonType:"object",
            required:["criterion","score"],
            properties:{
                criterion:{
                    bsonType:"string"
                },
                score:{
                    bsonType:"int",
                    minimum:1,
                    maximun:5
                }
            }
          }
        },
        comments: {
          bsonType: "string"
        },
        questions: {
          bsonType: "array"
        }
      }
    }
  }
});