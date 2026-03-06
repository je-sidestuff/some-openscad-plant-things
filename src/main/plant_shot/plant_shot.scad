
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

TOOTH_PICK_RADIUS = 1.75;
  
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


module shot_shell_cutout(
        rim_outer_radius  = ps_shot_rim_outer_radius,
        body_outer_radius = ps_shot_body_outer_radius
    ) {

  union() {
    hull() {
      translate([0, 0, ps_shot_height - ps_shot_rim_height/2]) {
        cylinder(r1 = rim_outer_radius + ps_shot_slip_gap/2, 
                r2 = rim_outer_radius - ps_shot_rim_taper + ps_shot_slip_gap/2, 
                h = ps_shot_rim_height, 
                center = true, $fn = ps_shot_normal_fn);
      }
      translate([0, 0, ps_shot_rim_height/2]) {
        cylinder(r2 = rim_outer_radius + ps_shot_slip_gap/2, 
                r1 = rim_outer_radius - ps_shot_rim_taper + ps_shot_slip_gap/2, 
                h = ps_shot_rim_height, 
                center = true, $fn = ps_shot_normal_fn);
      }
      translate([ps_shot_flat_extrude, 0, ps_shot_height - ps_shot_rim_height/2]) {
        cylinder(r1 = rim_outer_radius + ps_shot_slip_gap/2, 
                r2 = rim_outer_radius - ps_shot_rim_taper + ps_shot_slip_gap/2, 
                h = ps_shot_rim_height, 
                center = true, $fn = ps_shot_normal_fn);
      }
      translate([ps_shot_flat_extrude, 0, ps_shot_rim_height/2]) {
        cylinder(r2 = rim_outer_radius + ps_shot_slip_gap/2, 
                r1 = rim_outer_radius - ps_shot_rim_taper + ps_shot_slip_gap/2, 
                h = ps_shot_rim_height, 
                center = true, $fn = ps_shot_normal_fn);
      }
    }
    hull() {
      translate([0, 0, ps_shot_height/2]) {
        cylinder(r = body_outer_radius + ps_shot_slip_gap/2, 
                h = ps_shot_body_height, 
                center = true, 
                $fn = ps_shot_normal_fn);
      }
      translate([ps_shot_flat_extrude, 0, ps_shot_height/2]) {
        cylinder(r = body_outer_radius + ps_shot_slip_gap/2, 
                h = ps_shot_body_height, 
                center = true, 
                $fn = ps_shot_normal_fn);
      }
    }
  }
}

ps_trough_units       = 3;
ps_trough_wall_thick  = 1.5;
ps_trough_floor_thick = 1.5;
ps_trough_height      = 10;

module shot_trough() {

  shot_distance = 2 * (ps_shot_body_inner_radius + ps_shot_wall_thick) + ps_shot_flat_extrude + ps_shot_slip_gap;
  trough_length = ps_trough_units * shot_distance + ps_trough_wall_thick;
  trough_width  = 2 * (ps_shot_body_inner_radius + ps_shot_wall_thick + ps_shot_slip_gap + ps_trough_wall_thick); 

  difference() {
    translate([0, 0, ps_trough_height/2])
      cube([trough_length, trough_width, ps_trough_height], center = true);
    // We use a for-loop as a simple alternative to a hull that preserves the rim shape
    for(i = [0 : 1 : trough_length])
      translate([(shot_distance * (ps_trough_units - 1))/-2 + i, 0, ps_trough_floor_thick])
        shot_shell_cutout();
  }
}

module shot_trough_box(include_ends = true) {

  shot_distance = 2 * (ps_shot_body_inner_radius + ps_shot_wall_thick) + ps_shot_flat_extrude + ps_shot_slip_gap;
  trough_length = ps_trough_units * shot_distance + ps_trough_wall_thick;
  trough_width  = 2 * (ps_shot_body_inner_radius + ps_shot_wall_thick + ps_shot_slip_gap + ps_trough_wall_thick);
  box_length    = include_ends ? trough_length + 2 * (ps_trough_wall_thick + ps_shot_slip_gap) : trough_length;
  box_width     = trough_width + 2 * (ps_trough_wall_thick + ps_shot_slip_gap);
    
