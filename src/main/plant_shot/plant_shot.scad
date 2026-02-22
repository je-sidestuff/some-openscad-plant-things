
LARGE_VALUE = 100000;

ps_shot_rim_inner_radius  = 2.0;
ps_shot_rim_height        = 2;
ps_shot_rim_taper         = 0.75;
ps_shot_body_inner_radius = 3.0;
ps_shot_body_height       = 10;
ps_shot_body_notch_height = 3;
ps_shot_wall_thick        = 1.75;
ps_shot_flat_extrude      = 1.75;

ps_shot_normal_fn  = 32;
ps_shot_slip_gap   = 0.25;
ps_shot_clasp_gap  = 0.0625;

ps_shot_height            = 2 * ps_shot_rim_height + ps_shot_body_height;
ps_shot_rim_outer_radius  = ps_shot_rim_inner_radius + ps_shot_wall_thick;
ps_shot_body_outer_radius = ps_shot_body_inner_radius + ps_shot_wall_thick;
ps_shot_body_mid_radius   = (ps_shot_body_outer_radius + ps_shot_body_inner_radius) / 2;
ps_shave_height           = 0.125;
  
module shot_shell() {
    
    
  difference() {
    union() {
        hull() {
          translate([0, 0, ps_shot_height - ps_shot_rim_height/2]) {
            cylinder(r1 = ps_shot_rim_outer_radius, 
                    r2 = ps_shot_rim_outer_radius - ps_shot_rim_taper, 
                    h = ps_shot_rim_height, 
                    center = true, $fn = ps_shot_normal_fn);
          }
          translate([0, 0, ps_shot_rim_height/2]) {
            cylinder(r2 = ps_shot_rim_outer_radius, 
                    r1 = ps_shot_rim_outer_radius - ps_shot_rim_taper, 
                    h = ps_shot_rim_height, 
                    center = true, $fn = ps_shot_normal_fn);
          }
          translate([ps_shot_flat_extrude, 0, ps_shot_height - ps_shot_rim_height/2]) {
            cylinder(r1 = ps_shot_rim_outer_radius, 
                    r2 = ps_shot_rim_outer_radius - ps_shot_rim_taper, 
                    h = ps_shot_rim_height, 
                    center = true, $fn = ps_shot_normal_fn);
          }
          translate([ps_shot_flat_extrude, 0, ps_shot_rim_height/2]) {
            cylinder(r2 = ps_shot_rim_outer_radius, 
                    r1 = ps_shot_rim_outer_radius - ps_shot_rim_taper, 
                    h = ps_shot_rim_height, 
                    center = true, $fn = ps_shot_normal_fn);
          }
        }
        hull() {
          translate([0, 0, ps_shot_height/2]) {
            cylinder(r = ps_shot_body_outer_radius, h = ps_shot_body_height, center = true, $fn = ps_shot_normal_fn);
          }
          translate([ps_shot_flat_extrude, 0, ps_shot_height/2]) {
            cylinder(r = ps_shot_body_outer_radius, h = ps_shot_body_height, center = true, $fn = ps_shot_normal_fn);
          }
        }
    }
    union() {
        hull() {
          translate([0, 0, ps_shot_height/2]) {
            cylinder(r = ps_shot_rim_inner_radius, h = ps_shot_height * 1.01, center = true, $fn = ps_shot_normal_fn);
          }
          translate([ps_shot_flat_extrude, 0, ps_shot_height/2]) {
            cylinder(r = ps_shot_rim_inner_radius, h = ps_shot_height * 1.01, center = true, $fn = ps_shot_normal_fn);
          }
        }
        hull() {
          translate([0, 0, ps_shot_height/2]) {
            cylinder(r = ps_shot_body_inner_radius, h = ps_shot_body_height - 1.5 * ps_shot_wall_thick, center = true, $fn = ps_shot_normal_fn);
          }
          translate([ps_shot_flat_extrude, 0, ps_shot_height/2]) {
            cylinder(r = ps_shot_body_inner_radius, h = ps_shot_body_height - 1.5 * ps_shot_wall_thick, center = true, $fn = ps_shot_normal_fn);
          }
        }
    }
  }
}

ps_shot_swivel_radius = 1.5;
ps_shot_swivel_slip_gap = 0.25;
ps_shot_swivel_top_height = 2;
ps_shot_swivel_mid_height = ps_shot_height - 2 * (ps_shot_swivel_top_height + ps_shot_swivel_slip_gap);
ps_shot_swivel_cone_height = 2;

module shot_swivel() {

  difference() {
    translate([0, 0, ps_shot_height/2]) {
      cylinder(h = ps_shot_swivel_mid_height, r = ps_shot_swivel_radius, $fn = ps_shot_normal_fn, center = true);
    }
    union() {
      translate([0, 0, ps_shot_swivel_top_height + ps_shot_swivel_cone_height/2])
        cylinder(r2 = 0, r1 = ps_shot_swivel_radius + ps_shot_swivel_slip_gap*2, h = ps_shot_swivel_cone_height + ps_shot_swivel_slip_gap * 2, $fn = ps_shot_normal_fn, center = true);
      translate([0, 0, ps_shot_height - ps_shot_swivel_top_height - ps_shot_swivel_cone_height/2])
        cylinder(r1 = 0, r2 = ps_shot_swivel_radius + ps_shot_swivel_slip_gap*2, h = ps_shot_swivel_cone_height + ps_shot_swivel_slip_gap * 2, $fn = ps_shot_normal_fn, center = true);
    }
  }

