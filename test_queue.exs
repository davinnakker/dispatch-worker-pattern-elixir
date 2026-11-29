{:ok, motor_pid} = App.Components.Motor.start()
{:ok, servo_pid} = App.Components.Servo.start()
{:ok, camera_pid} = App.Components.Camera.start()
{:ok, sensor_pid} = App.Components.Sensor.start()

components = %{
    motor: motor_pid,
    servo: servo_pid,
    camera: camera_pid,
    sensor: sensor_pid
}

{:ok, dispatch_pid} = App.Dispatch.start(components)

# tests
send(dispatch_pid, {:command, :servo, {:move, "forward"}})
send(dispatch_pid, {:command, :motor, {:move, "forward"}})
send(dispatch_pid, {:command, :servo, {:destroy, "yady", "yadadada"}}) # unknown command
send(dispatch_pid, {:command, :servo, {:move, "backword"}})
send(dispatch_pid, {:command, :camera, {:record}})
send(dispatch_pid, {:command, :sensor, {:start}})
send(dispatch_pid, {:command, :camera, {:stop}}) # unknown command
send(dispatch_pid, {:command, :sensor, {:read}})
Process.sleep(1000)