  difference() {
    translate([0, 0, ps_trough_height/2])
      cube([box_length, box_width, ps_trough_height], center = true);
    translate([0, 0, ps_trough_height/2 + ps_trough_floor_thick])
      cube([trough_length + 2 * ps_shot_slip_gap,
            trough_width + 2 * ps_shot_slip_gap,
            ps_trough_height], center = true);
  }
}

ps_pod_ring_outer_radius = 22;
ps_pod_ring_inner_radius = 18;
ps_pod_ring_thickness    = 2;
ps_pod_wall_length       = 14;
ps_pod_wall_height       = 55;
ps_pod_wall_thickness    = 1.5;
ps_pod_shot_depth        = 20;
ps_pod_shot_wall_thick   = 1.25;

module shot_pod_draft() {

  difference() {
    translate([0, 0, ps_pod_ring_thickness/2])
      cylinder(r = ps_pod_ring_outer_radius, 
                h = ps_pod_ring_thickness, 
                center = true, 
                $fn = ps_shot_normal_fn);
    cylinder(r = ps_pod_ring_inner_radius, 
                h = LARGE_VALUE, 
                center = true, 
                $fn = ps_shot_normal_fn);
  }
  
  translate([ps_pod_wall_length/2, 0, ps_pod_wall_height/2])
    cube([ps_pod_wall_length, ps_pod_wall_thickness, ps_pod_wall_height], center = true);
  
  
  intersection() {
    translate([ps_pod_wall_length/2, 5, ps_pod_shot_depth]) {
      difference() {
        hull() {
          rotate([0, 0, 90]) {
            minkowski() {
              shot_shell_cutout();
              scale([1, 1, 0.5]) sphere(r = ps_pod_shot_wall_thick, $fn = 16);
            }
          }
          translate([0, LARGE_VALUE, 0]) {
            rotate([0, 0, 90]) {
              minkowski() {
                shot_shell_cutout();
                scale([1, 1, 0.5]) sphere(r = ps_pod_shot_wall_thick, $fn = 16);
              }
            }
          }
        }
        for(i = [0 : 1 : ps_pod_wall_length]) {
          translate([0, i, 0]) rotate([0, 0, 90]) {
            minkowski() {
              shot_shell_cutout();
              scale([0.001, 0.001, 1]) sphere(r = ps_pod_shot_wall_thick, $fn = 16);
            }
          }
        }
      }
    }
    cylinder(r = ps_pod_wall_length, 
            h = LARGE_VALUE, 
            center = true, 
            $fn = ps_shot_normal_fn);
  }
}


module shot_pod_side_positive() {
  
  translate([ps_pod_wall_length/2, 0, ps_pod_wall_height/2])
    cube([ps_pod_wall_length, ps_pod_wall_thickness, ps_pod_wall_height], center = true);
  
  translate([ps_pod_ring_inner_radius/2, 0, ps_pod_ring_thickness/2])
    cube([ps_pod_ring_inner_radius, ps_pod_wall_thickness, ps_pod_ring_thickness], center = true);
  
  intersection() {
    union() {
      hull() {
        translate([ps_pod_wall_length/2, 0, ps_pod_shot_depth + ps_shot_height/2]) {
          cylinder(r = ps_shot_body_inner_radius + ps_shot_wall_thick + ps_pod_shot_wall_thick, 
                h = ps_shot_body_height, 
                center = true, 
                $fn = ps_shot_normal_fn);
        }
        translate([ps_pod_wall_length/2, ps_pod_ring_inner_radius, ps_pod_shot_depth + ps_shot_height/2]) {
          cylinder(r = ps_shot_body_inner_radius + ps_shot_wall_thick + ps_pod_shot_wall_thick, 
                h = ps_shot_body_height, 
                center = true, 
                $fn = ps_shot_normal_fn);
        }
        translate([ps_pod_wall_length/2, 0, ps_pod_shot_depth + ps_shot_height/2]) {
          cylinder(r = ps_pod_wall_thickness/2, 
                h = ps_pod_wall_height * 0.75, 
                center = true, 
                $fn = ps_shot_normal_fn);
        }
      }
      hull() {
        translate([ps_pod_wall_length/2, 0, ps_pod_shot_depth]) {
          rotate([0, 0, 90]) {
            minkowski() {
              shot_shell_cutout();
              scale([1, 1, 0.5]) sphere(r = ps_pod_shot_wall_thick, $fn = 16);
            }
          }
        }
        translate([ps_pod_wall_length/2, ps_pod_ring_inner_radius, ps_pod_shot_depth]) {
          rotate([0, 0, 90]) {
            minkowski() {
              shot_shell_cutout();
              scale([1, 1, 0.5]) sphere(r = ps_pod_shot_wall_thick, $fn = 16);
            }
          }
        }
      }
    }
    hull() {
      translate([ps_pod_wall_length/2, 0, ps_pod_shot_depth + ps_shot_height/2]) {
        rotate([0, 90, 0]) {
          cylinder(r = ps_pod_ring_inner_radius * 0.5, 
                h = ps_pod_wall_length, 
                center = true, 
                $fn = ps_shot_normal_fn);
        }
      }
      translate([ps_pod_wall_length/2, ps_pod_ring_inner_radius * 2, ps_pod_shot_depth + ps_shot_height/2]) {
        rotate([0, 90, 0]) {
          cylinder(r = ps_pod_wall_thickness/2, 
                h = ps_pod_wall_length, 
                center = true, 
                $fn = ps_shot_normal_fn);
        }
      }
    }
  }
}