  translate([0, 0, ps_shot_swivel_top_height/2])
    cylinder(h = ps_shot_swivel_top_height, r = ps_shot_swivel_radius, $fn = ps_shot_normal_fn, center = true);
  translate([0, 0, ps_shot_swivel_top_height + ps_shot_swivel_cone_height/2])
    cylinder(r2 = 0, r1 = ps_shot_swivel_radius, h = ps_shot_swivel_cone_height, $fn = ps_shot_normal_fn, center = true);

  translate([0, 0, ps_shot_height - ps_shot_swivel_top_height/2])
    cylinder(h = ps_shot_swivel_top_height, r = ps_shot_swivel_radius, $fn = ps_shot_normal_fn, center = true);
  translate([0, 0, ps_shot_height - ps_shot_swivel_top_height - ps_shot_swivel_cone_height/2])
    cylinder(r1 = 0, r2 = ps_shot_swivel_radius, h = ps_shot_swivel_cone_height, $fn = ps_shot_normal_fn, center = true);
}

module shot_swivel_stator_cutout() {
    
  translate([0, 0, ps_shot_height/2])
    cylinder(h = ps_shot_swivel_mid_height + 2 * ps_shot_slip_gap, 
            r = ps_shot_swivel_radius + ps_shot_slip_gap, 
            $fn = ps_shot_normal_fn, 
            center = true);
    
  translate([0, 0, ps_shot_height/2])
    cylinder(h = ps_shot_height, 
            r = ps_shot_swivel_radius, 
            $fn = ps_shot_normal_fn, 
            center = true);
}

module shot_swivel_rotor_cutout() {
    
  translate([0, 0, ps_shot_swivel_top_height/2])
    cylinder(h = ps_shot_swivel_top_height + 2 * ps_shot_slip_gap,
            // Add extra radius clearance to simplify assembly geometry
            r = ps_shot_swivel_radius + 2 * ps_shot_slip_gap, 
            $fn = ps_shot_normal_fn, 
            center = true);
    
  translate([0, 0, ps_shot_height - ps_shot_swivel_top_height/2])
    cylinder(h = ps_shot_swivel_top_height + 2 * ps_shot_slip_gap,
            // Add extra radius clearance to simplify assembly geometry
            r = ps_shot_swivel_radius + 2 * ps_shot_slip_gap,
            $fn = ps_shot_normal_fn,
            center = true);
    
  translate([0, 0, ps_shot_height/2])
    cylinder(h = ps_shot_height, 
            r = ps_shot_swivel_radius, 
            $fn = ps_shot_normal_fn, 
            center = true);
}

ps_shot_clip_height       = ps_shot_body_height / 2;
ps_shot_clip_opener_width = 2.5;
ps_shot_clip_opener_depth = 1;
ps_shot_clip_ball_rad     = ps_shot_wall_thick / 3;

module shot_clip() {
  
  translate([0, 0, ps_shot_height/2]) {
    hull() {
      translate([0, 0, 0])
        cube([ps_shot_wall_thick, ps_shot_slip_gap, ps_shot_clip_height], center = true);
      translate([0, ps_shot_wall_thick/2, 0])
        cylinder(h = ps_shot_clip_height,
                r = ps_shot_wall_thick/2,
                $fn = ps_shot_normal_fn,
                center = true);
    }
    translate([0, ps_shot_wall_thick/2, ps_shot_clip_height/2])
      sphere(r = ps_shot_clip_ball_rad, $fn = ps_shot_normal_fn);
    translate([0, ps_shot_wall_thick/2, ps_shot_clip_height/-2])
      sphere(r = ps_shot_clip_ball_rad, $fn = ps_shot_normal_fn);
  }
}

module shot_clip_cutout() {
  
  translate([0, 0, ps_shot_height/2]) {
    hull() {
      translate([0, ps_shot_slip_gap/2, 0])
        cube([ps_shot_wall_thick, 
                ps_shot_slip_gap, 
                ps_shot_clip_height + 2 * ps_shot_slip_gap], 
                center = true);
      translate([0, ps_shot_wall_thick/2, 0])
        cylinder(h = ps_shot_clip_height + 2 * ps_shot_slip_gap,
                r = ps_shot_wall_thick/2 + ps_shot_slip_gap,
                $fn = ps_shot_normal_fn,
                center = true);
    }
    translate([0, ps_shot_wall_thick/2, ps_shot_clip_height/2])
      sphere(r = ps_shot_clip_ball_rad + ps_shot_clasp_gap, $fn = ps_shot_normal_fn);
    translate([0, ps_shot_wall_thick/2, ps_shot_clip_height/-2])
      sphere(r = ps_shot_clip_ball_rad + ps_shot_clasp_gap, $fn = ps_shot_normal_fn);
    translate([0, ps_shot_wall_thick + ps_shot_clip_opener_depth/2, 0])
      cube([ps_shot_wall_thick, ps_shot_clip_opener_depth, ps_shot_clip_opener_width], center = true);
  }
}

module shot_rotor() {
  intersection() {
    difference() {
      shot_shell();
      union() {
        translate([ps_shot_swivel_radius - ps_shot_body_outer_radius, 0, 0])
          shot_swivel_stator_cutout();
        translate([ps_shot_body_mid_radius + ps_shot_flat_extrude, 0, 0])
          shot_clip_cutout();
      }
    }
    translate([0, (LARGE_VALUE + ps_shot_slip_gap)/2, 0])
      cube([LARGE_VALUE, LARGE_VALUE, LARGE_VALUE], center = true);
  }
}

module shot_stator() {
  intersection() {
    difference() {
      shot_shell();
      translate([ps_shot_swivel_radius - ps_shot_body_outer_radius, 0, 0])
        shot_swivel_rotor_cutout();
    }
    translate([0, (LARGE_VALUE + ps_shot_slip_gap)/-2, 0])
      cube([LARGE_VALUE, LARGE_VALUE, LARGE_VALUE], center = true);
  }
  translate([ps_shot_body_mid_radius + ps_shot_flat_extrude, 0, 0])
    shot_clip();

  translate([ps_shot_swivel_radius - ps_shot_body_outer_radius, 0, 0])
    shot_swivel();
}

module swivel_centered_stator() {

  translate([ps_shot_body_outer_radius - ps_shot_swivel_radius, 
            ps_shot_height/2,
            0])
    rotate([90, 0, 0])
      shot_stator();
}

module swivel_centered_rotor() {

  difference() {
    rotate([0, 0, 180])
      translate([ps_shot_body_outer_radius - ps_shot_swivel_radius, 
                ps_shot_height/-2,
                0])
        rotate([-90, 0, 0])
          shot_rotor();
    translate([ps_shot_body_outer_radius - ps_shot_swivel_radius, 0, ps_shot_body_outer_radius])
      rotate([90, 0, 0])
        cylinder(h = ps_shot_body_height + 2 * ps_shot_slip_gap,
                r = ps_shot_body_outer_radius + 2 * ps_shot_slip_gap,
                $fn = ps_shot_normal_fn,
                center = true);
  }
}

ps_mouth_half_angle = 45;

module positioned_stator() {
    
  z_offset = (ps_shot_body_outer_radius - ps_shot_swivel_radius) * cos(ps_mouth_half_angle);

  translate([0, 0, z_offset - ps_shave_height])
    rotate([0, -ps_mouth_half_angle, 0])
      swivel_centered_stator();
}

module positioned_stator_overlap_cutout() {

  z_offset = (ps_shot_body_outer_radius - ps_shot_swivel_radius) * cos(ps_mouth_half_angle);

  translate([0, 0, z_offset - ps_shave_height])
    rotate([0, -ps_mouth_half_angle, 0])
      translate([ps_shot_body_outer_radius - ps_shot_swivel_radius, 
                ps_shot_height/2,
                0])
        rotate([90, 0, 0])
          translate([0, 0, ps_shot_height/2])
            cylinder(r = ps_shot_body_outer_radius + ps_shot_slip_gap, 
                    h = ps_shot_body_height + 2 * ps_shot_slip_gap, 
                    center = true, 
                    $fn = ps_shot_normal_fn);
}

module positioned_rotor() {
    
  z_offset = (ps_shot_body_outer_radius - ps_shot_swivel_radius) * cos(ps_mouth_half_angle);

  difference() {
    translate([0, 0, z_offset - ps_shave_height])
      rotate([0, ps_mouth_half_angle, 0])
        swivel_centered_rotor();
      
    positioned_stator_overlap_cutout();
  }
}

ps_support_width = 4;
ps_support_depth = 1;

module plant_shot_assembly() {

  hinge_bottom_height = (ps_shot_body_outer_radius - ps_shot_swivel_radius) * cos(ps_mouth_half_angle) - ps_shave_height - ps_shot_swivel_radius;

  intersection() {
    union() {
      positioned_stator();
      positioned_rotor();
    }
    translate([0, 0, LARGE_VALUE/2]) cube([LARGE_VALUE, LARGE_VALUE, LARGE_VALUE], center = true);
  }

  translate([0, ps_shot_height/2, hinge_bottom_height/2])
    cube([ps_support_width, ps_support_depth, hinge_bottom_height], center = true);
  translate([0, ps_shot_height/-2, hinge_bottom_height/2])
    cube([ps_support_width, ps_support_depth, hinge_bottom_height], center = true);
}



/*/
shot_shell();
//*/
/*/
shot_rotor();
shot_stator();
//*/
//*//
plant_shot_assembly();
//*/