ps_shot_clip_squeeze = 0.1;

module shot_pod_side_cutout() {
    
  hull() {
    translate([ps_pod_wall_length/2, 0, ps_pod_shot_depth + ps_shot_height/2]) {
        cylinder(r = ps_shot_body_inner_radius - ps_shot_clip_squeeze, 
                h = ps_shot_body_height, 
                center = true, 
                $fn = ps_shot_normal_fn);
    }
    translate([ps_pod_wall_length/2, ps_pod_ring_inner_radius * 2, ps_pod_shot_depth + ps_shot_height/2]) {
        cylinder(r = ps_shot_body_inner_radius - ps_shot_wall_thick, 
                h = ps_shot_body_height, 
                center = true, 
                $fn = ps_shot_normal_fn);
    }
    translate([ps_pod_wall_length/2, ps_pod_wall_thickness * 1.5, ps_pod_shot_depth + ps_shot_height/2]) {
        cylinder(r = ps_pod_wall_thickness * 0.875, 
                h = ps_pod_wall_height/2.5, 
                center = true, 
                $fn = ps_shot_normal_fn);
    }
  }
  
  translate([ps_pod_wall_length/2, 2, ps_pod_shot_depth]) {
    rotate([0, 0, 90]) shot_shell_cutout(
        rim_outer_radius  = ps_shot_rim_outer_radius + ps_shot_slip_gap,
        body_outer_radius = ps_shot_body_outer_radius + ps_shot_slip_gap
    );
  }
  for(i = [0 : 2 : ps_pod_wall_length]) {
      translate([ps_pod_wall_length/2, 2 + i, ps_pod_shot_depth]) rotate([0, 0, 90]) shot_shell_cutout(
        rim_outer_radius  = ps_shot_rim_outer_radius - ps_shot_slip_gap/2,
        body_outer_radius = ps_shot_body_outer_radius - ps_shot_slip_gap/2
    );
  }
  
  translate([ps_pod_wall_length/2, 2, ps_pod_shot_depth + ps_shot_height/2]) {
    rotate([90, 0, 0]) cylinder(r = TOOTH_PICK_RADIUS, 
                h = ps_pod_wall_height, 
                center = true, 
                $fn = ps_shot_normal_fn);
  }
}

/*/
shot_shell();
//*/
/*/
shot_rotor();
shot_stator();
//*/
/*//
plant_shot_assembly();
//*/
/*//
shot_trough();
//*/
/*//
shot_trough_box();
//*/


ps_number_of_pod_sides = 3;
ps_pod_main_angle = 360/ps_number_of_pod_sides;


module shot_pod() {
  intersection() {
    difference() {
      union() {
        for(i = [ps_pod_main_angle : ps_pod_main_angle : 360]) {
          rotate([0, 0, i]) shot_pod_side_positive();
        }
      }
      union() {
        for(i = [ps_pod_main_angle : ps_pod_main_angle : 360]) {
          rotate([0, 0, i]) shot_pod_side_cutout();
        }
      }
    }
        cylinder(r = ps_pod_wall_length, 
                h = LARGE_VALUE, 
                center = true, 
                $fn = ps_shot_normal_fn);
    }

    difference() {
      translate([0, 0, ps_pod_ring_thickness/2])
        cylinder(r = ps_pod_ring_outer_radius, 
                    h = ps_pod_ring_thickness, 
                    center = true, 
                    $fn = ps_shot_normal_fn);
      union() {
        for(i = [ps_pod_main_angle : ps_pod_main_angle : 360]) {
          rotate([0, 0, i]) {
            hull() {
              translate([ps_pod_wall_length/2, 2 + ps_shot_wall_thick * 2, ps_pod_shot_depth]) {
                cylinder(r = ps_shot_body_inner_radius + ps_shot_wall_thick, 
                    h = LARGE_VALUE, 
                    center = true, 
                    $fn = ps_shot_normal_fn);
              }
              translate([ps_pod_wall_length/2, 2 + ps_shot_wall_thick * 2 + ps_pod_wall_length, ps_pod_shot_depth]) {
                cylinder(r = ps_shot_body_inner_radius + ps_shot_wall_thick, 
                    h = LARGE_VALUE, 
                    center = true, 
                    $fn = ps_shot_normal_fn);
              }
            }
          }
        }
      }
    }
}

/*/
shot_pod();
//*/

/*/
  union() {
    for(i = [ps_pod_main_angle : ps_pod_main_angle : 360]) {
      rotate([0, 0, i]) shot_pod_side_positive();
    }
  }
  translate([120, 0, 0]) union() {
    for(i = [ps_pod_main_angle : ps_pod_main_angle : 360]) {
      rotate([0, 0, i]) shot_pod_side_cutout();
    }
  }
//*/

//translate([50, 0, 0]) shot_pod_draft();
//rotate([0, 0, 90]) shot_pod();
//rotate([0, 0, 180]) shot_pod();
//rotate([0, 0, 270]) shot_pod();


//ps_trough_units       = 3;
//ps_trough_wall_thick  = 1.5;
//ps_trough_floor_thick = 1.5;
//ps_trough_height      = 10;

ps_shot_tray_number_of_rows       = 6;
ps_shot_tray_aqueduct_width       = 15;
ps_shot_tray_aqueduct_height      = 25;
ps_shot_tray_aqueduct_wall_height = 15;

module shot_tray() {

  shot_distance = 2 * (ps_shot_body_inner_radius + ps_shot_wall_thick) + ps_shot_flat_extrude + ps_shot_slip_gap;
  trough_length = ps_trough_units * shot_distance + ps_trough_wall_thick;
  trough_width  = 2 * (ps_shot_body_inner_radius + ps_shot_wall_thick + ps_shot_slip_gap + ps_trough_wall_thick);
  box_length    = trough_length;
  box_width     = trough_width + 2 * (ps_trough_wall_thick + ps_shot_slip_gap);
    
  full_aqueduct_height = ps_shot_tray_aqueduct_wall_height + ps_shot_tray_aqueduct_height;

  // Trough boxes are perpendicular to the tray
  tray_length = box_width * ps_shot_tray_number_of_rows;
  tray_width  = box_length * 2 + ps_shot_tray_aqueduct_width;

  translate([0, 0, ps_trough_floor_thick/2]) {
    cube([tray_length, tray_width, ps_trough_floor_thick], center = true);
  }
  
  for(i = [0 : 1 : ps_shot_tray_number_of_rows-1]) {
    translate([i*box_width + (box_width - tray_length)/2, (tray_width - box_length)/2, 0]) {
      rotate([0, 0, 90]) shot_trough_box(false);
    }
    translate([i*box_width + (box_width - tray_length)/2, (box_length - tray_width)/2, 0]) {
      rotate([0, 0, 90]) shot_trough_box(false);
    }
  }
  
  translate([0, 0, full_aqueduct_height/2]) {
    difference() {
      union() {
        cube([tray_length, ps_shot_tray_aqueduct_width, full_aqueduct_height], center = true);
      }
      union() {
        translate([0, 0, full_aqueduct_height/2]) {
          cube([tray_length - 2 * ps_trough_wall_thick,
                ps_shot_tray_aqueduct_width - 2 * ps_trough_wall_thick,
                2 * ps_shot_tray_aqueduct_wall_height],
                center = true);
        }
      }
    }
  }
}

shot_tray();
