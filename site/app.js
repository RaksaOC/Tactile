var hd=0,ru=1,ud=2;var ou=1,fd=2,rs=3,As=0,On=1,li=2,Is=0,Rs=1,Qr=2,au=3,lu=4,dd=5,er=100,pd=101,md=102,gd=103,yd=104,vd=200,_d=201,xd=202,Md=203,cc=204,hc=205,bd=206,Sd=207,Ed=208,wd=209,Td=210,Ad=211,Rd=212,Cd=213,Pd=214,Fc=0,Oc=1,Bc=2,Nr=3,kc=4,Hc=5,zc=6,Vc=7,cu=0,Id=1,Ld=2,Qi=0,Dd=1,Nd=2,Ud=3,Fd=4,Od=5,Bd=6,kd=7;var hu=300,Gr=301,Wr=302,Qc=303,Gc=304,el=306,Do=1e3,tr=1001,uc=1002,si=1003,Hd=1004;var nl=1005;var zi=1006,Wc=1007;var os=1008;var as=1009,uu=1010,fu=1011,Go=1012,Xc=1013,ar=1014,Gi=1015,lr=1016,qc=1017,Yc=1018,Xr=1020,du=35902,pu=1021,mu=1022,Ai=1023,gu=1024,yu=1025,Dr=1026,Ur=1027,Zc=1028,$c=1029,vu=1030,Kc=1031;var Jc=1033,il=33776,sl=33777,rl=33778,ol=33779,jc=35840,t0=35841,e0=35842,n0=35843,i0=36196,s0=37492,r0=37496,o0=37808,a0=37809,l0=37810,c0=37811,h0=37812,u0=37813,f0=37814,d0=37815,p0=37816,m0=37817,g0=37818,y0=37819,v0=37820,_0=37821,al=36492,x0=36494,M0=36495,_u=36283,b0=36284,S0=36285,E0=36286;var Ra=2300,fc=2301,lc=2302,Wh=2400,Xh=2401,qh=2402;var zd=3200,Vd=3201;var xu=0,Qd=1,Ls="",rn="srgb",Fr="srgb-linear",Ca="linear",Ve="srgb";var Lr=7680;var Yh=519,Gd=512,Wd=513,Xd=514,Mu=515,qd=516,Yd=517,Zd=518,$d=519,Zh=35044;var bu="300 es",ns=2e3,Pa=2001;var Cs=class{addEventListener(t,e){this._listeners===void 0&&(this._listeners={});let n=this._listeners;n[t]===void 0&&(n[t]=[]),n[t].indexOf(e)===-1&&n[t].push(e)}hasEventListener(t,e){let n=this._listeners;return n===void 0?!1:n[t]!==void 0&&n[t].indexOf(e)!==-1}removeEventListener(t,e){let n=this._listeners;if(n===void 0)return;let s=n[t];if(s!==void 0){let r=s.indexOf(e);r!==-1&&s.splice(r,1)}}dispatchEvent(t){let e=this._listeners;if(e===void 0)return;let n=e[t.type];if(n!==void 0){t.target=this;let s=n.slice(0);for(let r=0,o=s.length;r<o;r++)s[r].call(this,t);t.target=null}}},zn=["00","01","02","03","04","05","06","07","08","09","0a","0b","0c","0d","0e","0f","10","11","12","13","14","15","16","17","18","19","1a","1b","1c","1d","1e","1f","20","21","22","23","24","25","26","27","28","29","2a","2b","2c","2d","2e","2f","30","31","32","33","34","35","36","37","38","39","3a","3b","3c","3d","3e","3f","40","41","42","43","44","45","46","47","48","49","4a","4b","4c","4d","4e","4f","50","51","52","53","54","55","56","57","58","59","5a","5b","5c","5d","5e","5f","60","61","62","63","64","65","66","67","68","69","6a","6b","6c","6d","6e","6f","70","71","72","73","74","75","76","77","78","79","7a","7b","7c","7d","7e","7f","80","81","82","83","84","85","86","87","88","89","8a","8b","8c","8d","8e","8f","90","91","92","93","94","95","96","97","98","99","9a","9b","9c","9d","9e","9f","a0","a1","a2","a3","a4","a5","a6","a7","a8","a9","aa","ab","ac","ad","ae","af","b0","b1","b2","b3","b4","b5","b6","b7","b8","b9","ba","bb","bc","bd","be","bf","c0","c1","c2","c3","c4","c5","c6","c7","c8","c9","ca","cb","cc","cd","ce","cf","d0","d1","d2","d3","d4","d5","d6","d7","d8","d9","da","db","dc","dd","de","df","e0","e1","e2","e3","e4","e5","e6","e7","e8","e9","ea","eb","ec","ed","ee","ef","f0","f1","f2","f3","f4","f5","f6","f7","f8","f9","fa","fb","fc","fd","fe","ff"],Nf=1234567,Ea=Math.PI/180,No=180/Math.PI;function qr(){let i=Math.random()*4294967295|0,t=Math.random()*4294967295|0,e=Math.random()*4294967295|0,n=Math.random()*4294967295|0;return(zn[i&255]+zn[i>>8&255]+zn[i>>16&255]+zn[i>>24&255]+"-"+zn[t&255]+zn[t>>8&255]+"-"+zn[t>>16&15|64]+zn[t>>24&255]+"-"+zn[e&63|128]+zn[e>>8&255]+"-"+zn[e>>16&255]+zn[e>>24&255]+zn[n&255]+zn[n>>8&255]+zn[n>>16&255]+zn[n>>24&255]).toLowerCase()}function xe(i,t,e){return Math.max(t,Math.min(e,i))}function Su(i,t){return(i%t+t)%t}function km(i,t,e,n,s){return n+(i-t)*(s-n)/(e-t)}function Hm(i,t,e){return i!==t?(e-i)/(t-i):0}function wa(i,t,e){return(1-e)*i+e*t}function zm(i,t,e,n){return wa(i,t,1-Math.exp(-e*n))}function Vm(i,t=1){return t-Math.abs(Su(i,t*2)-t)}function Qm(i,t,e){return i<=t?0:i>=e?1:(i=(i-t)/(e-t),i*i*(3-2*i))}function Gm(i,t,e){return i<=t?0:i>=e?1:(i=(i-t)/(e-t),i*i*i*(i*(i*6-15)+10))}function Wm(i,t){return i+Math.floor(Math.random()*(t-i+1))}function Xm(i,t){return i+Math.random()*(t-i)}function qm(i){return i*(.5-Math.random())}function Ym(i){i!==void 0&&(Nf=i);let t=Nf+=1831565813;return t=Math.imul(t^t>>>15,t|1),t^=t+Math.imul(t^t>>>7,t|61),((t^t>>>14)>>>0)/4294967296}function Zm(i){return i*Ea}function $m(i){return i*No}function Km(i){return(i&i-1)===0&&i!==0}function Jm(i){return Math.pow(2,Math.ceil(Math.log(i)/Math.LN2))}function jm(i){return Math.pow(2,Math.floor(Math.log(i)/Math.LN2))}function t1(i,t,e,n,s){let r=Math.cos,o=Math.sin,a=r(e/2),l=o(e/2),c=r((t+n)/2),h=o((t+n)/2),u=r((t-n)/2),f=o((t-n)/2),p=r((n-t)/2),g=o((n-t)/2);switch(s){case"XYX":i.set(a*h,l*u,l*f,a*c);break;case"YZY":i.set(l*f,a*h,l*u,a*c);break;case"ZXZ":i.set(l*u,l*f,a*h,a*c);break;case"XZX":i.set(a*h,l*g,l*p,a*c);break;case"YXY":i.set(l*p,a*h,l*g,a*c);break;case"ZYZ":i.set(l*g,l*p,a*h,a*c);break;default:console.warn("THREE.MathUtils: .setQuaternionFromProperEuler() encountered an unknown order: "+s)}}function Po(i,t){switch(t.constructor){case Float32Array:return i;case Uint32Array:return i/4294967295;case Uint16Array:return i/65535;case Uint8Array:return i/255;case Int32Array:return Math.max(i/2147483647,-1);case Int16Array:return Math.max(i/32767,-1);case Int8Array:return Math.max(i/127,-1);default:throw new Error("Invalid component type.")}}function Yn(i,t){switch(t.constructor){case Float32Array:return i;case Uint32Array:return Math.round(i*4294967295);case Uint16Array:return Math.round(i*65535);case Uint8Array:return Math.round(i*255);case Int32Array:return Math.round(i*2147483647);case Int16Array:return Math.round(i*32767);case Int8Array:return Math.round(i*127);default:throw new Error("Invalid component type.")}}var Eu={DEG2RAD:Ea,RAD2DEG:No,generateUUID:qr,clamp:xe,euclideanModulo:Su,mapLinear:km,inverseLerp:Hm,lerp:wa,damp:zm,pingpong:Vm,smoothstep:Qm,smootherstep:Gm,randInt:Wm,randFloat:Xm,randFloatSpread:qm,seededRandom:Ym,degToRad:Zm,radToDeg:$m,isPowerOfTwo:Km,ceilPowerOfTwo:Jm,floorPowerOfTwo:jm,setQuaternionFromProperEuler:t1,normalize:Yn,denormalize:Po},gt=class i{constructor(t=0,e=0){i.prototype.isVector2=!0,this.x=t,this.y=e}get width(){return this.x}set width(t){this.x=t}get height(){return this.y}set height(t){this.y=t}set(t,e){return this.x=t,this.y=e,this}setScalar(t){return this.x=t,this.y=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y)}copy(t){return this.x=t.x,this.y=t.y,this}add(t){return this.x+=t.x,this.y+=t.y,this}addScalar(t){return this.x+=t,this.y+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this}subScalar(t){return this.x-=t,this.y-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this}multiply(t){return this.x*=t.x,this.y*=t.y,this}multiplyScalar(t){return this.x*=t,this.y*=t,this}divide(t){return this.x/=t.x,this.y/=t.y,this}divideScalar(t){return this.multiplyScalar(1/t)}applyMatrix3(t){let e=this.x,n=this.y,s=t.elements;return this.x=s[0]*e+s[3]*n+s[6],this.y=s[1]*e+s[4]*n+s[7],this}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this}clamp(t,e){return this.x=xe(this.x,t.x,e.x),this.y=xe(this.y,t.y,e.y),this}clampScalar(t,e){return this.x=xe(this.x,t,e),this.y=xe(this.y,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(xe(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this}negate(){return this.x=-this.x,this.y=-this.y,this}dot(t){return this.x*t.x+this.y*t.y}cross(t){return this.x*t.y-this.y*t.x}lengthSq(){return this.x*this.x+this.y*this.y}length(){return Math.sqrt(this.x*this.x+this.y*this.y)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)}normalize(){return this.divideScalar(this.length()||1)}angle(){return Math.atan2(-this.y,-this.x)+Math.PI}angleTo(t){let e=Math.sqrt(this.lengthSq()*t.lengthSq());if(e===0)return Math.PI/2;let n=this.dot(t)/e;return Math.acos(xe(n,-1,1))}distanceTo(t){return Math.sqrt(this.distanceToSquared(t))}distanceToSquared(t){let e=this.x-t.x,n=this.y-t.y;return e*e+n*n}manhattanDistanceTo(t){return Math.abs(this.x-t.x)+Math.abs(this.y-t.y)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this}equals(t){return t.x===this.x&&t.y===this.y}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this}rotateAround(t,e){let n=Math.cos(e),s=Math.sin(e),r=this.x-t.x,o=this.y-t.y;return this.x=r*n-o*s+t.x,this.y=r*s+o*n+t.y,this}random(){return this.x=Math.random(),this.y=Math.random(),this}*[Symbol.iterator](){yield this.x,yield this.y}},ae=class i{constructor(t,e,n,s,r,o,a,l,c){i.prototype.isMatrix3=!0,this.elements=[1,0,0,0,1,0,0,0,1],t!==void 0&&this.set(t,e,n,s,r,o,a,l,c)}set(t,e,n,s,r,o,a,l,c){let h=this.elements;return h[0]=t,h[1]=s,h[2]=a,h[3]=e,h[4]=r,h[5]=l,h[6]=n,h[7]=o,h[8]=c,this}identity(){return this.set(1,0,0,0,1,0,0,0,1),this}copy(t){let e=this.elements,n=t.elements;return e[0]=n[0],e[1]=n[1],e[2]=n[2],e[3]=n[3],e[4]=n[4],e[5]=n[5],e[6]=n[6],e[7]=n[7],e[8]=n[8],this}extractBasis(t,e,n){return t.setFromMatrix3Column(this,0),e.setFromMatrix3Column(this,1),n.setFromMatrix3Column(this,2),this}setFromMatrix4(t){let e=t.elements;return this.set(e[0],e[4],e[8],e[1],e[5],e[9],e[2],e[6],e[10]),this}multiply(t){return this.multiplyMatrices(this,t)}premultiply(t){return this.multiplyMatrices(t,this)}multiplyMatrices(t,e){let n=t.elements,s=e.elements,r=this.elements,o=n[0],a=n[3],l=n[6],c=n[1],h=n[4],u=n[7],f=n[2],p=n[5],g=n[8],y=s[0],m=s[3],d=s[6],R=s[1],_=s[4],M=s[7],C=s[2],A=s[5],w=s[8];return r[0]=o*y+a*R+l*C,r[3]=o*m+a*_+l*A,r[6]=o*d+a*M+l*w,r[1]=c*y+h*R+u*C,r[4]=c*m+h*_+u*A,r[7]=c*d+h*M+u*w,r[2]=f*y+p*R+g*C,r[5]=f*m+p*_+g*A,r[8]=f*d+p*M+g*w,this}multiplyScalar(t){let e=this.elements;return e[0]*=t,e[3]*=t,e[6]*=t,e[1]*=t,e[4]*=t,e[7]*=t,e[2]*=t,e[5]*=t,e[8]*=t,this}determinant(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],o=t[4],a=t[5],l=t[6],c=t[7],h=t[8];return e*o*h-e*a*c-n*r*h+n*a*l+s*r*c-s*o*l}invert(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],o=t[4],a=t[5],l=t[6],c=t[7],h=t[8],u=h*o-a*c,f=a*l-h*r,p=c*r-o*l,g=e*u+n*f+s*p;if(g===0)return this.set(0,0,0,0,0,0,0,0,0);let y=1/g;return t[0]=u*y,t[1]=(s*c-h*n)*y,t[2]=(a*n-s*o)*y,t[3]=f*y,t[4]=(h*e-s*l)*y,t[5]=(s*r-a*e)*y,t[6]=p*y,t[7]=(n*l-c*e)*y,t[8]=(o*e-n*r)*y,this}transpose(){let t,e=this.elements;return t=e[1],e[1]=e[3],e[3]=t,t=e[2],e[2]=e[6],e[6]=t,t=e[5],e[5]=e[7],e[7]=t,this}getNormalMatrix(t){return this.setFromMatrix4(t).invert().transpose()}transposeIntoArray(t){let e=this.elements;return t[0]=e[0],t[1]=e[3],t[2]=e[6],t[3]=e[1],t[4]=e[4],t[5]=e[7],t[6]=e[2],t[7]=e[5],t[8]=e[8],this}setUvTransform(t,e,n,s,r,o,a){let l=Math.cos(r),c=Math.sin(r);return this.set(n*l,n*c,-n*(l*o+c*a)+o+t,-s*c,s*l,-s*(-c*o+l*a)+a+e,0,0,1),this}scale(t,e){return this.premultiply(xh.makeScale(t,e)),this}rotate(t){return this.premultiply(xh.makeRotation(-t)),this}translate(t,e){return this.premultiply(xh.makeTranslation(t,e)),this}makeTranslation(t,e){return t.isVector2?this.set(1,0,t.x,0,1,t.y,0,0,1):this.set(1,0,t,0,1,e,0,0,1),this}makeRotation(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,-n,0,n,e,0,0,0,1),this}makeScale(t,e){return this.set(t,0,0,0,e,0,0,0,1),this}equals(t){let e=this.elements,n=t.elements;for(let s=0;s<9;s++)if(e[s]!==n[s])return!1;return!0}fromArray(t,e=0){for(let n=0;n<9;n++)this.elements[n]=t[n+e];return this}toArray(t=[],e=0){let n=this.elements;return t[e]=n[0],t[e+1]=n[1],t[e+2]=n[2],t[e+3]=n[3],t[e+4]=n[4],t[e+5]=n[5],t[e+6]=n[6],t[e+7]=n[7],t[e+8]=n[8],t}clone(){return new this.constructor().fromArray(this.elements)}},xh=new ae;function wu(i){for(let t=i.length-1;t>=0;--t)if(i[t]>=65535)return!0;return!1}function Ia(i){return document.createElementNS("http://www.w3.org/1999/xhtml",i)}function Kd(){let i=Ia("canvas");return i.style.display="block",i}var Uf={};function cr(i){i in Uf||(Uf[i]=!0,console.warn(i))}function Jd(i,t,e){return new Promise(function(n,s){function r(){switch(i.clientWaitSync(t,i.SYNC_FLUSH_COMMANDS_BIT,0)){case i.WAIT_FAILED:s();break;case i.TIMEOUT_EXPIRED:setTimeout(r,e);break;default:n()}}setTimeout(r,e)})}function jd(i){let t=i.elements;t[2]=.5*t[2]+.5*t[3],t[6]=.5*t[6]+.5*t[7],t[10]=.5*t[10]+.5*t[11],t[14]=.5*t[14]+.5*t[15]}function tp(i){let t=i.elements;t[11]===-1?(t[10]=-t[10]-1,t[14]=-t[14]):(t[10]=-t[10],t[14]=-t[14]+1)}var Ff=new ae().set(.4123908,.3575843,.1804808,.212639,.7151687,.0721923,.0193308,.1191948,.9505322),Of=new ae().set(3.2409699,-1.5373832,-.4986108,-.9692436,1.8759675,.0415551,.0556301,-.203977,1.0569715);function e1(){let i={enabled:!0,workingColorSpace:Fr,spaces:{},convert:function(s,r,o){return this.enabled===!1||r===o||!r||!o||(this.spaces[r].transfer===Ve&&(s.r=Ts(s.r),s.g=Ts(s.g),s.b=Ts(s.b)),this.spaces[r].primaries!==this.spaces[o].primaries&&(s.applyMatrix3(this.spaces[r].toXYZ),s.applyMatrix3(this.spaces[o].fromXYZ)),this.spaces[o].transfer===Ve&&(s.r=Lo(s.r),s.g=Lo(s.g),s.b=Lo(s.b))),s},fromWorkingColorSpace:function(s,r){return this.convert(s,this.workingColorSpace,r)},toWorkingColorSpace:function(s,r){return this.convert(s,r,this.workingColorSpace)},getPrimaries:function(s){return this.spaces[s].primaries},getTransfer:function(s){return s===Ls?Ca:this.spaces[s].transfer},getLuminanceCoefficients:function(s,r=this.workingColorSpace){return s.fromArray(this.spaces[r].luminanceCoefficients)},define:function(s){Object.assign(this.spaces,s)},_getMatrix:function(s,r,o){return s.copy(this.spaces[r].toXYZ).multiply(this.spaces[o].fromXYZ)},_getDrawingBufferColorSpace:function(s){return this.spaces[s].outputColorSpaceConfig.drawingBufferColorSpace},_getUnpackColorSpace:function(s=this.workingColorSpace){return this.spaces[s].workingColorSpaceConfig.unpackColorSpace}},t=[.64,.33,.3,.6,.15,.06],e=[.2126,.7152,.0722],n=[.3127,.329];return i.define({[Fr]:{primaries:t,whitePoint:n,transfer:Ca,toXYZ:Ff,fromXYZ:Of,luminanceCoefficients:e,workingColorSpaceConfig:{unpackColorSpace:rn},outputColorSpaceConfig:{drawingBufferColorSpace:rn}},[rn]:{primaries:t,whitePoint:n,transfer:Ve,toXYZ:Ff,fromXYZ:Of,luminanceCoefficients:e,outputColorSpaceConfig:{drawingBufferColorSpace:rn}}}),i}var De=e1();function Ts(i){return i<.04045?i*.0773993808:Math.pow(i*.9478672986+.0521327014,2.4)}function Lo(i){return i<.0031308?i*12.92:1.055*Math.pow(i,.41666)-.055}var yo,dc=class{static getDataURL(t){if(/^data:/i.test(t.src)||typeof HTMLCanvasElement>"u")return t.src;let e;if(t instanceof HTMLCanvasElement)e=t;else{yo===void 0&&(yo=Ia("canvas")),yo.width=t.width,yo.height=t.height;let n=yo.getContext("2d");t instanceof ImageData?n.putImageData(t,0,0):n.drawImage(t,0,0,t.width,t.height),e=yo}return e.toDataURL("image/png")}static sRGBToLinear(t){if(typeof HTMLImageElement<"u"&&t instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&t instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&t instanceof ImageBitmap){let e=Ia("canvas");e.width=t.width,e.height=t.height;let n=e.getContext("2d");n.drawImage(t,0,0,t.width,t.height);let s=n.getImageData(0,0,t.width,t.height),r=s.data;for(let o=0;o<r.length;o++)r[o]=Ts(r[o]/255)*255;return n.putImageData(s,0,0),e}else if(t.data){let e=t.data.slice(0);for(let n=0;n<e.length;n++)e instanceof Uint8Array||e instanceof Uint8ClampedArray?e[n]=Math.floor(Ts(e[n]/255)*255):e[n]=Ts(e[n]);return{data:e,width:t.width,height:t.height}}else return console.warn("THREE.ImageUtils.sRGBToLinear(): Unsupported image type. No color space conversion applied."),t}},n1=0,Uo=class{constructor(t=null){this.isSource=!0,Object.defineProperty(this,"id",{value:n1++}),this.uuid=qr(),this.data=t,this.dataReady=!0,this.version=0}set needsUpdate(t){t===!0&&this.version++}toJSON(t){let e=t===void 0||typeof t=="string";if(!e&&t.images[this.uuid]!==void 0)return t.images[this.uuid];let n={uuid:this.uuid,url:""},s=this.data;if(s!==null){let r;if(Array.isArray(s)){r=[];for(let o=0,a=s.length;o<a;o++)s[o].isDataTexture?r.push(Mh(s[o].image)):r.push(Mh(s[o]))}else r=Mh(s);n.url=r}return e||(t.images[this.uuid]=n),n}};function Mh(i){return typeof HTMLImageElement<"u"&&i instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&i instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&i instanceof ImageBitmap?dc.getDataURL(i):i.data?{data:Array.from(i.data),width:i.width,height:i.height,type:i.data.constructor.name}:(console.warn("THREE.Texture: Unable to serialize Texture."),{})}var i1=0,$n=class i extends Cs{constructor(t=i.DEFAULT_IMAGE,e=i.DEFAULT_MAPPING,n=tr,s=tr,r=zi,o=os,a=Ai,l=as,c=i.DEFAULT_ANISOTROPY,h=Ls){super(),this.isTexture=!0,Object.defineProperty(this,"id",{value:i1++}),this.uuid=qr(),this.name="",this.source=new Uo(t),this.mipmaps=[],this.mapping=e,this.channel=0,this.wrapS=n,this.wrapT=s,this.magFilter=r,this.minFilter=o,this.anisotropy=c,this.format=a,this.internalFormat=null,this.type=l,this.offset=new gt(0,0),this.repeat=new gt(1,1),this.center=new gt(0,0),this.rotation=0,this.matrixAutoUpdate=!0,this.matrix=new ae,this.generateMipmaps=!0,this.premultiplyAlpha=!1,this.flipY=!0,this.unpackAlignment=4,this.colorSpace=h,this.userData={},this.version=0,this.onUpdate=null,this.renderTarget=null,this.isRenderTargetTexture=!1,this.pmremVersion=0}get image(){return this.source.data}set image(t=null){this.source.data=t}updateMatrix(){this.matrix.setUvTransform(this.offset.x,this.offset.y,this.repeat.x,this.repeat.y,this.rotation,this.center.x,this.center.y)}clone(){return new this.constructor().copy(this)}copy(t){return this.name=t.name,this.source=t.source,this.mipmaps=t.mipmaps.slice(0),this.mapping=t.mapping,this.channel=t.channel,this.wrapS=t.wrapS,this.wrapT=t.wrapT,this.magFilter=t.magFilter,this.minFilter=t.minFilter,this.anisotropy=t.anisotropy,this.format=t.format,this.internalFormat=t.internalFormat,this.type=t.type,this.offset.copy(t.offset),this.repeat.copy(t.repeat),this.center.copy(t.center),this.rotation=t.rotation,this.matrixAutoUpdate=t.matrixAutoUpdate,this.matrix.copy(t.matrix),this.generateMipmaps=t.generateMipmaps,this.premultiplyAlpha=t.premultiplyAlpha,this.flipY=t.flipY,this.unpackAlignment=t.unpackAlignment,this.colorSpace=t.colorSpace,this.renderTarget=t.renderTarget,this.isRenderTargetTexture=t.isRenderTargetTexture,this.userData=JSON.parse(JSON.stringify(t.userData)),this.needsUpdate=!0,this}toJSON(t){let e=t===void 0||typeof t=="string";if(!e&&t.textures[this.uuid]!==void 0)return t.textures[this.uuid];let n={metadata:{version:4.6,type:"Texture",generator:"Texture.toJSON"},uuid:this.uuid,name:this.name,image:this.source.toJSON(t).uuid,mapping:this.mapping,channel:this.channel,repeat:[this.repeat.x,this.repeat.y],offset:[this.offset.x,this.offset.y],center:[this.center.x,this.center.y],rotation:this.rotation,wrap:[this.wrapS,this.wrapT],format:this.format,internalFormat:this.internalFormat,type:this.type,colorSpace:this.colorSpace,minFilter:this.minFilter,magFilter:this.magFilter,anisotropy:this.anisotropy,flipY:this.flipY,generateMipmaps:this.generateMipmaps,premultiplyAlpha:this.premultiplyAlpha,unpackAlignment:this.unpackAlignment};return Object.keys(this.userData).length>0&&(n.userData=this.userData),e||(t.textures[this.uuid]=n),n}dispose(){this.dispatchEvent({type:"dispose"})}transformUv(t){if(this.mapping!==hu)return t;if(t.applyMatrix3(this.matrix),t.x<0||t.x>1)switch(this.wrapS){case Do:t.x=t.x-Math.floor(t.x);break;case tr:t.x=t.x<0?0:1;break;case uc:Math.abs(Math.floor(t.x)%2)===1?t.x=Math.ceil(t.x)-t.x:t.x=t.x-Math.floor(t.x);break}if(t.y<0||t.y>1)switch(this.wrapT){case Do:t.y=t.y-Math.floor(t.y);break;case tr:t.y=t.y<0?0:1;break;case uc:Math.abs(Math.floor(t.y)%2)===1?t.y=Math.ceil(t.y)-t.y:t.y=t.y-Math.floor(t.y);break}return this.flipY&&(t.y=1-t.y),t}set needsUpdate(t){t===!0&&(this.version++,this.source.needsUpdate=!0)}set needsPMREMUpdate(t){t===!0&&this.pmremVersion++}};$n.DEFAULT_IMAGE=null;$n.DEFAULT_MAPPING=hu;$n.DEFAULT_ANISOTROPY=1;var Ne=class i{constructor(t=0,e=0,n=0,s=1){i.prototype.isVector4=!0,this.x=t,this.y=e,this.z=n,this.w=s}get width(){return this.z}set width(t){this.z=t}get height(){return this.w}set height(t){this.w=t}set(t,e,n,s){return this.x=t,this.y=e,this.z=n,this.w=s,this}setScalar(t){return this.x=t,this.y=t,this.z=t,this.w=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setZ(t){return this.z=t,this}setW(t){return this.w=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;case 2:this.z=e;break;case 3:this.w=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;case 2:return this.z;case 3:return this.w;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y,this.z,this.w)}copy(t){return this.x=t.x,this.y=t.y,this.z=t.z,this.w=t.w!==void 0?t.w:1,this}add(t){return this.x+=t.x,this.y+=t.y,this.z+=t.z,this.w+=t.w,this}addScalar(t){return this.x+=t,this.y+=t,this.z+=t,this.w+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this.z=t.z+e.z,this.w=t.w+e.w,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this.z+=t.z*e,this.w+=t.w*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this.z-=t.z,this.w-=t.w,this}subScalar(t){return this.x-=t,this.y-=t,this.z-=t,this.w-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this.z=t.z-e.z,this.w=t.w-e.w,this}multiply(t){return this.x*=t.x,this.y*=t.y,this.z*=t.z,this.w*=t.w,this}multiplyScalar(t){return this.x*=t,this.y*=t,this.z*=t,this.w*=t,this}applyMatrix4(t){let e=this.x,n=this.y,s=this.z,r=this.w,o=t.elements;return this.x=o[0]*e+o[4]*n+o[8]*s+o[12]*r,this.y=o[1]*e+o[5]*n+o[9]*s+o[13]*r,this.z=o[2]*e+o[6]*n+o[10]*s+o[14]*r,this.w=o[3]*e+o[7]*n+o[11]*s+o[15]*r,this}divide(t){return this.x/=t.x,this.y/=t.y,this.z/=t.z,this.w/=t.w,this}divideScalar(t){return this.multiplyScalar(1/t)}setAxisAngleFromQuaternion(t){this.w=2*Math.acos(t.w);let e=Math.sqrt(1-t.w*t.w);return e<1e-4?(this.x=1,this.y=0,this.z=0):(this.x=t.x/e,this.y=t.y/e,this.z=t.z/e),this}setAxisAngleFromRotationMatrix(t){let e,n,s,r,l=t.elements,c=l[0],h=l[4],u=l[8],f=l[1],p=l[5],g=l[9],y=l[2],m=l[6],d=l[10];if(Math.abs(h-f)<.01&&Math.abs(u-y)<.01&&Math.abs(g-m)<.01){if(Math.abs(h+f)<.1&&Math.abs(u+y)<.1&&Math.abs(g+m)<.1&&Math.abs(c+p+d-3)<.1)return this.set(1,0,0,0),this;e=Math.PI;let _=(c+1)/2,M=(p+1)/2,C=(d+1)/2,A=(h+f)/4,w=(u+y)/4,L=(g+m)/4;return _>M&&_>C?_<.01?(n=0,s=.707106781,r=.707106781):(n=Math.sqrt(_),s=A/n,r=w/n):M>C?M<.01?(n=.707106781,s=0,r=.707106781):(s=Math.sqrt(M),n=A/s,r=L/s):C<.01?(n=.707106781,s=.707106781,r=0):(r=Math.sqrt(C),n=w/r,s=L/r),this.set(n,s,r,e),this}let R=Math.sqrt((m-g)*(m-g)+(u-y)*(u-y)+(f-h)*(f-h));return Math.abs(R)<.001&&(R=1),this.x=(m-g)/R,this.y=(u-y)/R,this.z=(f-h)/R,this.w=Math.acos((c+p+d-1)/2),this}setFromMatrixPosition(t){let e=t.elements;return this.x=e[12],this.y=e[13],this.z=e[14],this.w=e[15],this}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this.z=Math.min(this.z,t.z),this.w=Math.min(this.w,t.w),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this.z=Math.max(this.z,t.z),this.w=Math.max(this.w,t.w),this}clamp(t,e){return this.x=xe(this.x,t.x,e.x),this.y=xe(this.y,t.y,e.y),this.z=xe(this.z,t.z,e.z),this.w=xe(this.w,t.w,e.w),this}clampScalar(t,e){return this.x=xe(this.x,t,e),this.y=xe(this.y,t,e),this.z=xe(this.z,t,e),this.w=xe(this.w,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(xe(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this.z=Math.floor(this.z),this.w=Math.floor(this.w),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this.z=Math.ceil(this.z),this.w=Math.ceil(this.w),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this.z=Math.round(this.z),this.w=Math.round(this.w),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this.z=Math.trunc(this.z),this.w=Math.trunc(this.w),this}negate(){return this.x=-this.x,this.y=-this.y,this.z=-this.z,this.w=-this.w,this}dot(t){return this.x*t.x+this.y*t.y+this.z*t.z+this.w*t.w}lengthSq(){return this.x*this.x+this.y*this.y+this.z*this.z+this.w*this.w}length(){return Math.sqrt(this.x*this.x+this.y*this.y+this.z*this.z+this.w*this.w)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)+Math.abs(this.z)+Math.abs(this.w)}normalize(){return this.divideScalar(this.length()||1)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this.z+=(t.z-this.z)*e,this.w+=(t.w-this.w)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this.z=t.z+(e.z-t.z)*n,this.w=t.w+(e.w-t.w)*n,this}equals(t){return t.x===this.x&&t.y===this.y&&t.z===this.z&&t.w===this.w}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this.z=t[e+2],this.w=t[e+3],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t[e+2]=this.z,t[e+3]=this.w,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this.z=t.getZ(e),this.w=t.getW(e),this}random(){return this.x=Math.random(),this.y=Math.random(),this.z=Math.random(),this.w=Math.random(),this}*[Symbol.iterator](){yield this.x,yield this.y,yield this.z,yield this.w}},pc=class extends Cs{constructor(t=1,e=1,n={}){super(),this.isRenderTarget=!0,this.width=t,this.height=e,this.depth=1,this.scissor=new Ne(0,0,t,e),this.scissorTest=!1,this.viewport=new Ne(0,0,t,e);let s={width:t,height:e,depth:1};n=Object.assign({generateMipmaps:!1,internalFormat:null,minFilter:zi,depthBuffer:!0,stencilBuffer:!1,resolveDepthBuffer:!0,resolveStencilBuffer:!0,depthTexture:null,samples:0,count:1},n);let r=new $n(s,n.mapping,n.wrapS,n.wrapT,n.magFilter,n.minFilter,n.format,n.type,n.anisotropy,n.colorSpace);r.flipY=!1,r.generateMipmaps=n.generateMipmaps,r.internalFormat=n.internalFormat,this.textures=[];let o=n.count;for(let a=0;a<o;a++)this.textures[a]=r.clone(),this.textures[a].isRenderTargetTexture=!0,this.textures[a].renderTarget=this;this.depthBuffer=n.depthBuffer,this.stencilBuffer=n.stencilBuffer,this.resolveDepthBuffer=n.resolveDepthBuffer,this.resolveStencilBuffer=n.resolveStencilBuffer,this._depthTexture=null,this.depthTexture=n.depthTexture,this.samples=n.samples}get texture(){return this.textures[0]}set texture(t){this.textures[0]=t}set depthTexture(t){this._depthTexture!==null&&(this._depthTexture.renderTarget=null),t!==null&&(t.renderTarget=this),this._depthTexture=t}get depthTexture(){return this._depthTexture}setSize(t,e,n=1){if(this.width!==t||this.height!==e||this.depth!==n){this.width=t,this.height=e,this.depth=n;for(let s=0,r=this.textures.length;s<r;s++)this.textures[s].image.width=t,this.textures[s].image.height=e,this.textures[s].image.depth=n;this.dispose()}this.viewport.set(0,0,t,e),this.scissor.set(0,0,t,e)}clone(){return new this.constructor().copy(this)}copy(t){this.width=t.width,this.height=t.height,this.depth=t.depth,this.scissor.copy(t.scissor),this.scissorTest=t.scissorTest,this.viewport.copy(t.viewport),this.textures.length=0;for(let e=0,n=t.textures.length;e<n;e++){this.textures[e]=t.textures[e].clone(),this.textures[e].isRenderTargetTexture=!0,this.textures[e].renderTarget=this;let s=Object.assign({},t.textures[e].image);this.textures[e].source=new Uo(s)}return this.depthBuffer=t.depthBuffer,this.stencilBuffer=t.stencilBuffer,this.resolveDepthBuffer=t.resolveDepthBuffer,this.resolveStencilBuffer=t.resolveStencilBuffer,t.depthTexture!==null&&(this.depthTexture=t.depthTexture.clone()),this.samples=t.samples,this}dispose(){this.dispatchEvent({type:"dispose"})}},wi=class extends pc{constructor(t=1,e=1,n={}){super(t,e,n),this.isWebGLRenderTarget=!0}},La=class extends $n{constructor(t=null,e=1,n=1,s=1){super(null),this.isDataArrayTexture=!0,this.image={data:t,width:e,height:n,depth:s},this.magFilter=si,this.minFilter=si,this.wrapR=tr,this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1,this.layerUpdates=new Set}addLayerUpdate(t){this.layerUpdates.add(t)}clearLayerUpdates(){this.layerUpdates.clear()}};var mc=class extends $n{constructor(t=null,e=1,n=1,s=1){super(null),this.isData3DTexture=!0,this.image={data:t,width:e,height:n,depth:s},this.magFilter=si,this.minFilter=si,this.wrapR=tr,this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1}};var ri=class{constructor(t=0,e=0,n=0,s=1){this.isQuaternion=!0,this._x=t,this._y=e,this._z=n,this._w=s}static slerpFlat(t,e,n,s,r,o,a){let l=n[s+0],c=n[s+1],h=n[s+2],u=n[s+3],f=r[o+0],p=r[o+1],g=r[o+2],y=r[o+3];if(a===0){t[e+0]=l,t[e+1]=c,t[e+2]=h,t[e+3]=u;return}if(a===1){t[e+0]=f,t[e+1]=p,t[e+2]=g,t[e+3]=y;return}if(u!==y||l!==f||c!==p||h!==g){let m=1-a,d=l*f+c*p+h*g+u*y,R=d>=0?1:-1,_=1-d*d;if(_>Number.EPSILON){let C=Math.sqrt(_),A=Math.atan2(C,d*R);m=Math.sin(m*A)/C,a=Math.sin(a*A)/C}let M=a*R;if(l=l*m+f*M,c=c*m+p*M,h=h*m+g*M,u=u*m+y*M,m===1-a){let C=1/Math.sqrt(l*l+c*c+h*h+u*u);l*=C,c*=C,h*=C,u*=C}}t[e]=l,t[e+1]=c,t[e+2]=h,t[e+3]=u}static multiplyQuaternionsFlat(t,e,n,s,r,o){let a=n[s],l=n[s+1],c=n[s+2],h=n[s+3],u=r[o],f=r[o+1],p=r[o+2],g=r[o+3];return t[e]=a*g+h*u+l*p-c*f,t[e+1]=l*g+h*f+c*u-a*p,t[e+2]=c*g+h*p+a*f-l*u,t[e+3]=h*g-a*u-l*f-c*p,t}get x(){return this._x}set x(t){this._x=t,this._onChangeCallback()}get y(){return this._y}set y(t){this._y=t,this._onChangeCallback()}get z(){return this._z}set z(t){this._z=t,this._onChangeCallback()}get w(){return this._w}set w(t){this._w=t,this._onChangeCallback()}set(t,e,n,s){return this._x=t,this._y=e,this._z=n,this._w=s,this._onChangeCallback(),this}clone(){return new this.constructor(this._x,this._y,this._z,this._w)}copy(t){return this._x=t.x,this._y=t.y,this._z=t.z,this._w=t.w,this._onChangeCallback(),this}setFromEuler(t,e=!0){let n=t._x,s=t._y,r=t._z,o=t._order,a=Math.cos,l=Math.sin,c=a(n/2),h=a(s/2),u=a(r/2),f=l(n/2),p=l(s/2),g=l(r/2);switch(o){case"XYZ":this._x=f*h*u+c*p*g,this._y=c*p*u-f*h*g,this._z=c*h*g+f*p*u,this._w=c*h*u-f*p*g;break;case"YXZ":this._x=f*h*u+c*p*g,this._y=c*p*u-f*h*g,this._z=c*h*g-f*p*u,this._w=c*h*u+f*p*g;break;case"ZXY":this._x=f*h*u-c*p*g,this._y=c*p*u+f*h*g,this._z=c*h*g+f*p*u,this._w=c*h*u-f*p*g;break;case"ZYX":this._x=f*h*u-c*p*g,this._y=c*p*u+f*h*g,this._z=c*h*g-f*p*u,this._w=c*h*u+f*p*g;break;case"YZX":this._x=f*h*u+c*p*g,this._y=c*p*u+f*h*g,this._z=c*h*g-f*p*u,this._w=c*h*u-f*p*g;break;case"XZY":this._x=f*h*u-c*p*g,this._y=c*p*u-f*h*g,this._z=c*h*g+f*p*u,this._w=c*h*u+f*p*g;break;default:console.warn("THREE.Quaternion: .setFromEuler() encountered an unknown order: "+o)}return e===!0&&this._onChangeCallback(),this}setFromAxisAngle(t,e){let n=e/2,s=Math.sin(n);return this._x=t.x*s,this._y=t.y*s,this._z=t.z*s,this._w=Math.cos(n),this._onChangeCallback(),this}setFromRotationMatrix(t){let e=t.elements,n=e[0],s=e[4],r=e[8],o=e[1],a=e[5],l=e[9],c=e[2],h=e[6],u=e[10],f=n+a+u;if(f>0){let p=.5/Math.sqrt(f+1);this._w=.25/p,this._x=(h-l)*p,this._y=(r-c)*p,this._z=(o-s)*p}else if(n>a&&n>u){let p=2*Math.sqrt(1+n-a-u);this._w=(h-l)/p,this._x=.25*p,this._y=(s+o)/p,this._z=(r+c)/p}else if(a>u){let p=2*Math.sqrt(1+a-n-u);this._w=(r-c)/p,this._x=(s+o)/p,this._y=.25*p,this._z=(l+h)/p}else{let p=2*Math.sqrt(1+u-n-a);this._w=(o-s)/p,this._x=(r+c)/p,this._y=(l+h)/p,this._z=.25*p}return this._onChangeCallback(),this}setFromUnitVectors(t,e){let n=t.dot(e)+1;return n<Number.EPSILON?(n=0,Math.abs(t.x)>Math.abs(t.z)?(this._x=-t.y,this._y=t.x,this._z=0,this._w=n):(this._x=0,this._y=-t.z,this._z=t.y,this._w=n)):(this._x=t.y*e.z-t.z*e.y,this._y=t.z*e.x-t.x*e.z,this._z=t.x*e.y-t.y*e.x,this._w=n),this.normalize()}angleTo(t){return 2*Math.acos(Math.abs(xe(this.dot(t),-1,1)))}rotateTowards(t,e){let n=this.angleTo(t);if(n===0)return this;let s=Math.min(1,e/n);return this.slerp(t,s),this}identity(){return this.set(0,0,0,1)}invert(){return this.conjugate()}conjugate(){return this._x*=-1,this._y*=-1,this._z*=-1,this._onChangeCallback(),this}dot(t){return this._x*t._x+this._y*t._y+this._z*t._z+this._w*t._w}lengthSq(){return this._x*this._x+this._y*this._y+this._z*this._z+this._w*this._w}length(){return Math.sqrt(this._x*this._x+this._y*this._y+this._z*this._z+this._w*this._w)}normalize(){let t=this.length();return t===0?(this._x=0,this._y=0,this._z=0,this._w=1):(t=1/t,this._x=this._x*t,this._y=this._y*t,this._z=this._z*t,this._w=this._w*t),this._onChangeCallback(),this}multiply(t){return this.multiplyQuaternions(this,t)}premultiply(t){return this.multiplyQuaternions(t,this)}multiplyQuaternions(t,e){let n=t._x,s=t._y,r=t._z,o=t._w,a=e._x,l=e._y,c=e._z,h=e._w;return this._x=n*h+o*a+s*c-r*l,this._y=s*h+o*l+r*a-n*c,this._z=r*h+o*c+n*l-s*a,this._w=o*h-n*a-s*l-r*c,this._onChangeCallback(),this}slerp(t,e){if(e===0)return this;if(e===1)return this.copy(t);let n=this._x,s=this._y,r=this._z,o=this._w,a=o*t._w+n*t._x+s*t._y+r*t._z;if(a<0?(this._w=-t._w,this._x=-t._x,this._y=-t._y,this._z=-t._z,a=-a):this.copy(t),a>=1)return this._w=o,this._x=n,this._y=s,this._z=r,this;let l=1-a*a;if(l<=Number.EPSILON){let p=1-e;return this._w=p*o+e*this._w,this._x=p*n+e*this._x,this._y=p*s+e*this._y,this._z=p*r+e*this._z,this.normalize(),this}let c=Math.sqrt(l),h=Math.atan2(c,a),u=Math.sin((1-e)*h)/c,f=Math.sin(e*h)/c;return this._w=o*u+this._w*f,this._x=n*u+this._x*f,this._y=s*u+this._y*f,this._z=r*u+this._z*f,this._onChangeCallback(),this}slerpQuaternions(t,e,n){return this.copy(t).slerp(e,n)}random(){let t=2*Math.PI*Math.random(),e=2*Math.PI*Math.random(),n=Math.random(),s=Math.sqrt(1-n),r=Math.sqrt(n);return this.set(s*Math.sin(t),s*Math.cos(t),r*Math.sin(e),r*Math.cos(e))}equals(t){return t._x===this._x&&t._y===this._y&&t._z===this._z&&t._w===this._w}fromArray(t,e=0){return this._x=t[e],this._y=t[e+1],this._z=t[e+2],this._w=t[e+3],this._onChangeCallback(),this}toArray(t=[],e=0){return t[e]=this._x,t[e+1]=this._y,t[e+2]=this._z,t[e+3]=this._w,t}fromBufferAttribute(t,e){return this._x=t.getX(e),this._y=t.getY(e),this._z=t.getZ(e),this._w=t.getW(e),this._onChangeCallback(),this}toJSON(){return this.toArray()}_onChange(t){return this._onChangeCallback=t,this}_onChangeCallback(){}*[Symbol.iterator](){yield this._x,yield this._y,yield this._z,yield this._w}},Q=class i{constructor(t=0,e=0,n=0){i.prototype.isVector3=!0,this.x=t,this.y=e,this.z=n}set(t,e,n){return n===void 0&&(n=this.z),this.x=t,this.y=e,this.z=n,this}setScalar(t){return this.x=t,this.y=t,this.z=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setZ(t){return this.z=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;case 2:this.z=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;case 2:return this.z;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y,this.z)}copy(t){return this.x=t.x,this.y=t.y,this.z=t.z,this}add(t){return this.x+=t.x,this.y+=t.y,this.z+=t.z,this}addScalar(t){return this.x+=t,this.y+=t,this.z+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this.z=t.z+e.z,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this.z+=t.z*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this.z-=t.z,this}subScalar(t){return this.x-=t,this.y-=t,this.z-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this.z=t.z-e.z,this}multiply(t){return this.x*=t.x,this.y*=t.y,this.z*=t.z,this}multiplyScalar(t){return this.x*=t,this.y*=t,this.z*=t,this}multiplyVectors(t,e){return this.x=t.x*e.x,this.y=t.y*e.y,this.z=t.z*e.z,this}applyEuler(t){return this.applyQuaternion(Bf.setFromEuler(t))}applyAxisAngle(t,e){return this.applyQuaternion(Bf.setFromAxisAngle(t,e))}applyMatrix3(t){let e=this.x,n=this.y,s=this.z,r=t.elements;return this.x=r[0]*e+r[3]*n+r[6]*s,this.y=r[1]*e+r[4]*n+r[7]*s,this.z=r[2]*e+r[5]*n+r[8]*s,this}applyNormalMatrix(t){return this.applyMatrix3(t).normalize()}applyMatrix4(t){let e=this.x,n=this.y,s=this.z,r=t.elements,o=1/(r[3]*e+r[7]*n+r[11]*s+r[15]);return this.x=(r[0]*e+r[4]*n+r[8]*s+r[12])*o,this.y=(r[1]*e+r[5]*n+r[9]*s+r[13])*o,this.z=(r[2]*e+r[6]*n+r[10]*s+r[14])*o,this}applyQuaternion(t){let e=this.x,n=this.y,s=this.z,r=t.x,o=t.y,a=t.z,l=t.w,c=2*(o*s-a*n),h=2*(a*e-r*s),u=2*(r*n-o*e);return this.x=e+l*c+o*u-a*h,this.y=n+l*h+a*c-r*u,this.z=s+l*u+r*h-o*c,this}project(t){return this.applyMatrix4(t.matrixWorldInverse).applyMatrix4(t.projectionMatrix)}unproject(t){return this.applyMatrix4(t.projectionMatrixInverse).applyMatrix4(t.matrixWorld)}transformDirection(t){let e=this.x,n=this.y,s=this.z,r=t.elements;return this.x=r[0]*e+r[4]*n+r[8]*s,this.y=r[1]*e+r[5]*n+r[9]*s,this.z=r[2]*e+r[6]*n+r[10]*s,this.normalize()}divide(t){return this.x/=t.x,this.y/=t.y,this.z/=t.z,this}divideScalar(t){return this.multiplyScalar(1/t)}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this.z=Math.min(this.z,t.z),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this.z=Math.max(this.z,t.z),this}clamp(t,e){return this.x=xe(this.x,t.x,e.x),this.y=xe(this.y,t.y,e.y),this.z=xe(this.z,t.z,e.z),this}clampScalar(t,e){return this.x=xe(this.x,t,e),this.y=xe(this.y,t,e),this.z=xe(this.z,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(xe(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this.z=Math.floor(this.z),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this.z=Math.ceil(this.z),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this.z=Math.round(this.z),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this.z=Math.trunc(this.z),this}negate(){return this.x=-this.x,this.y=-this.y,this.z=-this.z,this}dot(t){return this.x*t.x+this.y*t.y+this.z*t.z}lengthSq(){return this.x*this.x+this.y*this.y+this.z*this.z}length(){return Math.sqrt(this.x*this.x+this.y*this.y+this.z*this.z)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)+Math.abs(this.z)}normalize(){return this.divideScalar(this.length()||1)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this.z+=(t.z-this.z)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this.z=t.z+(e.z-t.z)*n,this}cross(t){return this.crossVectors(this,t)}crossVectors(t,e){let n=t.x,s=t.y,r=t.z,o=e.x,a=e.y,l=e.z;return this.x=s*l-r*a,this.y=r*o-n*l,this.z=n*a-s*o,this}projectOnVector(t){let e=t.lengthSq();if(e===0)return this.set(0,0,0);let n=t.dot(this)/e;return this.copy(t).multiplyScalar(n)}projectOnPlane(t){return bh.copy(this).projectOnVector(t),this.sub(bh)}reflect(t){return this.sub(bh.copy(t).multiplyScalar(2*this.dot(t)))}angleTo(t){let e=Math.sqrt(this.lengthSq()*t.lengthSq());if(e===0)return Math.PI/2;let n=this.dot(t)/e;return Math.acos(xe(n,-1,1))}distanceTo(t){return Math.sqrt(this.distanceToSquared(t))}distanceToSquared(t){let e=this.x-t.x,n=this.y-t.y,s=this.z-t.z;return e*e+n*n+s*s}manhattanDistanceTo(t){return Math.abs(this.x-t.x)+Math.abs(this.y-t.y)+Math.abs(this.z-t.z)}setFromSpherical(t){return this.setFromSphericalCoords(t.radius,t.phi,t.theta)}setFromSphericalCoords(t,e,n){let s=Math.sin(e)*t;return this.x=s*Math.sin(n),this.y=Math.cos(e)*t,this.z=s*Math.cos(n),this}setFromCylindrical(t){return this.setFromCylindricalCoords(t.radius,t.theta,t.y)}setFromCylindricalCoords(t,e,n){return this.x=t*Math.sin(e),this.y=n,this.z=t*Math.cos(e),this}setFromMatrixPosition(t){let e=t.elements;return this.x=e[12],this.y=e[13],this.z=e[14],this}setFromMatrixScale(t){let e=this.setFromMatrixColumn(t,0).length(),n=this.setFromMatrixColumn(t,1).length(),s=this.setFromMatrixColumn(t,2).length();return this.x=e,this.y=n,this.z=s,this}setFromMatrixColumn(t,e){return this.fromArray(t.elements,e*4)}setFromMatrix3Column(t,e){return this.fromArray(t.elements,e*3)}setFromEuler(t){return this.x=t._x,this.y=t._y,this.z=t._z,this}setFromColor(t){return this.x=t.r,this.y=t.g,this.z=t.b,this}equals(t){return t.x===this.x&&t.y===this.y&&t.z===this.z}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this.z=t[e+2],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t[e+2]=this.z,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this.z=t.getZ(e),this}random(){return this.x=Math.random(),this.y=Math.random(),this.z=Math.random(),this}randomDirection(){let t=Math.random()*Math.PI*2,e=Math.random()*2-1,n=Math.sqrt(1-e*e);return this.x=n*Math.cos(t),this.y=e,this.z=n*Math.sin(t),this}*[Symbol.iterator](){yield this.x,yield this.y,yield this.z}},bh=new Q,Bf=new ri,is=class{constructor(t=new Q(1/0,1/0,1/0),e=new Q(-1/0,-1/0,-1/0)){this.isBox3=!0,this.min=t,this.max=e}set(t,e){return this.min.copy(t),this.max.copy(e),this}setFromArray(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e+=3)this.expandByPoint(Bi.fromArray(t,e));return this}setFromBufferAttribute(t){this.makeEmpty();for(let e=0,n=t.count;e<n;e++)this.expandByPoint(Bi.fromBufferAttribute(t,e));return this}setFromPoints(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e++)this.expandByPoint(t[e]);return this}setFromCenterAndSize(t,e){let n=Bi.copy(e).multiplyScalar(.5);return this.min.copy(t).sub(n),this.max.copy(t).add(n),this}setFromObject(t,e=!1){return this.makeEmpty(),this.expandByObject(t,e)}clone(){return new this.constructor().copy(this)}copy(t){return this.min.copy(t.min),this.max.copy(t.max),this}makeEmpty(){return this.min.x=this.min.y=this.min.z=1/0,this.max.x=this.max.y=this.max.z=-1/0,this}isEmpty(){return this.max.x<this.min.x||this.max.y<this.min.y||this.max.z<this.min.z}getCenter(t){return this.isEmpty()?t.set(0,0,0):t.addVectors(this.min,this.max).multiplyScalar(.5)}getSize(t){return this.isEmpty()?t.set(0,0,0):t.subVectors(this.max,this.min)}expandByPoint(t){return this.min.min(t),this.max.max(t),this}expandByVector(t){return this.min.sub(t),this.max.add(t),this}expandByScalar(t){return this.min.addScalar(-t),this.max.addScalar(t),this}expandByObject(t,e=!1){t.updateWorldMatrix(!1,!1);let n=t.geometry;if(n!==void 0){let r=n.getAttribute("position");if(e===!0&&r!==void 0&&t.isInstancedMesh!==!0)for(let o=0,a=r.count;o<a;o++)t.isMesh===!0?t.getVertexPosition(o,Bi):Bi.fromBufferAttribute(r,o),Bi.applyMatrix4(t.matrixWorld),this.expandByPoint(Bi);else t.boundingBox!==void 0?(t.boundingBox===null&&t.computeBoundingBox(),Hl.copy(t.boundingBox)):(n.boundingBox===null&&n.computeBoundingBox(),Hl.copy(n.boundingBox)),Hl.applyMatrix4(t.matrixWorld),this.union(Hl)}let s=t.children;for(let r=0,o=s.length;r<o;r++)this.expandByObject(s[r],e);return this}containsPoint(t){return t.x>=this.min.x&&t.x<=this.max.x&&t.y>=this.min.y&&t.y<=this.max.y&&t.z>=this.min.z&&t.z<=this.max.z}containsBox(t){return this.min.x<=t.min.x&&t.max.x<=this.max.x&&this.min.y<=t.min.y&&t.max.y<=this.max.y&&this.min.z<=t.min.z&&t.max.z<=this.max.z}getParameter(t,e){return e.set((t.x-this.min.x)/(this.max.x-this.min.x),(t.y-this.min.y)/(this.max.y-this.min.y),(t.z-this.min.z)/(this.max.z-this.min.z))}intersectsBox(t){return t.max.x>=this.min.x&&t.min.x<=this.max.x&&t.max.y>=this.min.y&&t.min.y<=this.max.y&&t.max.z>=this.min.z&&t.min.z<=this.max.z}intersectsSphere(t){return this.clampPoint(t.center,Bi),Bi.distanceToSquared(t.center)<=t.radius*t.radius}intersectsPlane(t){let e,n;return t.normal.x>0?(e=t.normal.x*this.min.x,n=t.normal.x*this.max.x):(e=t.normal.x*this.max.x,n=t.normal.x*this.min.x),t.normal.y>0?(e+=t.normal.y*this.min.y,n+=t.normal.y*this.max.y):(e+=t.normal.y*this.max.y,n+=t.normal.y*this.min.y),t.normal.z>0?(e+=t.normal.z*this.min.z,n+=t.normal.z*this.max.z):(e+=t.normal.z*this.max.z,n+=t.normal.z*this.min.z),e<=-t.constant&&n>=-t.constant}intersectsTriangle(t){if(this.isEmpty())return!1;this.getCenter(ya),zl.subVectors(this.max,ya),vo.subVectors(t.a,ya),_o.subVectors(t.b,ya),xo.subVectors(t.c,ya),qs.subVectors(_o,vo),Ys.subVectors(xo,_o),Rr.subVectors(vo,xo);let e=[0,-qs.z,qs.y,0,-Ys.z,Ys.y,0,-Rr.z,Rr.y,qs.z,0,-qs.x,Ys.z,0,-Ys.x,Rr.z,0,-Rr.x,-qs.y,qs.x,0,-Ys.y,Ys.x,0,-Rr.y,Rr.x,0];return!Sh(e,vo,_o,xo,zl)||(e=[1,0,0,0,1,0,0,0,1],!Sh(e,vo,_o,xo,zl))?!1:(Vl.crossVectors(qs,Ys),e=[Vl.x,Vl.y,Vl.z],Sh(e,vo,_o,xo,zl))}clampPoint(t,e){return e.copy(t).clamp(this.min,this.max)}distanceToPoint(t){return this.clampPoint(t,Bi).distanceTo(t)}getBoundingSphere(t){return this.isEmpty()?t.makeEmpty():(this.getCenter(t.center),t.radius=this.getSize(Bi).length()*.5),t}intersect(t){return this.min.max(t.min),this.max.min(t.max),this.isEmpty()&&this.makeEmpty(),this}union(t){return this.min.min(t.min),this.max.max(t.max),this}applyMatrix4(t){return this.isEmpty()?this:(xs[0].set(this.min.x,this.min.y,this.min.z).applyMatrix4(t),xs[1].set(this.min.x,this.min.y,this.max.z).applyMatrix4(t),xs[2].set(this.min.x,this.max.y,this.min.z).applyMatrix4(t),xs[3].set(this.min.x,this.max.y,this.max.z).applyMatrix4(t),xs[4].set(this.max.x,this.min.y,this.min.z).applyMatrix4(t),xs[5].set(this.max.x,this.min.y,this.max.z).applyMatrix4(t),xs[6].set(this.max.x,this.max.y,this.min.z).applyMatrix4(t),xs[7].set(this.max.x,this.max.y,this.max.z).applyMatrix4(t),this.setFromPoints(xs),this)}translate(t){return this.min.add(t),this.max.add(t),this}equals(t){return t.min.equals(this.min)&&t.max.equals(this.max)}},xs=[new Q,new Q,new Q,new Q,new Q,new Q,new Q,new Q],Bi=new Q,Hl=new is,vo=new Q,_o=new Q,xo=new Q,qs=new Q,Ys=new Q,Rr=new Q,ya=new Q,zl=new Q,Vl=new Q,Cr=new Q;function Sh(i,t,e,n,s){for(let r=0,o=i.length-3;r<=o;r+=3){Cr.fromArray(i,r);let a=s.x*Math.abs(Cr.x)+s.y*Math.abs(Cr.y)+s.z*Math.abs(Cr.z),l=t.dot(Cr),c=e.dot(Cr),h=n.dot(Cr);if(Math.max(-Math.max(l,c,h),Math.min(l,c,h))>a)return!1}return!0}var s1=new is,va=new Q,Eh=new Q,nr=class{constructor(t=new Q,e=-1){this.isSphere=!0,this.center=t,this.radius=e}set(t,e){return this.center.copy(t),this.radius=e,this}setFromPoints(t,e){let n=this.center;e!==void 0?n.copy(e):s1.setFromPoints(t).getCenter(n);let s=0;for(let r=0,o=t.length;r<o;r++)s=Math.max(s,n.distanceToSquared(t[r]));return this.radius=Math.sqrt(s),this}copy(t){return this.center.copy(t.center),this.radius=t.radius,this}isEmpty(){return this.radius<0}makeEmpty(){return this.center.set(0,0,0),this.radius=-1,this}containsPoint(t){return t.distanceToSquared(this.center)<=this.radius*this.radius}distanceToPoint(t){return t.distanceTo(this.center)-this.radius}intersectsSphere(t){let e=this.radius+t.radius;return t.center.distanceToSquared(this.center)<=e*e}intersectsBox(t){return t.intersectsSphere(this)}intersectsPlane(t){return Math.abs(t.distanceToPoint(this.center))<=this.radius}clampPoint(t,e){let n=this.center.distanceToSquared(t);return e.copy(t),n>this.radius*this.radius&&(e.sub(this.center).normalize(),e.multiplyScalar(this.radius).add(this.center)),e}getBoundingBox(t){return this.isEmpty()?(t.makeEmpty(),t):(t.set(this.center,this.center),t.expandByScalar(this.radius),t)}applyMatrix4(t){return this.center.applyMatrix4(t),this.radius=this.radius*t.getMaxScaleOnAxis(),this}translate(t){return this.center.add(t),this}expandByPoint(t){if(this.isEmpty())return this.center.copy(t),this.radius=0,this;va.subVectors(t,this.center);let e=va.lengthSq();if(e>this.radius*this.radius){let n=Math.sqrt(e),s=(n-this.radius)*.5;this.center.addScaledVector(va,s/n),this.radius+=s}return this}union(t){return t.isEmpty()?this:this.isEmpty()?(this.copy(t),this):(this.center.equals(t.center)===!0?this.radius=Math.max(this.radius,t.radius):(Eh.subVectors(t.center,this.center).setLength(t.radius),this.expandByPoint(va.copy(t.center).add(Eh)),this.expandByPoint(va.copy(t.center).sub(Eh))),this)}equals(t){return t.center.equals(this.center)&&t.radius===this.radius}clone(){return new this.constructor().copy(this)}},Ms=new Q,wh=new Q,Ql=new Q,Zs=new Q,Th=new Q,Gl=new Q,Ah=new Q,Da=class{constructor(t=new Q,e=new Q(0,0,-1)){this.origin=t,this.direction=e}set(t,e){return this.origin.copy(t),this.direction.copy(e),this}copy(t){return this.origin.copy(t.origin),this.direction.copy(t.direction),this}at(t,e){return e.copy(this.origin).addScaledVector(this.direction,t)}lookAt(t){return this.direction.copy(t).sub(this.origin).normalize(),this}recast(t){return this.origin.copy(this.at(t,Ms)),this}closestPointToPoint(t,e){e.subVectors(t,this.origin);let n=e.dot(this.direction);return n<0?e.copy(this.origin):e.copy(this.origin).addScaledVector(this.direction,n)}distanceToPoint(t){return Math.sqrt(this.distanceSqToPoint(t))}distanceSqToPoint(t){let e=Ms.subVectors(t,this.origin).dot(this.direction);return e<0?this.origin.distanceToSquared(t):(Ms.copy(this.origin).addScaledVector(this.direction,e),Ms.distanceToSquared(t))}distanceSqToSegment(t,e,n,s){wh.copy(t).add(e).multiplyScalar(.5),Ql.copy(e).sub(t).normalize(),Zs.copy(this.origin).sub(wh);let r=t.distanceTo(e)*.5,o=-this.direction.dot(Ql),a=Zs.dot(this.direction),l=-Zs.dot(Ql),c=Zs.lengthSq(),h=Math.abs(1-o*o),u,f,p,g;if(h>0)if(u=o*l-a,f=o*a-l,g=r*h,u>=0)if(f>=-g)if(f<=g){let y=1/h;u*=y,f*=y,p=u*(u+o*f+2*a)+f*(o*u+f+2*l)+c}else f=r,u=Math.max(0,-(o*f+a)),p=-u*u+f*(f+2*l)+c;else f=-r,u=Math.max(0,-(o*f+a)),p=-u*u+f*(f+2*l)+c;else f<=-g?(u=Math.max(0,-(-o*r+a)),f=u>0?-r:Math.min(Math.max(-r,-l),r),p=-u*u+f*(f+2*l)+c):f<=g?(u=0,f=Math.min(Math.max(-r,-l),r),p=f*(f+2*l)+c):(u=Math.max(0,-(o*r+a)),f=u>0?r:Math.min(Math.max(-r,-l),r),p=-u*u+f*(f+2*l)+c);else f=o>0?-r:r,u=Math.max(0,-(o*f+a)),p=-u*u+f*(f+2*l)+c;return n&&n.copy(this.origin).addScaledVector(this.direction,u),s&&s.copy(wh).addScaledVector(Ql,f),p}intersectSphere(t,e){Ms.subVectors(t.center,this.origin);let n=Ms.dot(this.direction),s=Ms.dot(Ms)-n*n,r=t.radius*t.radius;if(s>r)return null;let o=Math.sqrt(r-s),a=n-o,l=n+o;return l<0?null:a<0?this.at(l,e):this.at(a,e)}intersectsSphere(t){return this.distanceSqToPoint(t.center)<=t.radius*t.radius}distanceToPlane(t){let e=t.normal.dot(this.direction);if(e===0)return t.distanceToPoint(this.origin)===0?0:null;let n=-(this.origin.dot(t.normal)+t.constant)/e;return n>=0?n:null}intersectPlane(t,e){let n=this.distanceToPlane(t);return n===null?null:this.at(n,e)}intersectsPlane(t){let e=t.distanceToPoint(this.origin);return e===0||t.normal.dot(this.direction)*e<0}intersectBox(t,e){let n,s,r,o,a,l,c=1/this.direction.x,h=1/this.direction.y,u=1/this.direction.z,f=this.origin;return c>=0?(n=(t.min.x-f.x)*c,s=(t.max.x-f.x)*c):(n=(t.max.x-f.x)*c,s=(t.min.x-f.x)*c),h>=0?(r=(t.min.y-f.y)*h,o=(t.max.y-f.y)*h):(r=(t.max.y-f.y)*h,o=(t.min.y-f.y)*h),n>o||r>s||((r>n||isNaN(n))&&(n=r),(o<s||isNaN(s))&&(s=o),u>=0?(a=(t.min.z-f.z)*u,l=(t.max.z-f.z)*u):(a=(t.max.z-f.z)*u,l=(t.min.z-f.z)*u),n>l||a>s)||((a>n||n!==n)&&(n=a),(l<s||s!==s)&&(s=l),s<0)?null:this.at(n>=0?n:s,e)}intersectsBox(t){return this.intersectBox(t,Ms)!==null}intersectTriangle(t,e,n,s,r){Th.subVectors(e,t),Gl.subVectors(n,t),Ah.crossVectors(Th,Gl);let o=this.direction.dot(Ah),a;if(o>0){if(s)return null;a=1}else if(o<0)a=-1,o=-o;else return null;Zs.subVectors(this.origin,t);let l=a*this.direction.dot(Gl.crossVectors(Zs,Gl));if(l<0)return null;let c=a*this.direction.dot(Th.cross(Zs));if(c<0||l+c>o)return null;let h=-a*Zs.dot(Ah);return h<0?null:this.at(h/o,r)}applyMatrix4(t){return this.origin.applyMatrix4(t),this.direction.transformDirection(t),this}equals(t){return t.origin.equals(this.origin)&&t.direction.equals(this.direction)}clone(){return new this.constructor().copy(this)}},Ge=class i{constructor(t,e,n,s,r,o,a,l,c,h,u,f,p,g,y,m){i.prototype.isMatrix4=!0,this.elements=[1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1],t!==void 0&&this.set(t,e,n,s,r,o,a,l,c,h,u,f,p,g,y,m)}set(t,e,n,s,r,o,a,l,c,h,u,f,p,g,y,m){let d=this.elements;return d[0]=t,d[4]=e,d[8]=n,d[12]=s,d[1]=r,d[5]=o,d[9]=a,d[13]=l,d[2]=c,d[6]=h,d[10]=u,d[14]=f,d[3]=p,d[7]=g,d[11]=y,d[15]=m,this}identity(){return this.set(1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1),this}clone(){return new i().fromArray(this.elements)}copy(t){let e=this.elements,n=t.elements;return e[0]=n[0],e[1]=n[1],e[2]=n[2],e[3]=n[3],e[4]=n[4],e[5]=n[5],e[6]=n[6],e[7]=n[7],e[8]=n[8],e[9]=n[9],e[10]=n[10],e[11]=n[11],e[12]=n[12],e[13]=n[13],e[14]=n[14],e[15]=n[15],this}copyPosition(t){let e=this.elements,n=t.elements;return e[12]=n[12],e[13]=n[13],e[14]=n[14],this}setFromMatrix3(t){let e=t.elements;return this.set(e[0],e[3],e[6],0,e[1],e[4],e[7],0,e[2],e[5],e[8],0,0,0,0,1),this}extractBasis(t,e,n){return t.setFromMatrixColumn(this,0),e.setFromMatrixColumn(this,1),n.setFromMatrixColumn(this,2),this}makeBasis(t,e,n){return this.set(t.x,e.x,n.x,0,t.y,e.y,n.y,0,t.z,e.z,n.z,0,0,0,0,1),this}extractRotation(t){let e=this.elements,n=t.elements,s=1/Mo.setFromMatrixColumn(t,0).length(),r=1/Mo.setFromMatrixColumn(t,1).length(),o=1/Mo.setFromMatrixColumn(t,2).length();return e[0]=n[0]*s,e[1]=n[1]*s,e[2]=n[2]*s,e[3]=0,e[4]=n[4]*r,e[5]=n[5]*r,e[6]=n[6]*r,e[7]=0,e[8]=n[8]*o,e[9]=n[9]*o,e[10]=n[10]*o,e[11]=0,e[12]=0,e[13]=0,e[14]=0,e[15]=1,this}makeRotationFromEuler(t){let e=this.elements,n=t.x,s=t.y,r=t.z,o=Math.cos(n),a=Math.sin(n),l=Math.cos(s),c=Math.sin(s),h=Math.cos(r),u=Math.sin(r);if(t.order==="XYZ"){let f=o*h,p=o*u,g=a*h,y=a*u;e[0]=l*h,e[4]=-l*u,e[8]=c,e[1]=p+g*c,e[5]=f-y*c,e[9]=-a*l,e[2]=y-f*c,e[6]=g+p*c,e[10]=o*l}else if(t.order==="YXZ"){let f=l*h,p=l*u,g=c*h,y=c*u;e[0]=f+y*a,e[4]=g*a-p,e[8]=o*c,e[1]=o*u,e[5]=o*h,e[9]=-a,e[2]=p*a-g,e[6]=y+f*a,e[10]=o*l}else if(t.order==="ZXY"){let f=l*h,p=l*u,g=c*h,y=c*u;e[0]=f-y*a,e[4]=-o*u,e[8]=g+p*a,e[1]=p+g*a,e[5]=o*h,e[9]=y-f*a,e[2]=-o*c,e[6]=a,e[10]=o*l}else if(t.order==="ZYX"){let f=o*h,p=o*u,g=a*h,y=a*u;e[0]=l*h,e[4]=g*c-p,e[8]=f*c+y,e[1]=l*u,e[5]=y*c+f,e[9]=p*c-g,e[2]=-c,e[6]=a*l,e[10]=o*l}else if(t.order==="YZX"){let f=o*l,p=o*c,g=a*l,y=a*c;e[0]=l*h,e[4]=y-f*u,e[8]=g*u+p,e[1]=u,e[5]=o*h,e[9]=-a*h,e[2]=-c*h,e[6]=p*u+g,e[10]=f-y*u}else if(t.order==="XZY"){let f=o*l,p=o*c,g=a*l,y=a*c;e[0]=l*h,e[4]=-u,e[8]=c*h,e[1]=f*u+y,e[5]=o*h,e[9]=p*u-g,e[2]=g*u-p,e[6]=a*h,e[10]=y*u+f}return e[3]=0,e[7]=0,e[11]=0,e[12]=0,e[13]=0,e[14]=0,e[15]=1,this}makeRotationFromQuaternion(t){return this.compose(r1,t,o1)}lookAt(t,e,n){let s=this.elements;return pi.subVectors(t,e),pi.lengthSq()===0&&(pi.z=1),pi.normalize(),$s.crossVectors(n,pi),$s.lengthSq()===0&&(Math.abs(n.z)===1?pi.x+=1e-4:pi.z+=1e-4,pi.normalize(),$s.crossVectors(n,pi)),$s.normalize(),Wl.crossVectors(pi,$s),s[0]=$s.x,s[4]=Wl.x,s[8]=pi.x,s[1]=$s.y,s[5]=Wl.y,s[9]=pi.y,s[2]=$s.z,s[6]=Wl.z,s[10]=pi.z,this}multiply(t){return this.multiplyMatrices(this,t)}premultiply(t){return this.multiplyMatrices(t,this)}multiplyMatrices(t,e){let n=t.elements,s=e.elements,r=this.elements,o=n[0],a=n[4],l=n[8],c=n[12],h=n[1],u=n[5],f=n[9],p=n[13],g=n[2],y=n[6],m=n[10],d=n[14],R=n[3],_=n[7],M=n[11],C=n[15],A=s[0],w=s[4],L=s[8],v=s[12],x=s[1],U=s[5],z=s[9],Z=s[13],$=s[2],at=s[6],J=s[10],dt=s[14],G=s[3],_t=s[7],Tt=s[11],Rt=s[15];return r[0]=o*A+a*x+l*$+c*G,r[4]=o*w+a*U+l*at+c*_t,r[8]=o*L+a*z+l*J+c*Tt,r[12]=o*v+a*Z+l*dt+c*Rt,r[1]=h*A+u*x+f*$+p*G,r[5]=h*w+u*U+f*at+p*_t,r[9]=h*L+u*z+f*J+p*Tt,r[13]=h*v+u*Z+f*dt+p*Rt,r[2]=g*A+y*x+m*$+d*G,r[6]=g*w+y*U+m*at+d*_t,r[10]=g*L+y*z+m*J+d*Tt,r[14]=g*v+y*Z+m*dt+d*Rt,r[3]=R*A+_*x+M*$+C*G,r[7]=R*w+_*U+M*at+C*_t,r[11]=R*L+_*z+M*J+C*Tt,r[15]=R*v+_*Z+M*dt+C*Rt,this}multiplyScalar(t){let e=this.elements;return e[0]*=t,e[4]*=t,e[8]*=t,e[12]*=t,e[1]*=t,e[5]*=t,e[9]*=t,e[13]*=t,e[2]*=t,e[6]*=t,e[10]*=t,e[14]*=t,e[3]*=t,e[7]*=t,e[11]*=t,e[15]*=t,this}determinant(){let t=this.elements,e=t[0],n=t[4],s=t[8],r=t[12],o=t[1],a=t[5],l=t[9],c=t[13],h=t[2],u=t[6],f=t[10],p=t[14],g=t[3],y=t[7],m=t[11],d=t[15];return g*(+r*l*u-s*c*u-r*a*f+n*c*f+s*a*p-n*l*p)+y*(+e*l*p-e*c*f+r*o*f-s*o*p+s*c*h-r*l*h)+m*(+e*c*u-e*a*p-r*o*u+n*o*p+r*a*h-n*c*h)+d*(-s*a*h-e*l*u+e*a*f+s*o*u-n*o*f+n*l*h)}transpose(){let t=this.elements,e;return e=t[1],t[1]=t[4],t[4]=e,e=t[2],t[2]=t[8],t[8]=e,e=t[6],t[6]=t[9],t[9]=e,e=t[3],t[3]=t[12],t[12]=e,e=t[7],t[7]=t[13],t[13]=e,e=t[11],t[11]=t[14],t[14]=e,this}setPosition(t,e,n){let s=this.elements;return t.isVector3?(s[12]=t.x,s[13]=t.y,s[14]=t.z):(s[12]=t,s[13]=e,s[14]=n),this}invert(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],o=t[4],a=t[5],l=t[6],c=t[7],h=t[8],u=t[9],f=t[10],p=t[11],g=t[12],y=t[13],m=t[14],d=t[15],R=u*m*c-y*f*c+y*l*p-a*m*p-u*l*d+a*f*d,_=g*f*c-h*m*c-g*l*p+o*m*p+h*l*d-o*f*d,M=h*y*c-g*u*c+g*a*p-o*y*p-h*a*d+o*u*d,C=g*u*l-h*y*l-g*a*f+o*y*f+h*a*m-o*u*m,A=e*R+n*_+s*M+r*C;if(A===0)return this.set(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);let w=1/A;return t[0]=R*w,t[1]=(y*f*r-u*m*r-y*s*p+n*m*p+u*s*d-n*f*d)*w,t[2]=(a*m*r-y*l*r+y*s*c-n*m*c-a*s*d+n*l*d)*w,t[3]=(u*l*r-a*f*r-u*s*c+n*f*c+a*s*p-n*l*p)*w,t[4]=_*w,t[5]=(h*m*r-g*f*r+g*s*p-e*m*p-h*s*d+e*f*d)*w,t[6]=(g*l*r-o*m*r-g*s*c+e*m*c+o*s*d-e*l*d)*w,t[7]=(o*f*r-h*l*r+h*s*c-e*f*c-o*s*p+e*l*p)*w,t[8]=M*w,t[9]=(g*u*r-h*y*r-g*n*p+e*y*p+h*n*d-e*u*d)*w,t[10]=(o*y*r-g*a*r+g*n*c-e*y*c-o*n*d+e*a*d)*w,t[11]=(h*a*r-o*u*r-h*n*c+e*u*c+o*n*p-e*a*p)*w,t[12]=C*w,t[13]=(h*y*s-g*u*s+g*n*f-e*y*f-h*n*m+e*u*m)*w,t[14]=(g*a*s-o*y*s-g*n*l+e*y*l+o*n*m-e*a*m)*w,t[15]=(o*u*s-h*a*s+h*n*l-e*u*l-o*n*f+e*a*f)*w,this}scale(t){let e=this.elements,n=t.x,s=t.y,r=t.z;return e[0]*=n,e[4]*=s,e[8]*=r,e[1]*=n,e[5]*=s,e[9]*=r,e[2]*=n,e[6]*=s,e[10]*=r,e[3]*=n,e[7]*=s,e[11]*=r,this}getMaxScaleOnAxis(){let t=this.elements,e=t[0]*t[0]+t[1]*t[1]+t[2]*t[2],n=t[4]*t[4]+t[5]*t[5]+t[6]*t[6],s=t[8]*t[8]+t[9]*t[9]+t[10]*t[10];return Math.sqrt(Math.max(e,n,s))}makeTranslation(t,e,n){return t.isVector3?this.set(1,0,0,t.x,0,1,0,t.y,0,0,1,t.z,0,0,0,1):this.set(1,0,0,t,0,1,0,e,0,0,1,n,0,0,0,1),this}makeRotationX(t){let e=Math.cos(t),n=Math.sin(t);return this.set(1,0,0,0,0,e,-n,0,0,n,e,0,0,0,0,1),this}makeRotationY(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,0,n,0,0,1,0,0,-n,0,e,0,0,0,0,1),this}makeRotationZ(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,-n,0,0,n,e,0,0,0,0,1,0,0,0,0,1),this}makeRotationAxis(t,e){let n=Math.cos(e),s=Math.sin(e),r=1-n,o=t.x,a=t.y,l=t.z,c=r*o,h=r*a;return this.set(c*o+n,c*a-s*l,c*l+s*a,0,c*a+s*l,h*a+n,h*l-s*o,0,c*l-s*a,h*l+s*o,r*l*l+n,0,0,0,0,1),this}makeScale(t,e,n){return this.set(t,0,0,0,0,e,0,0,0,0,n,0,0,0,0,1),this}makeShear(t,e,n,s,r,o){return this.set(1,n,r,0,t,1,o,0,e,s,1,0,0,0,0,1),this}compose(t,e,n){let s=this.elements,r=e._x,o=e._y,a=e._z,l=e._w,c=r+r,h=o+o,u=a+a,f=r*c,p=r*h,g=r*u,y=o*h,m=o*u,d=a*u,R=l*c,_=l*h,M=l*u,C=n.x,A=n.y,w=n.z;return s[0]=(1-(y+d))*C,s[1]=(p+M)*C,s[2]=(g-_)*C,s[3]=0,s[4]=(p-M)*A,s[5]=(1-(f+d))*A,s[6]=(m+R)*A,s[7]=0,s[8]=(g+_)*w,s[9]=(m-R)*w,s[10]=(1-(f+y))*w,s[11]=0,s[12]=t.x,s[13]=t.y,s[14]=t.z,s[15]=1,this}decompose(t,e,n){let s=this.elements,r=Mo.set(s[0],s[1],s[2]).length(),o=Mo.set(s[4],s[5],s[6]).length(),a=Mo.set(s[8],s[9],s[10]).length();this.determinant()<0&&(r=-r),t.x=s[12],t.y=s[13],t.z=s[14],ki.copy(this);let c=1/r,h=1/o,u=1/a;return ki.elements[0]*=c,ki.elements[1]*=c,ki.elements[2]*=c,ki.elements[4]*=h,ki.elements[5]*=h,ki.elements[6]*=h,ki.elements[8]*=u,ki.elements[9]*=u,ki.elements[10]*=u,e.setFromRotationMatrix(ki),n.x=r,n.y=o,n.z=a,this}makePerspective(t,e,n,s,r,o,a=ns){let l=this.elements,c=2*r/(e-t),h=2*r/(n-s),u=(e+t)/(e-t),f=(n+s)/(n-s),p,g;if(a===ns)p=-(o+r)/(o-r),g=-2*o*r/(o-r);else if(a===Pa)p=-o/(o-r),g=-o*r/(o-r);else throw new Error("THREE.Matrix4.makePerspective(): Invalid coordinate system: "+a);return l[0]=c,l[4]=0,l[8]=u,l[12]=0,l[1]=0,l[5]=h,l[9]=f,l[13]=0,l[2]=0,l[6]=0,l[10]=p,l[14]=g,l[3]=0,l[7]=0,l[11]=-1,l[15]=0,this}makeOrthographic(t,e,n,s,r,o,a=ns){let l=this.elements,c=1/(e-t),h=1/(n-s),u=1/(o-r),f=(e+t)*c,p=(n+s)*h,g,y;if(a===ns)g=(o+r)*u,y=-2*u;else if(a===Pa)g=r*u,y=-1*u;else throw new Error("THREE.Matrix4.makeOrthographic(): Invalid coordinate system: "+a);return l[0]=2*c,l[4]=0,l[8]=0,l[12]=-f,l[1]=0,l[5]=2*h,l[9]=0,l[13]=-p,l[2]=0,l[6]=0,l[10]=y,l[14]=-g,l[3]=0,l[7]=0,l[11]=0,l[15]=1,this}equals(t){let e=this.elements,n=t.elements;for(let s=0;s<16;s++)if(e[s]!==n[s])return!1;return!0}fromArray(t,e=0){for(let n=0;n<16;n++)this.elements[n]=t[n+e];return this}toArray(t=[],e=0){let n=this.elements;return t[e]=n[0],t[e+1]=n[1],t[e+2]=n[2],t[e+3]=n[3],t[e+4]=n[4],t[e+5]=n[5],t[e+6]=n[6],t[e+7]=n[7],t[e+8]=n[8],t[e+9]=n[9],t[e+10]=n[10],t[e+11]=n[11],t[e+12]=n[12],t[e+13]=n[13],t[e+14]=n[14],t[e+15]=n[15],t}},Mo=new Q,ki=new Ge,r1=new Q(0,0,0),o1=new Q(1,1,1),$s=new Q,Wl=new Q,pi=new Q,kf=new Ge,Hf=new ri,oi=class i{constructor(t=0,e=0,n=0,s=i.DEFAULT_ORDER){this.isEuler=!0,this._x=t,this._y=e,this._z=n,this._order=s}get x(){return this._x}set x(t){this._x=t,this._onChangeCallback()}get y(){return this._y}set y(t){this._y=t,this._onChangeCallback()}get z(){return this._z}set z(t){this._z=t,this._onChangeCallback()}get order(){return this._order}set order(t){this._order=t,this._onChangeCallback()}set(t,e,n,s=this._order){return this._x=t,this._y=e,this._z=n,this._order=s,this._onChangeCallback(),this}clone(){return new this.constructor(this._x,this._y,this._z,this._order)}copy(t){return this._x=t._x,this._y=t._y,this._z=t._z,this._order=t._order,this._onChangeCallback(),this}setFromRotationMatrix(t,e=this._order,n=!0){let s=t.elements,r=s[0],o=s[4],a=s[8],l=s[1],c=s[5],h=s[9],u=s[2],f=s[6],p=s[10];switch(e){case"XYZ":this._y=Math.asin(xe(a,-1,1)),Math.abs(a)<.9999999?(this._x=Math.atan2(-h,p),this._z=Math.atan2(-o,r)):(this._x=Math.atan2(f,c),this._z=0);break;case"YXZ":this._x=Math.asin(-xe(h,-1,1)),Math.abs(h)<.9999999?(this._y=Math.atan2(a,p),this._z=Math.atan2(l,c)):(this._y=Math.atan2(-u,r),this._z=0);break;case"ZXY":this._x=Math.asin(xe(f,-1,1)),Math.abs(f)<.9999999?(this._y=Math.atan2(-u,p),this._z=Math.atan2(-o,c)):(this._y=0,this._z=Math.atan2(l,r));break;case"ZYX":this._y=Math.asin(-xe(u,-1,1)),Math.abs(u)<.9999999?(this._x=Math.atan2(f,p),this._z=Math.atan2(l,r)):(this._x=0,this._z=Math.atan2(-o,c));break;case"YZX":this._z=Math.asin(xe(l,-1,1)),Math.abs(l)<.9999999?(this._x=Math.atan2(-h,c),this._y=Math.atan2(-u,r)):(this._x=0,this._y=Math.atan2(a,p));break;case"XZY":this._z=Math.asin(-xe(o,-1,1)),Math.abs(o)<.9999999?(this._x=Math.atan2(f,c),this._y=Math.atan2(a,r)):(this._x=Math.atan2(-h,p),this._y=0);break;default:console.warn("THREE.Euler: .setFromRotationMatrix() encountered an unknown order: "+e)}return this._order=e,n===!0&&this._onChangeCallback(),this}setFromQuaternion(t,e,n){return kf.makeRotationFromQuaternion(t),this.setFromRotationMatrix(kf,e,n)}setFromVector3(t,e=this._order){return this.set(t.x,t.y,t.z,e)}reorder(t){return Hf.setFromEuler(this),this.setFromQuaternion(Hf,t)}equals(t){return t._x===this._x&&t._y===this._y&&t._z===this._z&&t._order===this._order}fromArray(t){return this._x=t[0],this._y=t[1],this._z=t[2],t[3]!==void 0&&(this._order=t[3]),this._onChangeCallback(),this}toArray(t=[],e=0){return t[e]=this._x,t[e+1]=this._y,t[e+2]=this._z,t[e+3]=this._order,t}_onChange(t){return this._onChangeCallback=t,this}_onChangeCallback(){}*[Symbol.iterator](){yield this._x,yield this._y,yield this._z,yield this._order}};oi.DEFAULT_ORDER="XYZ";var Fo=class{constructor(){this.mask=1}set(t){this.mask=(1<<t|0)>>>0}enable(t){this.mask|=1<<t|0}enableAll(){this.mask=-1}toggle(t){this.mask^=1<<t|0}disable(t){this.mask&=~(1<<t|0)}disableAll(){this.mask=0}test(t){return(this.mask&t.mask)!==0}isEnabled(t){return(this.mask&(1<<t|0))!==0}},a1=0,zf=new Q,bo=new ri,bs=new Ge,Xl=new Q,_a=new Q,l1=new Q,c1=new ri,Vf=new Q(1,0,0),Qf=new Q(0,1,0),Gf=new Q(0,0,1),Wf={type:"added"},h1={type:"removed"},So={type:"childadded",child:null},Rh={type:"childremoved",child:null},fn=class i extends Cs{constructor(){super(),this.isObject3D=!0,Object.defineProperty(this,"id",{value:a1++}),this.uuid=qr(),this.name="",this.type="Object3D",this.parent=null,this.children=[],this.up=i.DEFAULT_UP.clone();let t=new Q,e=new oi,n=new ri,s=new Q(1,1,1);function r(){n.setFromEuler(e,!1)}function o(){e.setFromQuaternion(n,void 0,!1)}e._onChange(r),n._onChange(o),Object.defineProperties(this,{position:{configurable:!0,enumerable:!0,value:t},rotation:{configurable:!0,enumerable:!0,value:e},quaternion:{configurable:!0,enumerable:!0,value:n},scale:{configurable:!0,enumerable:!0,value:s},modelViewMatrix:{value:new Ge},normalMatrix:{value:new ae}}),this.matrix=new Ge,this.matrixWorld=new Ge,this.matrixAutoUpdate=i.DEFAULT_MATRIX_AUTO_UPDATE,this.matrixWorldAutoUpdate=i.DEFAULT_MATRIX_WORLD_AUTO_UPDATE,this.matrixWorldNeedsUpdate=!1,this.layers=new Fo,this.visible=!0,this.castShadow=!1,this.receiveShadow=!1,this.frustumCulled=!0,this.renderOrder=0,this.animations=[],this.userData={}}onBeforeShadow(){}onAfterShadow(){}onBeforeRender(){}onAfterRender(){}applyMatrix4(t){this.matrixAutoUpdate&&this.updateMatrix(),this.matrix.premultiply(t),this.matrix.decompose(this.position,this.quaternion,this.scale)}applyQuaternion(t){return this.quaternion.premultiply(t),this}setRotationFromAxisAngle(t,e){this.quaternion.setFromAxisAngle(t,e)}setRotationFromEuler(t){this.quaternion.setFromEuler(t,!0)}setRotationFromMatrix(t){this.quaternion.setFromRotationMatrix(t)}setRotationFromQuaternion(t){this.quaternion.copy(t)}rotateOnAxis(t,e){return bo.setFromAxisAngle(t,e),this.quaternion.multiply(bo),this}rotateOnWorldAxis(t,e){return bo.setFromAxisAngle(t,e),this.quaternion.premultiply(bo),this}rotateX(t){return this.rotateOnAxis(Vf,t)}rotateY(t){return this.rotateOnAxis(Qf,t)}rotateZ(t){return this.rotateOnAxis(Gf,t)}translateOnAxis(t,e){return zf.copy(t).applyQuaternion(this.quaternion),this.position.add(zf.multiplyScalar(e)),this}translateX(t){return this.translateOnAxis(Vf,t)}translateY(t){return this.translateOnAxis(Qf,t)}translateZ(t){return this.translateOnAxis(Gf,t)}localToWorld(t){return this.updateWorldMatrix(!0,!1),t.applyMatrix4(this.matrixWorld)}worldToLocal(t){return this.updateWorldMatrix(!0,!1),t.applyMatrix4(bs.copy(this.matrixWorld).invert())}lookAt(t,e,n){t.isVector3?Xl.copy(t):Xl.set(t,e,n);let s=this.parent;this.updateWorldMatrix(!0,!1),_a.setFromMatrixPosition(this.matrixWorld),this.isCamera||this.isLight?bs.lookAt(_a,Xl,this.up):bs.lookAt(Xl,_a,this.up),this.quaternion.setFromRotationMatrix(bs),s&&(bs.extractRotation(s.matrixWorld),bo.setFromRotationMatrix(bs),this.quaternion.premultiply(bo.invert()))}add(t){if(arguments.length>1){for(let e=0;e<arguments.length;e++)this.add(arguments[e]);return this}return t===this?(console.error("THREE.Object3D.add: object can't be added as a child of itself.",t),this):(t&&t.isObject3D?(t.removeFromParent(),t.parent=this,this.children.push(t),t.dispatchEvent(Wf),So.child=t,this.dispatchEvent(So),So.child=null):console.error("THREE.Object3D.add: object not an instance of THREE.Object3D.",t),this)}remove(t){if(arguments.length>1){for(let n=0;n<arguments.length;n++)this.remove(arguments[n]);return this}let e=this.children.indexOf(t);return e!==-1&&(t.parent=null,this.children.splice(e,1),t.dispatchEvent(h1),Rh.child=t,this.dispatchEvent(Rh),Rh.child=null),this}removeFromParent(){let t=this.parent;return t!==null&&t.remove(this),this}clear(){return this.remove(...this.children)}attach(t){return this.updateWorldMatrix(!0,!1),bs.copy(this.matrixWorld).invert(),t.parent!==null&&(t.parent.updateWorldMatrix(!0,!1),bs.multiply(t.parent.matrixWorld)),t.applyMatrix4(bs),t.removeFromParent(),t.parent=this,this.children.push(t),t.updateWorldMatrix(!1,!0),t.dispatchEvent(Wf),So.child=t,this.dispatchEvent(So),So.child=null,this}getObjectById(t){return this.getObjectByProperty("id",t)}getObjectByName(t){return this.getObjectByProperty("name",t)}getObjectByProperty(t,e){if(this[t]===e)return this;for(let n=0,s=this.children.length;n<s;n++){let o=this.children[n].getObjectByProperty(t,e);if(o!==void 0)return o}}getObjectsByProperty(t,e,n=[]){this[t]===e&&n.push(this);let s=this.children;for(let r=0,o=s.length;r<o;r++)s[r].getObjectsByProperty(t,e,n);return n}getWorldPosition(t){return this.updateWorldMatrix(!0,!1),t.setFromMatrixPosition(this.matrixWorld)}getWorldQuaternion(t){return this.updateWorldMatrix(!0,!1),this.matrixWorld.decompose(_a,t,l1),t}getWorldScale(t){return this.updateWorldMatrix(!0,!1),this.matrixWorld.decompose(_a,c1,t),t}getWorldDirection(t){this.updateWorldMatrix(!0,!1);let e=this.matrixWorld.elements;return t.set(e[8],e[9],e[10]).normalize()}raycast(){}traverse(t){t(this);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].traverse(t)}traverseVisible(t){if(this.visible===!1)return;t(this);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].traverseVisible(t)}traverseAncestors(t){let e=this.parent;e!==null&&(t(e),e.traverseAncestors(t))}updateMatrix(){this.matrix.compose(this.position,this.quaternion,this.scale),this.matrixWorldNeedsUpdate=!0}updateMatrixWorld(t){this.matrixAutoUpdate&&this.updateMatrix(),(this.matrixWorldNeedsUpdate||t)&&(this.matrixWorldAutoUpdate===!0&&(this.parent===null?this.matrixWorld.copy(this.matrix):this.matrixWorld.multiplyMatrices(this.parent.matrixWorld,this.matrix)),this.matrixWorldNeedsUpdate=!1,t=!0);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].updateMatrixWorld(t)}updateWorldMatrix(t,e){let n=this.parent;if(t===!0&&n!==null&&n.updateWorldMatrix(!0,!1),this.matrixAutoUpdate&&this.updateMatrix(),this.matrixWorldAutoUpdate===!0&&(this.parent===null?this.matrixWorld.copy(this.matrix):this.matrixWorld.multiplyMatrices(this.parent.matrixWorld,this.matrix)),e===!0){let s=this.children;for(let r=0,o=s.length;r<o;r++)s[r].updateWorldMatrix(!1,!0)}}toJSON(t){let e=t===void 0||typeof t=="string",n={};e&&(t={geometries:{},materials:{},textures:{},images:{},shapes:{},skeletons:{},animations:{},nodes:{}},n.metadata={version:4.6,type:"Object",generator:"Object3D.toJSON"});let s={};s.uuid=this.uuid,s.type=this.type,this.name!==""&&(s.name=this.name),this.castShadow===!0&&(s.castShadow=!0),this.receiveShadow===!0&&(s.receiveShadow=!0),this.visible===!1&&(s.visible=!1),this.frustumCulled===!1&&(s.frustumCulled=!1),this.renderOrder!==0&&(s.renderOrder=this.renderOrder),Object.keys(this.userData).length>0&&(s.userData=this.userData),s.layers=this.layers.mask,s.matrix=this.matrix.toArray(),s.up=this.up.toArray(),this.matrixAutoUpdate===!1&&(s.matrixAutoUpdate=!1),this.isInstancedMesh&&(s.type="InstancedMesh",s.count=this.count,s.instanceMatrix=this.instanceMatrix.toJSON(),this.instanceColor!==null&&(s.instanceColor=this.instanceColor.toJSON())),this.isBatchedMesh&&(s.type="BatchedMesh",s.perObjectFrustumCulled=this.perObjectFrustumCulled,s.sortObjects=this.sortObjects,s.drawRanges=this._drawRanges,s.reservedRanges=this._reservedRanges,s.visibility=this._visibility,s.active=this._active,s.bounds=this._bounds.map(a=>({boxInitialized:a.boxInitialized,boxMin:a.box.min.toArray(),boxMax:a.box.max.toArray(),sphereInitialized:a.sphereInitialized,sphereRadius:a.sphere.radius,sphereCenter:a.sphere.center.toArray()})),s.maxInstanceCount=this._maxInstanceCount,s.maxVertexCount=this._maxVertexCount,s.maxIndexCount=this._maxIndexCount,s.geometryInitialized=this._geometryInitialized,s.geometryCount=this._geometryCount,s.matricesTexture=this._matricesTexture.toJSON(t),this._colorsTexture!==null&&(s.colorsTexture=this._colorsTexture.toJSON(t)),this.boundingSphere!==null&&(s.boundingSphere={center:s.boundingSphere.center.toArray(),radius:s.boundingSphere.radius}),this.boundingBox!==null&&(s.boundingBox={min:s.boundingBox.min.toArray(),max:s.boundingBox.max.toArray()}));function r(a,l){return a[l.uuid]===void 0&&(a[l.uuid]=l.toJSON(t)),l.uuid}if(this.isScene)this.background&&(this.background.isColor?s.background=this.background.toJSON():this.background.isTexture&&(s.background=this.background.toJSON(t).uuid)),this.environment&&this.environment.isTexture&&this.environment.isRenderTargetTexture!==!0&&(s.environment=this.environment.toJSON(t).uuid);else if(this.isMesh||this.isLine||this.isPoints){s.geometry=r(t.geometries,this.geometry);let a=this.geometry.parameters;if(a!==void 0&&a.shapes!==void 0){let l=a.shapes;if(Array.isArray(l))for(let c=0,h=l.length;c<h;c++){let u=l[c];r(t.shapes,u)}else r(t.shapes,l)}}if(this.isSkinnedMesh&&(s.bindMode=this.bindMode,s.bindMatrix=this.bindMatrix.toArray(),this.skeleton!==void 0&&(r(t.skeletons,this.skeleton),s.skeleton=this.skeleton.uuid)),this.material!==void 0)if(Array.isArray(this.material)){let a=[];for(let l=0,c=this.material.length;l<c;l++)a.push(r(t.materials,this.material[l]));s.material=a}else s.material=r(t.materials,this.material);if(this.children.length>0){s.children=[];for(let a=0;a<this.children.length;a++)s.children.push(this.children[a].toJSON(t).object)}if(this.animations.length>0){s.animations=[];for(let a=0;a<this.animations.length;a++){let l=this.animations[a];s.animations.push(r(t.animations,l))}}if(e){let a=o(t.geometries),l=o(t.materials),c=o(t.textures),h=o(t.images),u=o(t.shapes),f=o(t.skeletons),p=o(t.animations),g=o(t.nodes);a.length>0&&(n.geometries=a),l.length>0&&(n.materials=l),c.length>0&&(n.textures=c),h.length>0&&(n.images=h),u.length>0&&(n.shapes=u),f.length>0&&(n.skeletons=f),p.length>0&&(n.animations=p),g.length>0&&(n.nodes=g)}return n.object=s,n;function o(a){let l=[];for(let c in a){let h=a[c];delete h.metadata,l.push(h)}return l}}clone(t){return new this.constructor().copy(this,t)}copy(t,e=!0){if(this.name=t.name,this.up.copy(t.up),this.position.copy(t.position),this.rotation.order=t.rotation.order,this.quaternion.copy(t.quaternion),this.scale.copy(t.scale),this.matrix.copy(t.matrix),this.matrixWorld.copy(t.matrixWorld),this.matrixAutoUpdate=t.matrixAutoUpdate,this.matrixWorldAutoUpdate=t.matrixWorldAutoUpdate,this.matrixWorldNeedsUpdate=t.matrixWorldNeedsUpdate,this.layers.mask=t.layers.mask,this.visible=t.visible,this.castShadow=t.castShadow,this.receiveShadow=t.receiveShadow,this.frustumCulled=t.frustumCulled,this.renderOrder=t.renderOrder,this.animations=t.animations.slice(),this.userData=JSON.parse(JSON.stringify(t.userData)),e===!0)for(let n=0;n<t.children.length;n++){let s=t.children[n];this.add(s.clone())}return this}};fn.DEFAULT_UP=new Q(0,1,0);fn.DEFAULT_MATRIX_AUTO_UPDATE=!0;fn.DEFAULT_MATRIX_WORLD_AUTO_UPDATE=!0;var Hi=new Q,Ss=new Q,Ch=new Q,Es=new Q,Eo=new Q,wo=new Q,Xf=new Q,Ph=new Q,Ih=new Q,Lh=new Q,Dh=new Ne,Nh=new Ne,Uh=new Ne,js=class i{constructor(t=new Q,e=new Q,n=new Q){this.a=t,this.b=e,this.c=n}static getNormal(t,e,n,s){s.subVectors(n,e),Hi.subVectors(t,e),s.cross(Hi);let r=s.lengthSq();return r>0?s.multiplyScalar(1/Math.sqrt(r)):s.set(0,0,0)}static getBarycoord(t,e,n,s,r){Hi.subVectors(s,e),Ss.subVectors(n,e),Ch.subVectors(t,e);let o=Hi.dot(Hi),a=Hi.dot(Ss),l=Hi.dot(Ch),c=Ss.dot(Ss),h=Ss.dot(Ch),u=o*c-a*a;if(u===0)return r.set(0,0,0),null;let f=1/u,p=(c*l-a*h)*f,g=(o*h-a*l)*f;return r.set(1-p-g,g,p)}static containsPoint(t,e,n,s){return this.getBarycoord(t,e,n,s,Es)===null?!1:Es.x>=0&&Es.y>=0&&Es.x+Es.y<=1}static getInterpolation(t,e,n,s,r,o,a,l){return this.getBarycoord(t,e,n,s,Es)===null?(l.x=0,l.y=0,"z"in l&&(l.z=0),"w"in l&&(l.w=0),null):(l.setScalar(0),l.addScaledVector(r,Es.x),l.addScaledVector(o,Es.y),l.addScaledVector(a,Es.z),l)}static getInterpolatedAttribute(t,e,n,s,r,o){return Dh.setScalar(0),Nh.setScalar(0),Uh.setScalar(0),Dh.fromBufferAttribute(t,e),Nh.fromBufferAttribute(t,n),Uh.fromBufferAttribute(t,s),o.setScalar(0),o.addScaledVector(Dh,r.x),o.addScaledVector(Nh,r.y),o.addScaledVector(Uh,r.z),o}static isFrontFacing(t,e,n,s){return Hi.subVectors(n,e),Ss.subVectors(t,e),Hi.cross(Ss).dot(s)<0}set(t,e,n){return this.a.copy(t),this.b.copy(e),this.c.copy(n),this}setFromPointsAndIndices(t,e,n,s){return this.a.copy(t[e]),this.b.copy(t[n]),this.c.copy(t[s]),this}setFromAttributeAndIndices(t,e,n,s){return this.a.fromBufferAttribute(t,e),this.b.fromBufferAttribute(t,n),this.c.fromBufferAttribute(t,s),this}clone(){return new this.constructor().copy(this)}copy(t){return this.a.copy(t.a),this.b.copy(t.b),this.c.copy(t.c),this}getArea(){return Hi.subVectors(this.c,this.b),Ss.subVectors(this.a,this.b),Hi.cross(Ss).length()*.5}getMidpoint(t){return t.addVectors(this.a,this.b).add(this.c).multiplyScalar(1/3)}getNormal(t){return i.getNormal(this.a,this.b,this.c,t)}getPlane(t){return t.setFromCoplanarPoints(this.a,this.b,this.c)}getBarycoord(t,e){return i.getBarycoord(t,this.a,this.b,this.c,e)}getInterpolation(t,e,n,s,r){return i.getInterpolation(t,this.a,this.b,this.c,e,n,s,r)}containsPoint(t){return i.containsPoint(t,this.a,this.b,this.c)}isFrontFacing(t){return i.isFrontFacing(this.a,this.b,this.c,t)}intersectsBox(t){return t.intersectsTriangle(this)}closestPointToPoint(t,e){let n=this.a,s=this.b,r=this.c,o,a;Eo.subVectors(s,n),wo.subVectors(r,n),Ph.subVectors(t,n);let l=Eo.dot(Ph),c=wo.dot(Ph);if(l<=0&&c<=0)return e.copy(n);Ih.subVectors(t,s);let h=Eo.dot(Ih),u=wo.dot(Ih);if(h>=0&&u<=h)return e.copy(s);let f=l*u-h*c;if(f<=0&&l>=0&&h<=0)return o=l/(l-h),e.copy(n).addScaledVector(Eo,o);Lh.subVectors(t,r);let p=Eo.dot(Lh),g=wo.dot(Lh);if(g>=0&&p<=g)return e.copy(r);let y=p*c-l*g;if(y<=0&&c>=0&&g<=0)return a=c/(c-g),e.copy(n).addScaledVector(wo,a);let m=h*g-p*u;if(m<=0&&u-h>=0&&p-g>=0)return Xf.subVectors(r,s),a=(u-h)/(u-h+(p-g)),e.copy(s).addScaledVector(Xf,a);let d=1/(m+y+f);return o=y*d,a=f*d,e.copy(n).addScaledVector(Eo,o).addScaledVector(wo,a)}equals(t){return t.a.equals(this.a)&&t.b.equals(this.b)&&t.c.equals(this.c)}},ep={aliceblue:15792383,antiquewhite:16444375,aqua:65535,aquamarine:8388564,azure:15794175,beige:16119260,bisque:16770244,black:0,blanchedalmond:16772045,blue:255,blueviolet:9055202,brown:10824234,burlywood:14596231,cadetblue:6266528,chartreuse:8388352,chocolate:13789470,coral:16744272,cornflowerblue:6591981,cornsilk:16775388,crimson:14423100,cyan:65535,darkblue:139,darkcyan:35723,darkgoldenrod:12092939,darkgray:11119017,darkgreen:25600,darkgrey:11119017,darkkhaki:12433259,darkmagenta:9109643,darkolivegreen:5597999,darkorange:16747520,darkorchid:10040012,darkred:9109504,darksalmon:15308410,darkseagreen:9419919,darkslateblue:4734347,darkslategray:3100495,darkslategrey:3100495,darkturquoise:52945,darkviolet:9699539,deeppink:16716947,deepskyblue:49151,dimgray:6908265,dimgrey:6908265,dodgerblue:2003199,firebrick:11674146,floralwhite:16775920,forestgreen:2263842,fuchsia:16711935,gainsboro:14474460,ghostwhite:16316671,gold:16766720,goldenrod:14329120,gray:8421504,green:32768,greenyellow:11403055,grey:8421504,honeydew:15794160,hotpink:16738740,indianred:13458524,indigo:4915330,ivory:16777200,khaki:15787660,lavender:15132410,lavenderblush:16773365,lawngreen:8190976,lemonchiffon:16775885,lightblue:11393254,lightcoral:15761536,lightcyan:14745599,lightgoldenrodyellow:16448210,lightgray:13882323,lightgreen:9498256,lightgrey:13882323,lightpink:16758465,lightsalmon:16752762,lightseagreen:2142890,lightskyblue:8900346,lightslategray:7833753,lightslategrey:7833753,lightsteelblue:11584734,lightyellow:16777184,lime:65280,limegreen:3329330,linen:16445670,magenta:16711935,maroon:8388608,mediumaquamarine:6737322,mediumblue:205,mediumorchid:12211667,mediumpurple:9662683,mediumseagreen:3978097,mediumslateblue:8087790,mediumspringgreen:64154,mediumturquoise:4772300,mediumvioletred:13047173,midnightblue:1644912,mintcream:16121850,mistyrose:16770273,moccasin:16770229,navajowhite:16768685,navy:128,oldlace:16643558,olive:8421376,olivedrab:7048739,orange:16753920,orangered:16729344,orchid:14315734,palegoldenrod:15657130,palegreen:10025880,paleturquoise:11529966,palevioletred:14381203,papayawhip:16773077,peachpuff:16767673,peru:13468991,pink:16761035,plum:14524637,powderblue:11591910,purple:8388736,rebeccapurple:6697881,red:16711680,rosybrown:12357519,royalblue:4286945,saddlebrown:9127187,salmon:16416882,sandybrown:16032864,seagreen:3050327,seashell:16774638,sienna:10506797,silver:12632256,skyblue:8900331,slateblue:6970061,slategray:7372944,slategrey:7372944,snow:16775930,springgreen:65407,steelblue:4620980,tan:13808780,teal:32896,thistle:14204888,tomato:16737095,turquoise:4251856,violet:15631086,wheat:16113331,white:16777215,whitesmoke:16119285,yellow:16776960,yellowgreen:10145074},Ks={h:0,s:0,l:0},ql={h:0,s:0,l:0};function Fh(i,t,e){return e<0&&(e+=1),e>1&&(e-=1),e<1/6?i+(t-i)*6*e:e<1/2?t:e<2/3?i+(t-i)*6*(2/3-e):i}var ce=class{constructor(t,e,n){return this.isColor=!0,this.r=1,this.g=1,this.b=1,this.set(t,e,n)}set(t,e,n){if(e===void 0&&n===void 0){let s=t;s&&s.isColor?this.copy(s):typeof s=="number"?this.setHex(s):typeof s=="string"&&this.setStyle(s)}else this.setRGB(t,e,n);return this}setScalar(t){return this.r=t,this.g=t,this.b=t,this}setHex(t,e=rn){return t=Math.floor(t),this.r=(t>>16&255)/255,this.g=(t>>8&255)/255,this.b=(t&255)/255,De.toWorkingColorSpace(this,e),this}setRGB(t,e,n,s=De.workingColorSpace){return this.r=t,this.g=e,this.b=n,De.toWorkingColorSpace(this,s),this}setHSL(t,e,n,s=De.workingColorSpace){if(t=Su(t,1),e=xe(e,0,1),n=xe(n,0,1),e===0)this.r=this.g=this.b=n;else{let r=n<=.5?n*(1+e):n+e-n*e,o=2*n-r;this.r=Fh(o,r,t+1/3),this.g=Fh(o,r,t),this.b=Fh(o,r,t-1/3)}return De.toWorkingColorSpace(this,s),this}setStyle(t,e=rn){function n(r){r!==void 0&&parseFloat(r)<1&&console.warn("THREE.Color: Alpha component of "+t+" will be ignored.")}let s;if(s=/^(\w+)\(([^\)]*)\)/.exec(t)){let r,o=s[1],a=s[2];switch(o){case"rgb":case"rgba":if(r=/^\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(a))return n(r[4]),this.setRGB(Math.min(255,parseInt(r[1],10))/255,Math.min(255,parseInt(r[2],10))/255,Math.min(255,parseInt(r[3],10))/255,e);if(r=/^\s*(\d+)\%\s*,\s*(\d+)\%\s*,\s*(\d+)\%\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(a))return n(r[4]),this.setRGB(Math.min(100,parseInt(r[1],10))/100,Math.min(100,parseInt(r[2],10))/100,Math.min(100,parseInt(r[3],10))/100,e);break;case"hsl":case"hsla":if(r=/^\s*(\d*\.?\d+)\s*,\s*(\d*\.?\d+)\%\s*,\s*(\d*\.?\d+)\%\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(a))return n(r[4]),this.setHSL(parseFloat(r[1])/360,parseFloat(r[2])/100,parseFloat(r[3])/100,e);break;default:console.warn("THREE.Color: Unknown color model "+t)}}else if(s=/^\#([A-Fa-f\d]+)$/.exec(t)){let r=s[1],o=r.length;if(o===3)return this.setRGB(parseInt(r.charAt(0),16)/15,parseInt(r.charAt(1),16)/15,parseInt(r.charAt(2),16)/15,e);if(o===6)return this.setHex(parseInt(r,16),e);console.warn("THREE.Color: Invalid hex color "+t)}else if(t&&t.length>0)return this.setColorName(t,e);return this}setColorName(t,e=rn){let n=ep[t.toLowerCase()];return n!==void 0?this.setHex(n,e):console.warn("THREE.Color: Unknown color "+t),this}clone(){return new this.constructor(this.r,this.g,this.b)}copy(t){return this.r=t.r,this.g=t.g,this.b=t.b,this}copySRGBToLinear(t){return this.r=Ts(t.r),this.g=Ts(t.g),this.b=Ts(t.b),this}copyLinearToSRGB(t){return this.r=Lo(t.r),this.g=Lo(t.g),this.b=Lo(t.b),this}convertSRGBToLinear(){return this.copySRGBToLinear(this),this}convertLinearToSRGB(){return this.copyLinearToSRGB(this),this}getHex(t=rn){return De.fromWorkingColorSpace(Vn.copy(this),t),Math.round(xe(Vn.r*255,0,255))*65536+Math.round(xe(Vn.g*255,0,255))*256+Math.round(xe(Vn.b*255,0,255))}getHexString(t=rn){return("000000"+this.getHex(t).toString(16)).slice(-6)}getHSL(t,e=De.workingColorSpace){De.fromWorkingColorSpace(Vn.copy(this),e);let n=Vn.r,s=Vn.g,r=Vn.b,o=Math.max(n,s,r),a=Math.min(n,s,r),l,c,h=(a+o)/2;if(a===o)l=0,c=0;else{let u=o-a;switch(c=h<=.5?u/(o+a):u/(2-o-a),o){case n:l=(s-r)/u+(s<r?6:0);break;case s:l=(r-n)/u+2;break;case r:l=(n-s)/u+4;break}l/=6}return t.h=l,t.s=c,t.l=h,t}getRGB(t,e=De.workingColorSpace){return De.fromWorkingColorSpace(Vn.copy(this),e),t.r=Vn.r,t.g=Vn.g,t.b=Vn.b,t}getStyle(t=rn){De.fromWorkingColorSpace(Vn.copy(this),t);let e=Vn.r,n=Vn.g,s=Vn.b;return t!==rn?`color(${t} ${e.toFixed(3)} ${n.toFixed(3)} ${s.toFixed(3)})`:`rgb(${Math.round(e*255)},${Math.round(n*255)},${Math.round(s*255)})`}offsetHSL(t,e,n){return this.getHSL(Ks),this.setHSL(Ks.h+t,Ks.s+e,Ks.l+n)}add(t){return this.r+=t.r,this.g+=t.g,this.b+=t.b,this}addColors(t,e){return this.r=t.r+e.r,this.g=t.g+e.g,this.b=t.b+e.b,this}addScalar(t){return this.r+=t,this.g+=t,this.b+=t,this}sub(t){return this.r=Math.max(0,this.r-t.r),this.g=Math.max(0,this.g-t.g),this.b=Math.max(0,this.b-t.b),this}multiply(t){return this.r*=t.r,this.g*=t.g,this.b*=t.b,this}multiplyScalar(t){return this.r*=t,this.g*=t,this.b*=t,this}lerp(t,e){return this.r+=(t.r-this.r)*e,this.g+=(t.g-this.g)*e,this.b+=(t.b-this.b)*e,this}lerpColors(t,e,n){return this.r=t.r+(e.r-t.r)*n,this.g=t.g+(e.g-t.g)*n,this.b=t.b+(e.b-t.b)*n,this}lerpHSL(t,e){this.getHSL(Ks),t.getHSL(ql);let n=wa(Ks.h,ql.h,e),s=wa(Ks.s,ql.s,e),r=wa(Ks.l,ql.l,e);return this.setHSL(n,s,r),this}setFromVector3(t){return this.r=t.x,this.g=t.y,this.b=t.z,this}applyMatrix3(t){let e=this.r,n=this.g,s=this.b,r=t.elements;return this.r=r[0]*e+r[3]*n+r[6]*s,this.g=r[1]*e+r[4]*n+r[7]*s,this.b=r[2]*e+r[5]*n+r[8]*s,this}equals(t){return t.r===this.r&&t.g===this.g&&t.b===this.b}fromArray(t,e=0){return this.r=t[e],this.g=t[e+1],this.b=t[e+2],this}toArray(t=[],e=0){return t[e]=this.r,t[e+1]=this.g,t[e+2]=this.b,t}fromBufferAttribute(t,e){return this.r=t.getX(e),this.g=t.getY(e),this.b=t.getZ(e),this}toJSON(){return this.getHex()}*[Symbol.iterator](){yield this.r,yield this.g,yield this.b}},Vn=new ce;ce.NAMES=ep;var u1=0,ir=class extends Cs{constructor(){super(),this.isMaterial=!0,Object.defineProperty(this,"id",{value:u1++}),this.uuid=qr(),this.name="",this.type="Material",this.blending=Rs,this.side=As,this.vertexColors=!1,this.opacity=1,this.transparent=!1,this.alphaHash=!1,this.blendSrc=cc,this.blendDst=hc,this.blendEquation=er,this.blendSrcAlpha=null,this.blendDstAlpha=null,this.blendEquationAlpha=null,this.blendColor=new ce(0,0,0),this.blendAlpha=0,this.depthFunc=Nr,this.depthTest=!0,this.depthWrite=!0,this.stencilWriteMask=255,this.stencilFunc=Yh,this.stencilRef=0,this.stencilFuncMask=255,this.stencilFail=Lr,this.stencilZFail=Lr,this.stencilZPass=Lr,this.stencilWrite=!1,this.clippingPlanes=null,this.clipIntersection=!1,this.clipShadows=!1,this.shadowSide=null,this.colorWrite=!0,this.precision=null,this.polygonOffset=!1,this.polygonOffsetFactor=0,this.polygonOffsetUnits=0,this.dithering=!1,this.alphaToCoverage=!1,this.premultipliedAlpha=!1,this.forceSinglePass=!1,this.visible=!0,this.toneMapped=!0,this.userData={},this.version=0,this._alphaTest=0}get alphaTest(){return this._alphaTest}set alphaTest(t){this._alphaTest>0!=t>0&&this.version++,this._alphaTest=t}onBeforeRender(){}onBeforeCompile(){}customProgramCacheKey(){return this.onBeforeCompile.toString()}setValues(t){if(t!==void 0)for(let e in t){let n=t[e];if(n===void 0){console.warn(`THREE.Material: parameter '${e}' has value of undefined.`);continue}let s=this[e];if(s===void 0){console.warn(`THREE.Material: '${e}' is not a property of THREE.${this.type}.`);continue}s&&s.isColor?s.set(n):s&&s.isVector3&&n&&n.isVector3?s.copy(n):this[e]=n}}toJSON(t){let e=t===void 0||typeof t=="string";e&&(t={textures:{},images:{}});let n={metadata:{version:4.6,type:"Material",generator:"Material.toJSON"}};n.uuid=this.uuid,n.type=this.type,this.name!==""&&(n.name=this.name),this.color&&this.color.isColor&&(n.color=this.color.getHex()),this.roughness!==void 0&&(n.roughness=this.roughness),this.metalness!==void 0&&(n.metalness=this.metalness),this.sheen!==void 0&&(n.sheen=this.sheen),this.sheenColor&&this.sheenColor.isColor&&(n.sheenColor=this.sheenColor.getHex()),this.sheenRoughness!==void 0&&(n.sheenRoughness=this.sheenRoughness),this.emissive&&this.emissive.isColor&&(n.emissive=this.emissive.getHex()),this.emissiveIntensity!==void 0&&this.emissiveIntensity!==1&&(n.emissiveIntensity=this.emissiveIntensity),this.specular&&this.specular.isColor&&(n.specular=this.specular.getHex()),this.specularIntensity!==void 0&&(n.specularIntensity=this.specularIntensity),this.specularColor&&this.specularColor.isColor&&(n.specularColor=this.specularColor.getHex()),this.shininess!==void 0&&(n.shininess=this.shininess),this.clearcoat!==void 0&&(n.clearcoat=this.clearcoat),this.clearcoatRoughness!==void 0&&(n.clearcoatRoughness=this.clearcoatRoughness),this.clearcoatMap&&this.clearcoatMap.isTexture&&(n.clearcoatMap=this.clearcoatMap.toJSON(t).uuid),this.clearcoatRoughnessMap&&this.clearcoatRoughnessMap.isTexture&&(n.clearcoatRoughnessMap=this.clearcoatRoughnessMap.toJSON(t).uuid),this.clearcoatNormalMap&&this.clearcoatNormalMap.isTexture&&(n.clearcoatNormalMap=this.clearcoatNormalMap.toJSON(t).uuid,n.clearcoatNormalScale=this.clearcoatNormalScale.toArray()),this.dispersion!==void 0&&(n.dispersion=this.dispersion),this.iridescence!==void 0&&(n.iridescence=this.iridescence),this.iridescenceIOR!==void 0&&(n.iridescenceIOR=this.iridescenceIOR),this.iridescenceThicknessRange!==void 0&&(n.iridescenceThicknessRange=this.iridescenceThicknessRange),this.iridescenceMap&&this.iridescenceMap.isTexture&&(n.iridescenceMap=this.iridescenceMap.toJSON(t).uuid),this.iridescenceThicknessMap&&this.iridescenceThicknessMap.isTexture&&(n.iridescenceThicknessMap=this.iridescenceThicknessMap.toJSON(t).uuid),this.anisotropy!==void 0&&(n.anisotropy=this.anisotropy),this.anisotropyRotation!==void 0&&(n.anisotropyRotation=this.anisotropyRotation),this.anisotropyMap&&this.anisotropyMap.isTexture&&(n.anisotropyMap=this.anisotropyMap.toJSON(t).uuid),this.map&&this.map.isTexture&&(n.map=this.map.toJSON(t).uuid),this.matcap&&this.matcap.isTexture&&(n.matcap=this.matcap.toJSON(t).uuid),this.alphaMap&&this.alphaMap.isTexture&&(n.alphaMap=this.alphaMap.toJSON(t).uuid),this.lightMap&&this.lightMap.isTexture&&(n.lightMap=this.lightMap.toJSON(t).uuid,n.lightMapIntensity=this.lightMapIntensity),this.aoMap&&this.aoMap.isTexture&&(n.aoMap=this.aoMap.toJSON(t).uuid,n.aoMapIntensity=this.aoMapIntensity),this.bumpMap&&this.bumpMap.isTexture&&(n.bumpMap=this.bumpMap.toJSON(t).uuid,n.bumpScale=this.bumpScale),this.normalMap&&this.normalMap.isTexture&&(n.normalMap=this.normalMap.toJSON(t).uuid,n.normalMapType=this.normalMapType,n.normalScale=this.normalScale.toArray()),this.displacementMap&&this.displacementMap.isTexture&&(n.displacementMap=this.displacementMap.toJSON(t).uuid,n.displacementScale=this.displacementScale,n.displacementBias=this.displacementBias),this.roughnessMap&&this.roughnessMap.isTexture&&(n.roughnessMap=this.roughnessMap.toJSON(t).uuid),this.metalnessMap&&this.metalnessMap.isTexture&&(n.metalnessMap=this.metalnessMap.toJSON(t).uuid),this.emissiveMap&&this.emissiveMap.isTexture&&(n.emissiveMap=this.emissiveMap.toJSON(t).uuid),this.specularMap&&this.specularMap.isTexture&&(n.specularMap=this.specularMap.toJSON(t).uuid),this.specularIntensityMap&&this.specularIntensityMap.isTexture&&(n.specularIntensityMap=this.specularIntensityMap.toJSON(t).uuid),this.specularColorMap&&this.specularColorMap.isTexture&&(n.specularColorMap=this.specularColorMap.toJSON(t).uuid),this.envMap&&this.envMap.isTexture&&(n.envMap=this.envMap.toJSON(t).uuid,this.combine!==void 0&&(n.combine=this.combine)),this.envMapRotation!==void 0&&(n.envMapRotation=this.envMapRotation.toArray()),this.envMapIntensity!==void 0&&(n.envMapIntensity=this.envMapIntensity),this.reflectivity!==void 0&&(n.reflectivity=this.reflectivity),this.refractionRatio!==void 0&&(n.refractionRatio=this.refractionRatio),this.gradientMap&&this.gradientMap.isTexture&&(n.gradientMap=this.gradientMap.toJSON(t).uuid),this.transmission!==void 0&&(n.transmission=this.transmission),this.transmissionMap&&this.transmissionMap.isTexture&&(n.transmissionMap=this.transmissionMap.toJSON(t).uuid),this.thickness!==void 0&&(n.thickness=this.thickness),this.thicknessMap&&this.thicknessMap.isTexture&&(n.thicknessMap=this.thicknessMap.toJSON(t).uuid),this.attenuationDistance!==void 0&&this.attenuationDistance!==1/0&&(n.attenuationDistance=this.attenuationDistance),this.attenuationColor!==void 0&&(n.attenuationColor=this.attenuationColor.getHex()),this.size!==void 0&&(n.size=this.size),this.shadowSide!==null&&(n.shadowSide=this.shadowSide),this.sizeAttenuation!==void 0&&(n.sizeAttenuation=this.sizeAttenuation),this.blending!==Rs&&(n.blending=this.blending),this.side!==As&&(n.side=this.side),this.vertexColors===!0&&(n.vertexColors=!0),this.opacity<1&&(n.opacity=this.opacity),this.transparent===!0&&(n.transparent=!0),this.blendSrc!==cc&&(n.blendSrc=this.blendSrc),this.blendDst!==hc&&(n.blendDst=this.blendDst),this.blendEquation!==er&&(n.blendEquation=this.blendEquation),this.blendSrcAlpha!==null&&(n.blendSrcAlpha=this.blendSrcAlpha),this.blendDstAlpha!==null&&(n.blendDstAlpha=this.blendDstAlpha),this.blendEquationAlpha!==null&&(n.blendEquationAlpha=this.blendEquationAlpha),this.blendColor&&this.blendColor.isColor&&(n.blendColor=this.blendColor.getHex()),this.blendAlpha!==0&&(n.blendAlpha=this.blendAlpha),this.depthFunc!==Nr&&(n.depthFunc=this.depthFunc),this.depthTest===!1&&(n.depthTest=this.depthTest),this.depthWrite===!1&&(n.depthWrite=this.depthWrite),this.colorWrite===!1&&(n.colorWrite=this.colorWrite),this.stencilWriteMask!==255&&(n.stencilWriteMask=this.stencilWriteMask),this.stencilFunc!==Yh&&(n.stencilFunc=this.stencilFunc),this.stencilRef!==0&&(n.stencilRef=this.stencilRef),this.stencilFuncMask!==255&&(n.stencilFuncMask=this.stencilFuncMask),this.stencilFail!==Lr&&(n.stencilFail=this.stencilFail),this.stencilZFail!==Lr&&(n.stencilZFail=this.stencilZFail),this.stencilZPass!==Lr&&(n.stencilZPass=this.stencilZPass),this.stencilWrite===!0&&(n.stencilWrite=this.stencilWrite),this.rotation!==void 0&&this.rotation!==0&&(n.rotation=this.rotation),this.polygonOffset===!0&&(n.polygonOffset=!0),this.polygonOffsetFactor!==0&&(n.polygonOffsetFactor=this.polygonOffsetFactor),this.polygonOffsetUnits!==0&&(n.polygonOffsetUnits=this.polygonOffsetUnits),this.linewidth!==void 0&&this.linewidth!==1&&(n.linewidth=this.linewidth),this.dashSize!==void 0&&(n.dashSize=this.dashSize),this.gapSize!==void 0&&(n.gapSize=this.gapSize),this.scale!==void 0&&(n.scale=this.scale),this.dithering===!0&&(n.dithering=!0),this.alphaTest>0&&(n.alphaTest=this.alphaTest),this.alphaHash===!0&&(n.alphaHash=!0),this.alphaToCoverage===!0&&(n.alphaToCoverage=!0),this.premultipliedAlpha===!0&&(n.premultipliedAlpha=!0),this.forceSinglePass===!0&&(n.forceSinglePass=!0),this.wireframe===!0&&(n.wireframe=!0),this.wireframeLinewidth>1&&(n.wireframeLinewidth=this.wireframeLinewidth),this.wireframeLinecap!=="round"&&(n.wireframeLinecap=this.wireframeLinecap),this.wireframeLinejoin!=="round"&&(n.wireframeLinejoin=this.wireframeLinejoin),this.flatShading===!0&&(n.flatShading=!0),this.visible===!1&&(n.visible=!1),this.toneMapped===!1&&(n.toneMapped=!1),this.fog===!1&&(n.fog=!1),Object.keys(this.userData).length>0&&(n.userData=this.userData);function s(r){let o=[];for(let a in r){let l=r[a];delete l.metadata,o.push(l)}return o}if(e){let r=s(t.textures),o=s(t.images);r.length>0&&(n.textures=r),o.length>0&&(n.images=o)}return n}clone(){return new this.constructor().copy(this)}copy(t){this.name=t.name,this.blending=t.blending,this.side=t.side,this.vertexColors=t.vertexColors,this.opacity=t.opacity,this.transparent=t.transparent,this.blendSrc=t.blendSrc,this.blendDst=t.blendDst,this.blendEquation=t.blendEquation,this.blendSrcAlpha=t.blendSrcAlpha,this.blendDstAlpha=t.blendDstAlpha,this.blendEquationAlpha=t.blendEquationAlpha,this.blendColor.copy(t.blendColor),this.blendAlpha=t.blendAlpha,this.depthFunc=t.depthFunc,this.depthTest=t.depthTest,this.depthWrite=t.depthWrite,this.stencilWriteMask=t.stencilWriteMask,this.stencilFunc=t.stencilFunc,this.stencilRef=t.stencilRef,this.stencilFuncMask=t.stencilFuncMask,this.stencilFail=t.stencilFail,this.stencilZFail=t.stencilZFail,this.stencilZPass=t.stencilZPass,this.stencilWrite=t.stencilWrite;let e=t.clippingPlanes,n=null;if(e!==null){let s=e.length;n=new Array(s);for(let r=0;r!==s;++r)n[r]=e[r].clone()}return this.clippingPlanes=n,this.clipIntersection=t.clipIntersection,this.clipShadows=t.clipShadows,this.shadowSide=t.shadowSide,this.colorWrite=t.colorWrite,this.precision=t.precision,this.polygonOffset=t.polygonOffset,this.polygonOffsetFactor=t.polygonOffsetFactor,this.polygonOffsetUnits=t.polygonOffsetUnits,this.dithering=t.dithering,this.alphaTest=t.alphaTest,this.alphaHash=t.alphaHash,this.alphaToCoverage=t.alphaToCoverage,this.premultipliedAlpha=t.premultipliedAlpha,this.forceSinglePass=t.forceSinglePass,this.visible=t.visible,this.toneMapped=t.toneMapped,this.userData=JSON.parse(JSON.stringify(t.userData)),this}dispose(){this.dispatchEvent({type:"dispose"})}set needsUpdate(t){t===!0&&this.version++}onBuild(){console.warn("Material: onBuild() has been removed.")}},ln=class extends ir{constructor(t){super(),this.isMeshBasicMaterial=!0,this.type="MeshBasicMaterial",this.color=new ce(16777215),this.map=null,this.lightMap=null,this.lightMapIntensity=1,this.aoMap=null,this.aoMapIntensity=1,this.specularMap=null,this.alphaMap=null,this.envMap=null,this.envMapRotation=new oi,this.combine=cu,this.reflectivity=1,this.refractionRatio=.98,this.wireframe=!1,this.wireframeLinewidth=1,this.wireframeLinecap="round",this.wireframeLinejoin="round",this.fog=!0,this.setValues(t)}copy(t){return super.copy(t),this.color.copy(t.color),this.map=t.map,this.lightMap=t.lightMap,this.lightMapIntensity=t.lightMapIntensity,this.aoMap=t.aoMap,this.aoMapIntensity=t.aoMapIntensity,this.specularMap=t.specularMap,this.alphaMap=t.alphaMap,this.envMap=t.envMap,this.envMapRotation.copy(t.envMapRotation),this.combine=t.combine,this.reflectivity=t.reflectivity,this.refractionRatio=t.refractionRatio,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.wireframeLinecap=t.wireframeLinecap,this.wireframeLinejoin=t.wireframeLinejoin,this.fog=t.fog,this}};var un=new Q,Yl=new gt,f1=0,an=class{constructor(t,e,n=!1){if(Array.isArray(t))throw new TypeError("THREE.BufferAttribute: array should be a Typed Array.");this.isBufferAttribute=!0,Object.defineProperty(this,"id",{value:f1++}),this.name="",this.array=t,this.itemSize=e,this.count=t!==void 0?t.length/e:0,this.normalized=n,this.usage=Zh,this.updateRanges=[],this.gpuType=Gi,this.version=0}onUploadCallback(){}set needsUpdate(t){t===!0&&this.version++}setUsage(t){return this.usage=t,this}addUpdateRange(t,e){this.updateRanges.push({start:t,count:e})}clearUpdateRanges(){this.updateRanges.length=0}copy(t){return this.name=t.name,this.array=new t.array.constructor(t.array),this.itemSize=t.itemSize,this.count=t.count,this.normalized=t.normalized,this.usage=t.usage,this.gpuType=t.gpuType,this}copyAt(t,e,n){t*=this.itemSize,n*=e.itemSize;for(let s=0,r=this.itemSize;s<r;s++)this.array[t+s]=e.array[n+s];return this}copyArray(t){return this.array.set(t),this}applyMatrix3(t){if(this.itemSize===2)for(let e=0,n=this.count;e<n;e++)Yl.fromBufferAttribute(this,e),Yl.applyMatrix3(t),this.setXY(e,Yl.x,Yl.y);else if(this.itemSize===3)for(let e=0,n=this.count;e<n;e++)un.fromBufferAttribute(this,e),un.applyMatrix3(t),this.setXYZ(e,un.x,un.y,un.z);return this}applyMatrix4(t){for(let e=0,n=this.count;e<n;e++)un.fromBufferAttribute(this,e),un.applyMatrix4(t),this.setXYZ(e,un.x,un.y,un.z);return this}applyNormalMatrix(t){for(let e=0,n=this.count;e<n;e++)un.fromBufferAttribute(this,e),un.applyNormalMatrix(t),this.setXYZ(e,un.x,un.y,un.z);return this}transformDirection(t){for(let e=0,n=this.count;e<n;e++)un.fromBufferAttribute(this,e),un.transformDirection(t),this.setXYZ(e,un.x,un.y,un.z);return this}set(t,e=0){return this.array.set(t,e),this}getComponent(t,e){let n=this.array[t*this.itemSize+e];return this.normalized&&(n=Po(n,this.array)),n}setComponent(t,e,n){return this.normalized&&(n=Yn(n,this.array)),this.array[t*this.itemSize+e]=n,this}getX(t){let e=this.array[t*this.itemSize];return this.normalized&&(e=Po(e,this.array)),e}setX(t,e){return this.normalized&&(e=Yn(e,this.array)),this.array[t*this.itemSize]=e,this}getY(t){let e=this.array[t*this.itemSize+1];return this.normalized&&(e=Po(e,this.array)),e}setY(t,e){return this.normalized&&(e=Yn(e,this.array)),this.array[t*this.itemSize+1]=e,this}getZ(t){let e=this.array[t*this.itemSize+2];return this.normalized&&(e=Po(e,this.array)),e}setZ(t,e){return this.normalized&&(e=Yn(e,this.array)),this.array[t*this.itemSize+2]=e,this}getW(t){let e=this.array[t*this.itemSize+3];return this.normalized&&(e=Po(e,this.array)),e}setW(t,e){return this.normalized&&(e=Yn(e,this.array)),this.array[t*this.itemSize+3]=e,this}setXY(t,e,n){return t*=this.itemSize,this.normalized&&(e=Yn(e,this.array),n=Yn(n,this.array)),this.array[t+0]=e,this.array[t+1]=n,this}setXYZ(t,e,n,s){return t*=this.itemSize,this.normalized&&(e=Yn(e,this.array),n=Yn(n,this.array),s=Yn(s,this.array)),this.array[t+0]=e,this.array[t+1]=n,this.array[t+2]=s,this}setXYZW(t,e,n,s,r){return t*=this.itemSize,this.normalized&&(e=Yn(e,this.array),n=Yn(n,this.array),s=Yn(s,this.array),r=Yn(r,this.array)),this.array[t+0]=e,this.array[t+1]=n,this.array[t+2]=s,this.array[t+3]=r,this}onUpload(t){return this.onUploadCallback=t,this}clone(){return new this.constructor(this.array,this.itemSize).copy(this)}toJSON(){let t={itemSize:this.itemSize,type:this.array.constructor.name,array:Array.from(this.array),normalized:this.normalized};return this.name!==""&&(t.name=this.name),this.usage!==Zh&&(t.usage=this.usage),t}};var Na=class extends an{constructor(t,e,n){super(new Uint16Array(t),e,n)}};var Ua=class extends an{constructor(t,e,n){super(new Uint32Array(t),e,n)}};var Qe=class extends an{constructor(t,e,n){super(new Float32Array(t),e,n)}},d1=0,Si=new Ge,Oh=new fn,To=new Q,mi=new is,xa=new is,An=new Q,nn=class i extends Cs{constructor(){super(),this.isBufferGeometry=!0,Object.defineProperty(this,"id",{value:d1++}),this.uuid=qr(),this.name="",this.type="BufferGeometry",this.index=null,this.indirect=null,this.attributes={},this.morphAttributes={},this.morphTargetsRelative=!1,this.groups=[],this.boundingBox=null,this.boundingSphere=null,this.drawRange={start:0,count:1/0},this.userData={}}getIndex(){return this.index}setIndex(t){return Array.isArray(t)?this.index=new(wu(t)?Ua:Na)(t,1):this.index=t,this}setIndirect(t){return this.indirect=t,this}getIndirect(){return this.indirect}getAttribute(t){return this.attributes[t]}setAttribute(t,e){return this.attributes[t]=e,this}deleteAttribute(t){return delete this.attributes[t],this}hasAttribute(t){return this.attributes[t]!==void 0}addGroup(t,e,n=0){this.groups.push({start:t,count:e,materialIndex:n})}clearGroups(){this.groups=[]}setDrawRange(t,e){this.drawRange.start=t,this.drawRange.count=e}applyMatrix4(t){let e=this.attributes.position;e!==void 0&&(e.applyMatrix4(t),e.needsUpdate=!0);let n=this.attributes.normal;if(n!==void 0){let r=new ae().getNormalMatrix(t);n.applyNormalMatrix(r),n.needsUpdate=!0}let s=this.attributes.tangent;return s!==void 0&&(s.transformDirection(t),s.needsUpdate=!0),this.boundingBox!==null&&this.computeBoundingBox(),this.boundingSphere!==null&&this.computeBoundingSphere(),this}applyQuaternion(t){return Si.makeRotationFromQuaternion(t),this.applyMatrix4(Si),this}rotateX(t){return Si.makeRotationX(t),this.applyMatrix4(Si),this}rotateY(t){return Si.makeRotationY(t),this.applyMatrix4(Si),this}rotateZ(t){return Si.makeRotationZ(t),this.applyMatrix4(Si),this}translate(t,e,n){return Si.makeTranslation(t,e,n),this.applyMatrix4(Si),this}scale(t,e,n){return Si.makeScale(t,e,n),this.applyMatrix4(Si),this}lookAt(t){return Oh.lookAt(t),Oh.updateMatrix(),this.applyMatrix4(Oh.matrix),this}center(){return this.computeBoundingBox(),this.boundingBox.getCenter(To).negate(),this.translate(To.x,To.y,To.z),this}setFromPoints(t){let e=this.getAttribute("position");if(e===void 0){let n=[];for(let s=0,r=t.length;s<r;s++){let o=t[s];n.push(o.x,o.y,o.z||0)}this.setAttribute("position",new Qe(n,3))}else{let n=Math.min(t.length,e.count);for(let s=0;s<n;s++){let r=t[s];e.setXYZ(s,r.x,r.y,r.z||0)}t.length>e.count&&console.warn("THREE.BufferGeometry: Buffer size too small for points data. Use .dispose() and create a new geometry."),e.needsUpdate=!0}return this}computeBoundingBox(){this.boundingBox===null&&(this.boundingBox=new is);let t=this.attributes.position,e=this.morphAttributes.position;if(t&&t.isGLBufferAttribute){console.error("THREE.BufferGeometry.computeBoundingBox(): GLBufferAttribute requires a manual bounding box.",this),this.boundingBox.set(new Q(-1/0,-1/0,-1/0),new Q(1/0,1/0,1/0));return}if(t!==void 0){if(this.boundingBox.setFromBufferAttribute(t),e)for(let n=0,s=e.length;n<s;n++){let r=e[n];mi.setFromBufferAttribute(r),this.morphTargetsRelative?(An.addVectors(this.boundingBox.min,mi.min),this.boundingBox.expandByPoint(An),An.addVectors(this.boundingBox.max,mi.max),this.boundingBox.expandByPoint(An)):(this.boundingBox.expandByPoint(mi.min),this.boundingBox.expandByPoint(mi.max))}}else this.boundingBox.makeEmpty();(isNaN(this.boundingBox.min.x)||isNaN(this.boundingBox.min.y)||isNaN(this.boundingBox.min.z))&&console.error('THREE.BufferGeometry.computeBoundingBox(): Computed min/max have NaN values. The "position" attribute is likely to have NaN values.',this)}computeBoundingSphere(){this.boundingSphere===null&&(this.boundingSphere=new nr);let t=this.attributes.position,e=this.morphAttributes.position;if(t&&t.isGLBufferAttribute){console.error("THREE.BufferGeometry.computeBoundingSphere(): GLBufferAttribute requires a manual bounding sphere.",this),this.boundingSphere.set(new Q,1/0);return}if(t){let n=this.boundingSphere.center;if(mi.setFromBufferAttribute(t),e)for(let r=0,o=e.length;r<o;r++){let a=e[r];xa.setFromBufferAttribute(a),this.morphTargetsRelative?(An.addVectors(mi.min,xa.min),mi.expandByPoint(An),An.addVectors(mi.max,xa.max),mi.expandByPoint(An)):(mi.expandByPoint(xa.min),mi.expandByPoint(xa.max))}mi.getCenter(n);let s=0;for(let r=0,o=t.count;r<o;r++)An.fromBufferAttribute(t,r),s=Math.max(s,n.distanceToSquared(An));if(e)for(let r=0,o=e.length;r<o;r++){let a=e[r],l=this.morphTargetsRelative;for(let c=0,h=a.count;c<h;c++)An.fromBufferAttribute(a,c),l&&(To.fromBufferAttribute(t,c),An.add(To)),s=Math.max(s,n.distanceToSquared(An))}this.boundingSphere.radius=Math.sqrt(s),isNaN(this.boundingSphere.radius)&&console.error('THREE.BufferGeometry.computeBoundingSphere(): Computed radius is NaN. The "position" attribute is likely to have NaN values.',this)}}computeTangents(){let t=this.index,e=this.attributes;if(t===null||e.position===void 0||e.normal===void 0||e.uv===void 0){console.error("THREE.BufferGeometry: .computeTangents() failed. Missing required attributes (index, position, normal or uv)");return}let n=e.position,s=e.normal,r=e.uv;this.hasAttribute("tangent")===!1&&this.setAttribute("tangent",new an(new Float32Array(4*n.count),4));let o=this.getAttribute("tangent"),a=[],l=[];for(let L=0;L<n.count;L++)a[L]=new Q,l[L]=new Q;let c=new Q,h=new Q,u=new Q,f=new gt,p=new gt,g=new gt,y=new Q,m=new Q;function d(L,v,x){c.fromBufferAttribute(n,L),h.fromBufferAttribute(n,v),u.fromBufferAttribute(n,x),f.fromBufferAttribute(r,L),p.fromBufferAttribute(r,v),g.fromBufferAttribute(r,x),h.sub(c),u.sub(c),p.sub(f),g.sub(f);let U=1/(p.x*g.y-g.x*p.y);isFinite(U)&&(y.copy(h).multiplyScalar(g.y).addScaledVector(u,-p.y).multiplyScalar(U),m.copy(u).multiplyScalar(p.x).addScaledVector(h,-g.x).multiplyScalar(U),a[L].add(y),a[v].add(y),a[x].add(y),l[L].add(m),l[v].add(m),l[x].add(m))}let R=this.groups;R.length===0&&(R=[{start:0,count:t.count}]);for(let L=0,v=R.length;L<v;++L){let x=R[L],U=x.start,z=x.count;for(let Z=U,$=U+z;Z<$;Z+=3)d(t.getX(Z+0),t.getX(Z+1),t.getX(Z+2))}let _=new Q,M=new Q,C=new Q,A=new Q;function w(L){C.fromBufferAttribute(s,L),A.copy(C);let v=a[L];_.copy(v),_.sub(C.multiplyScalar(C.dot(v))).normalize(),M.crossVectors(A,v);let U=M.dot(l[L])<0?-1:1;o.setXYZW(L,_.x,_.y,_.z,U)}for(let L=0,v=R.length;L<v;++L){let x=R[L],U=x.start,z=x.count;for(let Z=U,$=U+z;Z<$;Z+=3)w(t.getX(Z+0)),w(t.getX(Z+1)),w(t.getX(Z+2))}}computeVertexNormals(){let t=this.index,e=this.getAttribute("position");if(e!==void 0){let n=this.getAttribute("normal");if(n===void 0)n=new an(new Float32Array(e.count*3),3),this.setAttribute("normal",n);else for(let f=0,p=n.count;f<p;f++)n.setXYZ(f,0,0,0);let s=new Q,r=new Q,o=new Q,a=new Q,l=new Q,c=new Q,h=new Q,u=new Q;if(t)for(let f=0,p=t.count;f<p;f+=3){let g=t.getX(f+0),y=t.getX(f+1),m=t.getX(f+2);s.fromBufferAttribute(e,g),r.fromBufferAttribute(e,y),o.fromBufferAttribute(e,m),h.subVectors(o,r),u.subVectors(s,r),h.cross(u),a.fromBufferAttribute(n,g),l.fromBufferAttribute(n,y),c.fromBufferAttribute(n,m),a.add(h),l.add(h),c.add(h),n.setXYZ(g,a.x,a.y,a.z),n.setXYZ(y,l.x,l.y,l.z),n.setXYZ(m,c.x,c.y,c.z)}else for(let f=0,p=e.count;f<p;f+=3)s.fromBufferAttribute(e,f+0),r.fromBufferAttribute(e,f+1),o.fromBufferAttribute(e,f+2),h.subVectors(o,r),u.subVectors(s,r),h.cross(u),n.setXYZ(f+0,h.x,h.y,h.z),n.setXYZ(f+1,h.x,h.y,h.z),n.setXYZ(f+2,h.x,h.y,h.z);this.normalizeNormals(),n.needsUpdate=!0}}normalizeNormals(){let t=this.attributes.normal;for(let e=0,n=t.count;e<n;e++)An.fromBufferAttribute(t,e),An.normalize(),t.setXYZ(e,An.x,An.y,An.z)}toNonIndexed(){function t(a,l){let c=a.array,h=a.itemSize,u=a.normalized,f=new c.constructor(l.length*h),p=0,g=0;for(let y=0,m=l.length;y<m;y++){a.isInterleavedBufferAttribute?p=l[y]*a.data.stride+a.offset:p=l[y]*h;for(let d=0;d<h;d++)f[g++]=c[p++]}return new an(f,h,u)}if(this.index===null)return console.warn("THREE.BufferGeometry.toNonIndexed(): BufferGeometry is already non-indexed."),this;let e=new i,n=this.index.array,s=this.attributes;for(let a in s){let l=s[a],c=t(l,n);e.setAttribute(a,c)}let r=this.morphAttributes;for(let a in r){let l=[],c=r[a];for(let h=0,u=c.length;h<u;h++){let f=c[h],p=t(f,n);l.push(p)}e.morphAttributes[a]=l}e.morphTargetsRelative=this.morphTargetsRelative;let o=this.groups;for(let a=0,l=o.length;a<l;a++){let c=o[a];e.addGroup(c.start,c.count,c.materialIndex)}return e}toJSON(){let t={metadata:{version:4.6,type:"BufferGeometry",generator:"BufferGeometry.toJSON"}};if(t.uuid=this.uuid,t.type=this.type,this.name!==""&&(t.name=this.name),Object.keys(this.userData).length>0&&(t.userData=this.userData),this.parameters!==void 0){let l=this.parameters;for(let c in l)l[c]!==void 0&&(t[c]=l[c]);return t}t.data={attributes:{}};let e=this.index;e!==null&&(t.data.index={type:e.array.constructor.name,array:Array.prototype.slice.call(e.array)});let n=this.attributes;for(let l in n){let c=n[l];t.data.attributes[l]=c.toJSON(t.data)}let s={},r=!1;for(let l in this.morphAttributes){let c=this.morphAttributes[l],h=[];for(let u=0,f=c.length;u<f;u++){let p=c[u];h.push(p.toJSON(t.data))}h.length>0&&(s[l]=h,r=!0)}r&&(t.data.morphAttributes=s,t.data.morphTargetsRelative=this.morphTargetsRelative);let o=this.groups;o.length>0&&(t.data.groups=JSON.parse(JSON.stringify(o)));let a=this.boundingSphere;return a!==null&&(t.data.boundingSphere={center:a.center.toArray(),radius:a.radius}),t}clone(){return new this.constructor().copy(this)}copy(t){this.index=null,this.attributes={},this.morphAttributes={},this.groups=[],this.boundingBox=null,this.boundingSphere=null;let e={};this.name=t.name;let n=t.index;n!==null&&this.setIndex(n.clone(e));let s=t.attributes;for(let c in s){let h=s[c];this.setAttribute(c,h.clone(e))}let r=t.morphAttributes;for(let c in r){let h=[],u=r[c];for(let f=0,p=u.length;f<p;f++)h.push(u[f].clone(e));this.morphAttributes[c]=h}this.morphTargetsRelative=t.morphTargetsRelative;let o=t.groups;for(let c=0,h=o.length;c<h;c++){let u=o[c];this.addGroup(u.start,u.count,u.materialIndex)}let a=t.boundingBox;a!==null&&(this.boundingBox=a.clone());let l=t.boundingSphere;return l!==null&&(this.boundingSphere=l.clone()),this.drawRange.start=t.drawRange.start,this.drawRange.count=t.drawRange.count,this.userData=t.userData,this}dispose(){this.dispatchEvent({type:"dispose"})}},qf=new Ge,Pr=new Da,Zl=new nr,Yf=new Q,$l=new Q,Kl=new Q,Jl=new Q,Bh=new Q,jl=new Q,Zf=new Q,tc=new Q,Yt=class extends fn{constructor(t=new nn,e=new ln){super(),this.isMesh=!0,this.type="Mesh",this.geometry=t,this.material=e,this.morphTargetDictionary=void 0,this.morphTargetInfluences=void 0,this.updateMorphTargets()}copy(t,e){return super.copy(t,e),t.morphTargetInfluences!==void 0&&(this.morphTargetInfluences=t.morphTargetInfluences.slice()),t.morphTargetDictionary!==void 0&&(this.morphTargetDictionary=Object.assign({},t.morphTargetDictionary)),this.material=Array.isArray(t.material)?t.material.slice():t.material,this.geometry=t.geometry,this}updateMorphTargets(){let e=this.geometry.morphAttributes,n=Object.keys(e);if(n.length>0){let s=e[n[0]];if(s!==void 0){this.morphTargetInfluences=[],this.morphTargetDictionary={};for(let r=0,o=s.length;r<o;r++){let a=s[r].name||String(r);this.morphTargetInfluences.push(0),this.morphTargetDictionary[a]=r}}}}getVertexPosition(t,e){let n=this.geometry,s=n.attributes.position,r=n.morphAttributes.position,o=n.morphTargetsRelative;e.fromBufferAttribute(s,t);let a=this.morphTargetInfluences;if(r&&a){jl.set(0,0,0);for(let l=0,c=r.length;l<c;l++){let h=a[l],u=r[l];h!==0&&(Bh.fromBufferAttribute(u,t),o?jl.addScaledVector(Bh,h):jl.addScaledVector(Bh.sub(e),h))}e.add(jl)}return e}raycast(t,e){let n=this.geometry,s=this.material,r=this.matrixWorld;s!==void 0&&(n.boundingSphere===null&&n.computeBoundingSphere(),Zl.copy(n.boundingSphere),Zl.applyMatrix4(r),Pr.copy(t.ray).recast(t.near),!(Zl.containsPoint(Pr.origin)===!1&&(Pr.intersectSphere(Zl,Yf)===null||Pr.origin.distanceToSquared(Yf)>(t.far-t.near)**2))&&(qf.copy(r).invert(),Pr.copy(t.ray).applyMatrix4(qf),!(n.boundingBox!==null&&Pr.intersectsBox(n.boundingBox)===!1)&&this._computeIntersections(t,e,Pr)))}_computeIntersections(t,e,n){let s,r=this.geometry,o=this.material,a=r.index,l=r.attributes.position,c=r.attributes.uv,h=r.attributes.uv1,u=r.attributes.normal,f=r.groups,p=r.drawRange;if(a!==null)if(Array.isArray(o))for(let g=0,y=f.length;g<y;g++){let m=f[g],d=o[m.materialIndex],R=Math.max(m.start,p.start),_=Math.min(a.count,Math.min(m.start+m.count,p.start+p.count));for(let M=R,C=_;M<C;M+=3){let A=a.getX(M),w=a.getX(M+1),L=a.getX(M+2);s=ec(this,d,t,n,c,h,u,A,w,L),s&&(s.faceIndex=Math.floor(M/3),s.face.materialIndex=m.materialIndex,e.push(s))}}else{let g=Math.max(0,p.start),y=Math.min(a.count,p.start+p.count);for(let m=g,d=y;m<d;m+=3){let R=a.getX(m),_=a.getX(m+1),M=a.getX(m+2);s=ec(this,o,t,n,c,h,u,R,_,M),s&&(s.faceIndex=Math.floor(m/3),e.push(s))}}else if(l!==void 0)if(Array.isArray(o))for(let g=0,y=f.length;g<y;g++){let m=f[g],d=o[m.materialIndex],R=Math.max(m.start,p.start),_=Math.min(l.count,Math.min(m.start+m.count,p.start+p.count));for(let M=R,C=_;M<C;M+=3){let A=M,w=M+1,L=M+2;s=ec(this,d,t,n,c,h,u,A,w,L),s&&(s.faceIndex=Math.floor(M/3),s.face.materialIndex=m.materialIndex,e.push(s))}}else{let g=Math.max(0,p.start),y=Math.min(l.count,p.start+p.count);for(let m=g,d=y;m<d;m+=3){let R=m,_=m+1,M=m+2;s=ec(this,o,t,n,c,h,u,R,_,M),s&&(s.faceIndex=Math.floor(m/3),e.push(s))}}}};function p1(i,t,e,n,s,r,o,a){let l;if(t.side===On?l=n.intersectTriangle(o,r,s,!0,a):l=n.intersectTriangle(s,r,o,t.side===As,a),l===null)return null;tc.copy(a),tc.applyMatrix4(i.matrixWorld);let c=e.ray.origin.distanceTo(tc);return c<e.near||c>e.far?null:{distance:c,point:tc.clone(),object:i}}function ec(i,t,e,n,s,r,o,a,l,c){i.getVertexPosition(a,$l),i.getVertexPosition(l,Kl),i.getVertexPosition(c,Jl);let h=p1(i,t,e,n,$l,Kl,Jl,Zf);if(h){let u=new Q;js.getBarycoord(Zf,$l,Kl,Jl,u),s&&(h.uv=js.getInterpolatedAttribute(s,a,l,c,u,new gt)),r&&(h.uv1=js.getInterpolatedAttribute(r,a,l,c,u,new gt)),o&&(h.normal=js.getInterpolatedAttribute(o,a,l,c,u,new Q),h.normal.dot(n.direction)>0&&h.normal.multiplyScalar(-1));let f={a,b:l,c,normal:new Q,materialIndex:0};js.getNormal($l,Kl,Jl,f.normal),h.face=f,h.barycoord=u}return h}var ss=class i extends nn{constructor(t=1,e=1,n=1,s=1,r=1,o=1){super(),this.type="BoxGeometry",this.parameters={width:t,height:e,depth:n,widthSegments:s,heightSegments:r,depthSegments:o};let a=this;s=Math.floor(s),r=Math.floor(r),o=Math.floor(o);let l=[],c=[],h=[],u=[],f=0,p=0;g("z","y","x",-1,-1,n,e,t,o,r,0),g("z","y","x",1,-1,n,e,-t,o,r,1),g("x","z","y",1,1,t,n,e,s,o,2),g("x","z","y",1,-1,t,n,-e,s,o,3),g("x","y","z",1,-1,t,e,n,s,r,4),g("x","y","z",-1,-1,t,e,-n,s,r,5),this.setIndex(l),this.setAttribute("position",new Qe(c,3)),this.setAttribute("normal",new Qe(h,3)),this.setAttribute("uv",new Qe(u,2));function g(y,m,d,R,_,M,C,A,w,L,v){let x=M/w,U=C/L,z=M/2,Z=C/2,$=A/2,at=w+1,J=L+1,dt=0,G=0,_t=new Q;for(let Tt=0;Tt<J;Tt++){let Rt=Tt*U-Z;for(let Zt=0;Zt<at;Zt++){let se=Zt*x-z;_t[y]=se*R,_t[m]=Rt*_,_t[d]=$,c.push(_t.x,_t.y,_t.z),_t[y]=0,_t[m]=0,_t[d]=A>0?1:-1,h.push(_t.x,_t.y,_t.z),u.push(Zt/w),u.push(1-Tt/L),dt+=1}}for(let Tt=0;Tt<L;Tt++)for(let Rt=0;Rt<w;Rt++){let Zt=f+Rt+at*Tt,se=f+Rt+at*(Tt+1),k=f+(Rt+1)+at*(Tt+1),B=f+(Rt+1)+at*Tt;l.push(Zt,se,B),l.push(se,k,B),G+=6}a.addGroup(p,G,v),p+=G,f+=dt}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.width,t.height,t.depth,t.widthSegments,t.heightSegments,t.depthSegments)}};function Yr(i){let t={};for(let e in i){t[e]={};for(let n in i[e]){let s=i[e][n];s&&(s.isColor||s.isMatrix3||s.isMatrix4||s.isVector2||s.isVector3||s.isVector4||s.isTexture||s.isQuaternion)?s.isRenderTargetTexture?(console.warn("UniformsUtils: Textures of render targets cannot be cloned via cloneUniforms() or mergeUniforms()."),t[e][n]=null):t[e][n]=s.clone():Array.isArray(s)?t[e][n]=s.slice():t[e][n]=s}}return t}function Qn(i){let t={};for(let e=0;e<i.length;e++){let n=Yr(i[e]);for(let s in n)t[s]=n[s]}return t}function m1(i){let t=[];for(let e=0;e<i.length;e++)t.push(i[e].clone());return t}function Tu(i){let t=i.getRenderTarget();return t===null?i.outputColorSpace:t.isXRRenderTarget===!0?t.texture.colorSpace:De.workingColorSpace}var np={clone:Yr,merge:Qn},g1=`void main() {
	gl_Position = projectionMatrix * modelViewMatrix * vec4( position, 1.0 );
}`,y1=`void main() {
	gl_FragColor = vec4( 1.0, 0.0, 0.0, 1.0 );
}`,Rn=class extends ir{constructor(t){super(),this.isShaderMaterial=!0,this.type="ShaderMaterial",this.defines={},this.uniforms={},this.uniformsGroups=[],this.vertexShader=g1,this.fragmentShader=y1,this.linewidth=1,this.wireframe=!1,this.wireframeLinewidth=1,this.fog=!1,this.lights=!1,this.clipping=!1,this.forceSinglePass=!0,this.extensions={clipCullDistance:!1,multiDraw:!1},this.defaultAttributeValues={color:[1,1,1],uv:[0,0],uv1:[0,0]},this.index0AttributeName=void 0,this.uniformsNeedUpdate=!1,this.glslVersion=null,t!==void 0&&this.setValues(t)}copy(t){return super.copy(t),this.fragmentShader=t.fragmentShader,this.vertexShader=t.vertexShader,this.uniforms=Yr(t.uniforms),this.uniformsGroups=m1(t.uniformsGroups),this.defines=Object.assign({},t.defines),this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.fog=t.fog,this.lights=t.lights,this.clipping=t.clipping,this.extensions=Object.assign({},t.extensions),this.glslVersion=t.glslVersion,this}toJSON(t){let e=super.toJSON(t);e.glslVersion=this.glslVersion,e.uniforms={};for(let s in this.uniforms){let o=this.uniforms[s].value;o&&o.isTexture?e.uniforms[s]={type:"t",value:o.toJSON(t).uuid}:o&&o.isColor?e.uniforms[s]={type:"c",value:o.getHex()}:o&&o.isVector2?e.uniforms[s]={type:"v2",value:o.toArray()}:o&&o.isVector3?e.uniforms[s]={type:"v3",value:o.toArray()}:o&&o.isVector4?e.uniforms[s]={type:"v4",value:o.toArray()}:o&&o.isMatrix3?e.uniforms[s]={type:"m3",value:o.toArray()}:o&&o.isMatrix4?e.uniforms[s]={type:"m4",value:o.toArray()}:e.uniforms[s]={value:o}}Object.keys(this.defines).length>0&&(e.defines=this.defines),e.vertexShader=this.vertexShader,e.fragmentShader=this.fragmentShader,e.lights=this.lights,e.clipping=this.clipping;let n={};for(let s in this.extensions)this.extensions[s]===!0&&(n[s]=!0);return Object.keys(n).length>0&&(e.extensions=n),e}},Or=class extends fn{constructor(){super(),this.isCamera=!0,this.type="Camera",this.matrixWorldInverse=new Ge,this.projectionMatrix=new Ge,this.projectionMatrixInverse=new Ge,this.coordinateSystem=ns}copy(t,e){return super.copy(t,e),this.matrixWorldInverse.copy(t.matrixWorldInverse),this.projectionMatrix.copy(t.projectionMatrix),this.projectionMatrixInverse.copy(t.projectionMatrixInverse),this.coordinateSystem=t.coordinateSystem,this}getWorldDirection(t){return super.getWorldDirection(t).negate()}updateMatrixWorld(t){super.updateMatrixWorld(t),this.matrixWorldInverse.copy(this.matrixWorld).invert()}updateWorldMatrix(t,e){super.updateWorldMatrix(t,e),this.matrixWorldInverse.copy(this.matrixWorld).invert()}clone(){return new this.constructor().copy(this)}},Js=new Q,$f=new gt,Kf=new gt,Fn=class extends Or{constructor(t=50,e=1,n=.1,s=2e3){super(),this.isPerspectiveCamera=!0,this.type="PerspectiveCamera",this.fov=t,this.zoom=1,this.near=n,this.far=s,this.focus=10,this.aspect=e,this.view=null,this.filmGauge=35,this.filmOffset=0,this.updateProjectionMatrix()}copy(t,e){return super.copy(t,e),this.fov=t.fov,this.zoom=t.zoom,this.near=t.near,this.far=t.far,this.focus=t.focus,this.aspect=t.aspect,this.view=t.view===null?null:Object.assign({},t.view),this.filmGauge=t.filmGauge,this.filmOffset=t.filmOffset,this}setFocalLength(t){let e=.5*this.getFilmHeight()/t;this.fov=No*2*Math.atan(e),this.updateProjectionMatrix()}getFocalLength(){let t=Math.tan(Ea*.5*this.fov);return .5*this.getFilmHeight()/t}getEffectiveFOV(){return No*2*Math.atan(Math.tan(Ea*.5*this.fov)/this.zoom)}getFilmWidth(){return this.filmGauge*Math.min(this.aspect,1)}getFilmHeight(){return this.filmGauge/Math.max(this.aspect,1)}getViewBounds(t,e,n){Js.set(-1,-1,.5).applyMatrix4(this.projectionMatrixInverse),e.set(Js.x,Js.y).multiplyScalar(-t/Js.z),Js.set(1,1,.5).applyMatrix4(this.projectionMatrixInverse),n.set(Js.x,Js.y).multiplyScalar(-t/Js.z)}getViewSize(t,e){return this.getViewBounds(t,$f,Kf),e.subVectors(Kf,$f)}setViewOffset(t,e,n,s,r,o){this.aspect=t/e,this.view===null&&(this.view={enabled:!0,fullWidth:1,fullHeight:1,offsetX:0,offsetY:0,width:1,height:1}),this.view.enabled=!0,this.view.fullWidth=t,this.view.fullHeight=e,this.view.offsetX=n,this.view.offsetY=s,this.view.width=r,this.view.height=o,this.updateProjectionMatrix()}clearViewOffset(){this.view!==null&&(this.view.enabled=!1),this.updateProjectionMatrix()}updateProjectionMatrix(){let t=this.near,e=t*Math.tan(Ea*.5*this.fov)/this.zoom,n=2*e,s=this.aspect*n,r=-.5*s,o=this.view;if(this.view!==null&&this.view.enabled){let l=o.fullWidth,c=o.fullHeight;r+=o.offsetX*s/l,e-=o.offsetY*n/c,s*=o.width/l,n*=o.height/c}let a=this.filmOffset;a!==0&&(r+=t*a/this.getFilmWidth()),this.projectionMatrix.makePerspective(r,r+s,e,e-n,t,this.far,this.coordinateSystem),this.projectionMatrixInverse.copy(this.projectionMatrix).invert()}toJSON(t){let e=super.toJSON(t);return e.object.fov=this.fov,e.object.zoom=this.zoom,e.object.near=this.near,e.object.far=this.far,e.object.focus=this.focus,e.object.aspect=this.aspect,this.view!==null&&(e.object.view=Object.assign({},this.view)),e.object.filmGauge=this.filmGauge,e.object.filmOffset=this.filmOffset,e}},Ao=-90,Ro=1,gc=class extends fn{constructor(t,e,n){super(),this.type="CubeCamera",this.renderTarget=n,this.coordinateSystem=null,this.activeMipmapLevel=0;let s=new Fn(Ao,Ro,t,e);s.layers=this.layers,this.add(s);let r=new Fn(Ao,Ro,t,e);r.layers=this.layers,this.add(r);let o=new Fn(Ao,Ro,t,e);o.layers=this.layers,this.add(o);let a=new Fn(Ao,Ro,t,e);a.layers=this.layers,this.add(a);let l=new Fn(Ao,Ro,t,e);l.layers=this.layers,this.add(l);let c=new Fn(Ao,Ro,t,e);c.layers=this.layers,this.add(c)}updateCoordinateSystem(){let t=this.coordinateSystem,e=this.children.concat(),[n,s,r,o,a,l]=e;for(let c of e)this.remove(c);if(t===ns)n.up.set(0,1,0),n.lookAt(1,0,0),s.up.set(0,1,0),s.lookAt(-1,0,0),r.up.set(0,0,-1),r.lookAt(0,1,0),o.up.set(0,0,1),o.lookAt(0,-1,0),a.up.set(0,1,0),a.lookAt(0,0,1),l.up.set(0,1,0),l.lookAt(0,0,-1);else if(t===Pa)n.up.set(0,-1,0),n.lookAt(-1,0,0),s.up.set(0,-1,0),s.lookAt(1,0,0),r.up.set(0,0,1),r.lookAt(0,1,0),o.up.set(0,0,-1),o.lookAt(0,-1,0),a.up.set(0,-1,0),a.lookAt(0,0,1),l.up.set(0,-1,0),l.lookAt(0,0,-1);else throw new Error("THREE.CubeCamera.updateCoordinateSystem(): Invalid coordinate system: "+t);for(let c of e)this.add(c),c.updateMatrixWorld()}update(t,e){this.parent===null&&this.updateMatrixWorld();let{renderTarget:n,activeMipmapLevel:s}=this;this.coordinateSystem!==t.coordinateSystem&&(this.coordinateSystem=t.coordinateSystem,this.updateCoordinateSystem());let[r,o,a,l,c,h]=this.children,u=t.getRenderTarget(),f=t.getActiveCubeFace(),p=t.getActiveMipmapLevel(),g=t.xr.enabled;t.xr.enabled=!1;let y=n.texture.generateMipmaps;n.texture.generateMipmaps=!1,t.setRenderTarget(n,0,s),t.render(e,r),t.setRenderTarget(n,1,s),t.render(e,o),t.setRenderTarget(n,2,s),t.render(e,a),t.setRenderTarget(n,3,s),t.render(e,l),t.setRenderTarget(n,4,s),t.render(e,c),n.texture.generateMipmaps=y,t.setRenderTarget(n,5,s),t.render(e,h),t.setRenderTarget(u,f,p),t.xr.enabled=g,n.texture.needsPMREMUpdate=!0}},Fa=class extends $n{constructor(t,e,n,s,r,o,a,l,c,h){t=t!==void 0?t:[],e=e!==void 0?e:Gr,super(t,e,n,s,r,o,a,l,c,h),this.isCubeTexture=!0,this.flipY=!1}get images(){return this.image}set images(t){this.image=t}},yc=class extends wi{constructor(t=1,e={}){super(t,t,e),this.isWebGLCubeRenderTarget=!0;let n={width:t,height:t,depth:1},s=[n,n,n,n,n,n];this.texture=new Fa(s,e.mapping,e.wrapS,e.wrapT,e.magFilter,e.minFilter,e.format,e.type,e.anisotropy,e.colorSpace),this.texture.isRenderTargetTexture=!0,this.texture.generateMipmaps=e.generateMipmaps!==void 0?e.generateMipmaps:!1,this.texture.minFilter=e.minFilter!==void 0?e.minFilter:zi}fromEquirectangularTexture(t,e){this.texture.type=e.type,this.texture.colorSpace=e.colorSpace,this.texture.generateMipmaps=e.generateMipmaps,this.texture.minFilter=e.minFilter,this.texture.magFilter=e.magFilter;let n={uniforms:{tEquirect:{value:null}},vertexShader:`

				varying vec3 vWorldDirection;

				vec3 transformDirection( in vec3 dir, in mat4 matrix ) {

					return normalize( ( matrix * vec4( dir, 0.0 ) ).xyz );

				}

				void main() {

					vWorldDirection = transformDirection( position, modelMatrix );

					#include <begin_vertex>
					#include <project_vertex>

				}
			`,fragmentShader:`

				uniform sampler2D tEquirect;

				varying vec3 vWorldDirection;

				#include <common>

				void main() {

					vec3 direction = normalize( vWorldDirection );

					vec2 sampleUV = equirectUv( direction );

					gl_FragColor = texture2D( tEquirect, sampleUV );

				}
			`},s=new ss(5,5,5),r=new Rn({name:"CubemapFromEquirect",uniforms:Yr(n.uniforms),vertexShader:n.vertexShader,fragmentShader:n.fragmentShader,side:On,blending:Is});r.uniforms.tEquirect.value=e;let o=new Yt(s,r),a=e.minFilter;return e.minFilter===os&&(e.minFilter=zi),new gc(1,10,this).update(t,o),e.minFilter=a,o.geometry.dispose(),o.material.dispose(),this}clear(t,e,n,s){let r=t.getRenderTarget();for(let o=0;o<6;o++)t.setRenderTarget(this,o),t.clear(e,n,s);t.setRenderTarget(r)}},on=class extends fn{constructor(){super(),this.isGroup=!0,this.type="Group"}},v1={type:"move"},Oo=class{constructor(){this._targetRay=null,this._grip=null,this._hand=null}getHandSpace(){return this._hand===null&&(this._hand=new on,this._hand.matrixAutoUpdate=!1,this._hand.visible=!1,this._hand.joints={},this._hand.inputState={pinching:!1}),this._hand}getTargetRaySpace(){return this._targetRay===null&&(this._targetRay=new on,this._targetRay.matrixAutoUpdate=!1,this._targetRay.visible=!1,this._targetRay.hasLinearVelocity=!1,this._targetRay.linearVelocity=new Q,this._targetRay.hasAngularVelocity=!1,this._targetRay.angularVelocity=new Q),this._targetRay}getGripSpace(){return this._grip===null&&(this._grip=new on,this._grip.matrixAutoUpdate=!1,this._grip.visible=!1,this._grip.hasLinearVelocity=!1,this._grip.linearVelocity=new Q,this._grip.hasAngularVelocity=!1,this._grip.angularVelocity=new Q),this._grip}dispatchEvent(t){return this._targetRay!==null&&this._targetRay.dispatchEvent(t),this._grip!==null&&this._grip.dispatchEvent(t),this._hand!==null&&this._hand.dispatchEvent(t),this}connect(t){if(t&&t.hand){let e=this._hand;if(e)for(let n of t.hand.values())this._getHandJoint(e,n)}return this.dispatchEvent({type:"connected",data:t}),this}disconnect(t){return this.dispatchEvent({type:"disconnected",data:t}),this._targetRay!==null&&(this._targetRay.visible=!1),this._grip!==null&&(this._grip.visible=!1),this._hand!==null&&(this._hand.visible=!1),this}update(t,e,n){let s=null,r=null,o=null,a=this._targetRay,l=this._grip,c=this._hand;if(t&&e.session.visibilityState!=="visible-blurred"){if(c&&t.hand){o=!0;for(let y of t.hand.values()){let m=e.getJointPose(y,n),d=this._getHandJoint(c,y);m!==null&&(d.matrix.fromArray(m.transform.matrix),d.matrix.decompose(d.position,d.rotation,d.scale),d.matrixWorldNeedsUpdate=!0,d.jointRadius=m.radius),d.visible=m!==null}let h=c.joints["index-finger-tip"],u=c.joints["thumb-tip"],f=h.position.distanceTo(u.position),p=.02,g=.005;c.inputState.pinching&&f>p+g?(c.inputState.pinching=!1,this.dispatchEvent({type:"pinchend",handedness:t.handedness,target:this})):!c.inputState.pinching&&f<=p-g&&(c.inputState.pinching=!0,this.dispatchEvent({type:"pinchstart",handedness:t.handedness,target:this}))}else l!==null&&t.gripSpace&&(r=e.getPose(t.gripSpace,n),r!==null&&(l.matrix.fromArray(r.transform.matrix),l.matrix.decompose(l.position,l.rotation,l.scale),l.matrixWorldNeedsUpdate=!0,r.linearVelocity?(l.hasLinearVelocity=!0,l.linearVelocity.copy(r.linearVelocity)):l.hasLinearVelocity=!1,r.angularVelocity?(l.hasAngularVelocity=!0,l.angularVelocity.copy(r.angularVelocity)):l.hasAngularVelocity=!1));a!==null&&(s=e.getPose(t.targetRaySpace,n),s===null&&r!==null&&(s=r),s!==null&&(a.matrix.fromArray(s.transform.matrix),a.matrix.decompose(a.position,a.rotation,a.scale),a.matrixWorldNeedsUpdate=!0,s.linearVelocity?(a.hasLinearVelocity=!0,a.linearVelocity.copy(s.linearVelocity)):a.hasLinearVelocity=!1,s.angularVelocity?(a.hasAngularVelocity=!0,a.angularVelocity.copy(s.angularVelocity)):a.hasAngularVelocity=!1,this.dispatchEvent(v1)))}return a!==null&&(a.visible=s!==null),l!==null&&(l.visible=r!==null),c!==null&&(c.visible=o!==null),this}_getHandJoint(t,e){if(t.joints[e.jointName]===void 0){let n=new on;n.matrixAutoUpdate=!1,n.visible=!1,t.joints[e.jointName]=n,t.add(n)}return t.joints[e.jointName]}};var Ps=class extends fn{constructor(){super(),this.isScene=!0,this.type="Scene",this.background=null,this.environment=null,this.fog=null,this.backgroundBlurriness=0,this.backgroundIntensity=1,this.backgroundRotation=new oi,this.environmentIntensity=1,this.environmentRotation=new oi,this.overrideMaterial=null,typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("observe",{detail:this}))}copy(t,e){return super.copy(t,e),t.background!==null&&(this.background=t.background.clone()),t.environment!==null&&(this.environment=t.environment.clone()),t.fog!==null&&(this.fog=t.fog.clone()),this.backgroundBlurriness=t.backgroundBlurriness,this.backgroundIntensity=t.backgroundIntensity,this.backgroundRotation.copy(t.backgroundRotation),this.environmentIntensity=t.environmentIntensity,this.environmentRotation.copy(t.environmentRotation),t.overrideMaterial!==null&&(this.overrideMaterial=t.overrideMaterial.clone()),this.matrixAutoUpdate=t.matrixAutoUpdate,this}toJSON(t){let e=super.toJSON(t);return this.fog!==null&&(e.object.fog=this.fog.toJSON()),this.backgroundBlurriness>0&&(e.object.backgroundBlurriness=this.backgroundBlurriness),this.backgroundIntensity!==1&&(e.object.backgroundIntensity=this.backgroundIntensity),e.object.backgroundRotation=this.backgroundRotation.toArray(),this.environmentIntensity!==1&&(e.object.environmentIntensity=this.environmentIntensity),e.object.environmentRotation=this.environmentRotation.toArray(),e}};var vc=class extends $n{constructor(t=null,e=1,n=1,s,r,o,a,l,c=si,h=si,u,f){super(null,o,a,l,c,h,s,r,u,f),this.isDataTexture=!0,this.image={data:t,width:e,height:n},this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1}};var Bo=class extends an{constructor(t,e,n,s=1){super(t,e,n),this.isInstancedBufferAttribute=!0,this.meshPerAttribute=s}copy(t){return super.copy(t),this.meshPerAttribute=t.meshPerAttribute,this}toJSON(){let t=super.toJSON();return t.meshPerAttribute=this.meshPerAttribute,t.isInstancedBufferAttribute=!0,t}},Co=new Ge,Jf=new Ge,nc=[],jf=new is,_1=new Ge,Ma=new Yt,ba=new nr,Oa=class extends Yt{constructor(t,e,n){super(t,e),this.isInstancedMesh=!0,this.instanceMatrix=new Bo(new Float32Array(n*16),16),this.instanceColor=null,this.morphTexture=null,this.count=n,this.boundingBox=null,this.boundingSphere=null;for(let s=0;s<n;s++)this.setMatrixAt(s,_1)}computeBoundingBox(){let t=this.geometry,e=this.count;this.boundingBox===null&&(this.boundingBox=new is),t.boundingBox===null&&t.computeBoundingBox(),this.boundingBox.makeEmpty();for(let n=0;n<e;n++)this.getMatrixAt(n,Co),jf.copy(t.boundingBox).applyMatrix4(Co),this.boundingBox.union(jf)}computeBoundingSphere(){let t=this.geometry,e=this.count;this.boundingSphere===null&&(this.boundingSphere=new nr),t.boundingSphere===null&&t.computeBoundingSphere(),this.boundingSphere.makeEmpty();for(let n=0;n<e;n++)this.getMatrixAt(n,Co),ba.copy(t.boundingSphere).applyMatrix4(Co),this.boundingSphere.union(ba)}copy(t,e){return super.copy(t,e),this.instanceMatrix.copy(t.instanceMatrix),t.morphTexture!==null&&(this.morphTexture=t.morphTexture.clone()),t.instanceColor!==null&&(this.instanceColor=t.instanceColor.clone()),this.count=t.count,t.boundingBox!==null&&(this.boundingBox=t.boundingBox.clone()),t.boundingSphere!==null&&(this.boundingSphere=t.boundingSphere.clone()),this}getColorAt(t,e){e.fromArray(this.instanceColor.array,t*3)}getMatrixAt(t,e){e.fromArray(this.instanceMatrix.array,t*16)}getMorphAt(t,e){let n=e.morphTargetInfluences,s=this.morphTexture.source.data.data,r=n.length+1,o=t*r+1;for(let a=0;a<n.length;a++)n[a]=s[o+a]}raycast(t,e){let n=this.matrixWorld,s=this.count;if(Ma.geometry=this.geometry,Ma.material=this.material,Ma.material!==void 0&&(this.boundingSphere===null&&this.computeBoundingSphere(),ba.copy(this.boundingSphere),ba.applyMatrix4(n),t.ray.intersectsSphere(ba)!==!1))for(let r=0;r<s;r++){this.getMatrixAt(r,Co),Jf.multiplyMatrices(n,Co),Ma.matrixWorld=Jf,Ma.raycast(t,nc);for(let o=0,a=nc.length;o<a;o++){let l=nc[o];l.instanceId=r,l.object=this,e.push(l)}nc.length=0}}setColorAt(t,e){this.instanceColor===null&&(this.instanceColor=new Bo(new Float32Array(this.instanceMatrix.count*3).fill(1),3)),e.toArray(this.instanceColor.array,t*3)}setMatrixAt(t,e){e.toArray(this.instanceMatrix.array,t*16)}setMorphAt(t,e){let n=e.morphTargetInfluences,s=n.length+1;this.morphTexture===null&&(this.morphTexture=new vc(new Float32Array(s*this.count),s,this.count,Zc,Gi));let r=this.morphTexture.source.data.data,o=0;for(let c=0;c<n.length;c++)o+=n[c];let a=this.geometry.morphTargetsRelative?1:1-o,l=s*t;r[l]=a,r.set(n,l+1)}updateMorphTargets(){}dispose(){this.dispatchEvent({type:"dispose"}),this.morphTexture!==null&&(this.morphTexture.dispose(),this.morphTexture=null)}},kh=new Q,x1=new Q,M1=new ae,es=class{constructor(t=new Q(1,0,0),e=0){this.isPlane=!0,this.normal=t,this.constant=e}set(t,e){return this.normal.copy(t),this.constant=e,this}setComponents(t,e,n,s){return this.normal.set(t,e,n),this.constant=s,this}setFromNormalAndCoplanarPoint(t,e){return this.normal.copy(t),this.constant=-e.dot(this.normal),this}setFromCoplanarPoints(t,e,n){let s=kh.subVectors(n,e).cross(x1.subVectors(t,e)).normalize();return this.setFromNormalAndCoplanarPoint(s,t),this}copy(t){return this.normal.copy(t.normal),this.constant=t.constant,this}normalize(){let t=1/this.normal.length();return this.normal.multiplyScalar(t),this.constant*=t,this}negate(){return this.constant*=-1,this.normal.negate(),this}distanceToPoint(t){return this.normal.dot(t)+this.constant}distanceToSphere(t){return this.distanceToPoint(t.center)-t.radius}projectPoint(t,e){return e.copy(t).addScaledVector(this.normal,-this.distanceToPoint(t))}intersectLine(t,e){let n=t.delta(kh),s=this.normal.dot(n);if(s===0)return this.distanceToPoint(t.start)===0?e.copy(t.start):null;let r=-(t.start.dot(this.normal)+this.constant)/s;return r<0||r>1?null:e.copy(t.start).addScaledVector(n,r)}intersectsLine(t){let e=this.distanceToPoint(t.start),n=this.distanceToPoint(t.end);return e<0&&n>0||n<0&&e>0}intersectsBox(t){return t.intersectsPlane(this)}intersectsSphere(t){return t.intersectsPlane(this)}coplanarPoint(t){return t.copy(this.normal).multiplyScalar(-this.constant)}applyMatrix4(t,e){let n=e||M1.getNormalMatrix(t),s=this.coplanarPoint(kh).applyMatrix4(t),r=this.normal.applyMatrix3(n).normalize();return this.constant=-s.dot(r),this}translate(t){return this.constant-=t.dot(this.normal),this}equals(t){return t.normal.equals(this.normal)&&t.constant===this.constant}clone(){return new this.constructor().copy(this)}},Ir=new nr,ic=new Q,ko=class{constructor(t=new es,e=new es,n=new es,s=new es,r=new es,o=new es){this.planes=[t,e,n,s,r,o]}set(t,e,n,s,r,o){let a=this.planes;return a[0].copy(t),a[1].copy(e),a[2].copy(n),a[3].copy(s),a[4].copy(r),a[5].copy(o),this}copy(t){let e=this.planes;for(let n=0;n<6;n++)e[n].copy(t.planes[n]);return this}setFromProjectionMatrix(t,e=ns){let n=this.planes,s=t.elements,r=s[0],o=s[1],a=s[2],l=s[3],c=s[4],h=s[5],u=s[6],f=s[7],p=s[8],g=s[9],y=s[10],m=s[11],d=s[12],R=s[13],_=s[14],M=s[15];if(n[0].setComponents(l-r,f-c,m-p,M-d).normalize(),n[1].setComponents(l+r,f+c,m+p,M+d).normalize(),n[2].setComponents(l+o,f+h,m+g,M+R).normalize(),n[3].setComponents(l-o,f-h,m-g,M-R).normalize(),n[4].setComponents(l-a,f-u,m-y,M-_).normalize(),e===ns)n[5].setComponents(l+a,f+u,m+y,M+_).normalize();else if(e===Pa)n[5].setComponents(a,u,y,_).normalize();else throw new Error("THREE.Frustum.setFromProjectionMatrix(): Invalid coordinate system: "+e);return this}intersectsObject(t){if(t.boundingSphere!==void 0)t.boundingSphere===null&&t.computeBoundingSphere(),Ir.copy(t.boundingSphere).applyMatrix4(t.matrixWorld);else{let e=t.geometry;e.boundingSphere===null&&e.computeBoundingSphere(),Ir.copy(e.boundingSphere).applyMatrix4(t.matrixWorld)}return this.intersectsSphere(Ir)}intersectsSprite(t){return Ir.center.set(0,0,0),Ir.radius=.7071067811865476,Ir.applyMatrix4(t.matrixWorld),this.intersectsSphere(Ir)}intersectsSphere(t){let e=this.planes,n=t.center,s=-t.radius;for(let r=0;r<6;r++)if(e[r].distanceToPoint(n)<s)return!1;return!0}intersectsBox(t){let e=this.planes;for(let n=0;n<6;n++){let s=e[n];if(ic.x=s.normal.x>0?t.max.x:t.min.x,ic.y=s.normal.y>0?t.max.y:t.min.y,ic.z=s.normal.z>0?t.max.z:t.min.z,s.distanceToPoint(ic)<0)return!1}return!0}containsPoint(t){let e=this.planes;for(let n=0;n<6;n++)if(e[n].distanceToPoint(t)<0)return!1;return!0}clone(){return new this.constructor().copy(this)}};var gi=class extends $n{constructor(t,e,n,s,r,o,a,l,c){super(t,e,n,s,r,o,a,l,c),this.isCanvasTexture=!0,this.needsUpdate=!0}},Ba=class extends $n{constructor(t,e,n,s,r,o,a,l,c,h=Dr){if(h!==Dr&&h!==Ur)throw new Error("DepthTexture format must be either THREE.DepthFormat or THREE.DepthStencilFormat");n===void 0&&h===Dr&&(n=ar),n===void 0&&h===Ur&&(n=Xr),super(null,s,r,o,a,l,h,n,c),this.isDepthTexture=!0,this.image={width:t,height:e},this.magFilter=a!==void 0?a:si,this.minFilter=l!==void 0?l:si,this.flipY=!1,this.generateMipmaps=!1,this.compareFunction=null}copy(t){return super.copy(t),this.source=new Uo(Object.assign({},t.image)),this.compareFunction=t.compareFunction,this}toJSON(t){let e=super.toJSON(t);return this.compareFunction!==null&&(e.compareFunction=this.compareFunction),e}},yi=class{constructor(){this.type="Curve",this.arcLengthDivisions=200,this.needsUpdate=!1,this.cacheArcLengths=null}getPoint(){console.warn("THREE.Curve: .getPoint() not implemented.")}getPointAt(t,e){let n=this.getUtoTmapping(t);return this.getPoint(n,e)}getPoints(t=5){let e=[];for(let n=0;n<=t;n++)e.push(this.getPoint(n/t));return e}getSpacedPoints(t=5){let e=[];for(let n=0;n<=t;n++)e.push(this.getPointAt(n/t));return e}getLength(){let t=this.getLengths();return t[t.length-1]}getLengths(t=this.arcLengthDivisions){if(this.cacheArcLengths&&this.cacheArcLengths.length===t+1&&!this.needsUpdate)return this.cacheArcLengths;this.needsUpdate=!1;let e=[],n,s=this.getPoint(0),r=0;e.push(0);for(let o=1;o<=t;o++)n=this.getPoint(o/t),r+=n.distanceTo(s),e.push(r),s=n;return this.cacheArcLengths=e,e}updateArcLengths(){this.needsUpdate=!0,this.getLengths()}getUtoTmapping(t,e=null){let n=this.getLengths(),s=0,r=n.length,o;e?o=e:o=t*n[r-1];let a=0,l=r-1,c;for(;a<=l;)if(s=Math.floor(a+(l-a)/2),c=n[s]-o,c<0)a=s+1;else if(c>0)l=s-1;else{l=s;break}if(s=l,n[s]===o)return s/(r-1);let h=n[s],f=n[s+1]-h,p=(o-h)/f;return(s+p)/(r-1)}getTangent(t,e){let s=t-1e-4,r=t+1e-4;s<0&&(s=0),r>1&&(r=1);let o=this.getPoint(s),a=this.getPoint(r),l=e||(o.isVector2?new gt:new Q);return l.copy(a).sub(o).normalize(),l}getTangentAt(t,e){let n=this.getUtoTmapping(t);return this.getTangent(n,e)}computeFrenetFrames(t,e=!1){let n=new Q,s=[],r=[],o=[],a=new Q,l=new Ge;for(let p=0;p<=t;p++){let g=p/t;s[p]=this.getTangentAt(g,new Q)}r[0]=new Q,o[0]=new Q;let c=Number.MAX_VALUE,h=Math.abs(s[0].x),u=Math.abs(s[0].y),f=Math.abs(s[0].z);h<=c&&(c=h,n.set(1,0,0)),u<=c&&(c=u,n.set(0,1,0)),f<=c&&n.set(0,0,1),a.crossVectors(s[0],n).normalize(),r[0].crossVectors(s[0],a),o[0].crossVectors(s[0],r[0]);for(let p=1;p<=t;p++){if(r[p]=r[p-1].clone(),o[p]=o[p-1].clone(),a.crossVectors(s[p-1],s[p]),a.length()>Number.EPSILON){a.normalize();let g=Math.acos(xe(s[p-1].dot(s[p]),-1,1));r[p].applyMatrix4(l.makeRotationAxis(a,g))}o[p].crossVectors(s[p],r[p])}if(e===!0){let p=Math.acos(xe(r[0].dot(r[t]),-1,1));p/=t,s[0].dot(a.crossVectors(r[0],r[t]))>0&&(p=-p);for(let g=1;g<=t;g++)r[g].applyMatrix4(l.makeRotationAxis(s[g],p*g)),o[g].crossVectors(s[g],r[g])}return{tangents:s,normals:r,binormals:o}}clone(){return new this.constructor().copy(this)}copy(t){return this.arcLengthDivisions=t.arcLengthDivisions,this}toJSON(){let t={metadata:{version:4.6,type:"Curve",generator:"Curve.toJSON"}};return t.arcLengthDivisions=this.arcLengthDivisions,t.type=this.type,t}fromJSON(t){return this.arcLengthDivisions=t.arcLengthDivisions,this}},Ho=class extends yi{constructor(t=0,e=0,n=1,s=1,r=0,o=Math.PI*2,a=!1,l=0){super(),this.isEllipseCurve=!0,this.type="EllipseCurve",this.aX=t,this.aY=e,this.xRadius=n,this.yRadius=s,this.aStartAngle=r,this.aEndAngle=o,this.aClockwise=a,this.aRotation=l}getPoint(t,e=new gt){let n=e,s=Math.PI*2,r=this.aEndAngle-this.aStartAngle,o=Math.abs(r)<Number.EPSILON;for(;r<0;)r+=s;for(;r>s;)r-=s;r<Number.EPSILON&&(o?r=0:r=s),this.aClockwise===!0&&!o&&(r===s?r=-s:r=r-s);let a=this.aStartAngle+t*r,l=this.aX+this.xRadius*Math.cos(a),c=this.aY+this.yRadius*Math.sin(a);if(this.aRotation!==0){let h=Math.cos(this.aRotation),u=Math.sin(this.aRotation),f=l-this.aX,p=c-this.aY;l=f*h-p*u+this.aX,c=f*u+p*h+this.aY}return n.set(l,c)}copy(t){return super.copy(t),this.aX=t.aX,this.aY=t.aY,this.xRadius=t.xRadius,this.yRadius=t.yRadius,this.aStartAngle=t.aStartAngle,this.aEndAngle=t.aEndAngle,this.aClockwise=t.aClockwise,this.aRotation=t.aRotation,this}toJSON(){let t=super.toJSON();return t.aX=this.aX,t.aY=this.aY,t.xRadius=this.xRadius,t.yRadius=this.yRadius,t.aStartAngle=this.aStartAngle,t.aEndAngle=this.aEndAngle,t.aClockwise=this.aClockwise,t.aRotation=this.aRotation,t}fromJSON(t){return super.fromJSON(t),this.aX=t.aX,this.aY=t.aY,this.xRadius=t.xRadius,this.yRadius=t.yRadius,this.aStartAngle=t.aStartAngle,this.aEndAngle=t.aEndAngle,this.aClockwise=t.aClockwise,this.aRotation=t.aRotation,this}},_c=class extends Ho{constructor(t,e,n,s,r,o){super(t,e,n,n,s,r,o),this.isArcCurve=!0,this.type="ArcCurve"}};function Au(){let i=0,t=0,e=0,n=0;function s(r,o,a,l){i=r,t=a,e=-3*r+3*o-2*a-l,n=2*r-2*o+a+l}return{initCatmullRom:function(r,o,a,l,c){s(o,a,c*(a-r),c*(l-o))},initNonuniformCatmullRom:function(r,o,a,l,c,h,u){let f=(o-r)/c-(a-r)/(c+h)+(a-o)/h,p=(a-o)/h-(l-o)/(h+u)+(l-a)/u;f*=h,p*=h,s(o,a,f,p)},calc:function(r){let o=r*r,a=o*r;return i+t*r+e*o+n*a}}}var sc=new Q,Hh=new Au,zh=new Au,Vh=new Au,zo=class extends yi{constructor(t=[],e=!1,n="centripetal",s=.5){super(),this.isCatmullRomCurve3=!0,this.type="CatmullRomCurve3",this.points=t,this.closed=e,this.curveType=n,this.tension=s}getPoint(t,e=new Q){let n=e,s=this.points,r=s.length,o=(r-(this.closed?0:1))*t,a=Math.floor(o),l=o-a;this.closed?a+=a>0?0:(Math.floor(Math.abs(a)/r)+1)*r:l===0&&a===r-1&&(a=r-2,l=1);let c,h;this.closed||a>0?c=s[(a-1)%r]:(sc.subVectors(s[0],s[1]).add(s[0]),c=sc);let u=s[a%r],f=s[(a+1)%r];if(this.closed||a+2<r?h=s[(a+2)%r]:(sc.subVectors(s[r-1],s[r-2]).add(s[r-1]),h=sc),this.curveType==="centripetal"||this.curveType==="chordal"){let p=this.curveType==="chordal"?.5:.25,g=Math.pow(c.distanceToSquared(u),p),y=Math.pow(u.distanceToSquared(f),p),m=Math.pow(f.distanceToSquared(h),p);y<1e-4&&(y=1),g<1e-4&&(g=y),m<1e-4&&(m=y),Hh.initNonuniformCatmullRom(c.x,u.x,f.x,h.x,g,y,m),zh.initNonuniformCatmullRom(c.y,u.y,f.y,h.y,g,y,m),Vh.initNonuniformCatmullRom(c.z,u.z,f.z,h.z,g,y,m)}else this.curveType==="catmullrom"&&(Hh.initCatmullRom(c.x,u.x,f.x,h.x,this.tension),zh.initCatmullRom(c.y,u.y,f.y,h.y,this.tension),Vh.initCatmullRom(c.z,u.z,f.z,h.z,this.tension));return n.set(Hh.calc(l),zh.calc(l),Vh.calc(l)),n}copy(t){super.copy(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(s.clone())}return this.closed=t.closed,this.curveType=t.curveType,this.tension=t.tension,this}toJSON(){let t=super.toJSON();t.points=[];for(let e=0,n=this.points.length;e<n;e++){let s=this.points[e];t.points.push(s.toArray())}return t.closed=this.closed,t.curveType=this.curveType,t.tension=this.tension,t}fromJSON(t){super.fromJSON(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(new Q().fromArray(s))}return this.closed=t.closed,this.curveType=t.curveType,this.tension=t.tension,this}};function td(i,t,e,n,s){let r=(n-t)*.5,o=(s-e)*.5,a=i*i,l=i*a;return(2*e-2*n+r+o)*l+(-3*e+3*n-2*r-o)*a+r*i+e}function b1(i,t){let e=1-i;return e*e*t}function S1(i,t){return 2*(1-i)*i*t}function E1(i,t){return i*i*t}function Ta(i,t,e,n){return b1(i,t)+S1(i,e)+E1(i,n)}function w1(i,t){let e=1-i;return e*e*e*t}function T1(i,t){let e=1-i;return 3*e*e*i*t}function A1(i,t){return 3*(1-i)*i*i*t}function R1(i,t){return i*i*i*t}function Aa(i,t,e,n,s){return w1(i,t)+T1(i,e)+A1(i,n)+R1(i,s)}var ka=class extends yi{constructor(t=new gt,e=new gt,n=new gt,s=new gt){super(),this.isCubicBezierCurve=!0,this.type="CubicBezierCurve",this.v0=t,this.v1=e,this.v2=n,this.v3=s}getPoint(t,e=new gt){let n=e,s=this.v0,r=this.v1,o=this.v2,a=this.v3;return n.set(Aa(t,s.x,r.x,o.x,a.x),Aa(t,s.y,r.y,o.y,a.y)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this.v3.copy(t.v3),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t.v3=this.v3.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this.v3.fromArray(t.v3),this}},xc=class extends yi{constructor(t=new Q,e=new Q,n=new Q,s=new Q){super(),this.isCubicBezierCurve3=!0,this.type="CubicBezierCurve3",this.v0=t,this.v1=e,this.v2=n,this.v3=s}getPoint(t,e=new Q){let n=e,s=this.v0,r=this.v1,o=this.v2,a=this.v3;return n.set(Aa(t,s.x,r.x,o.x,a.x),Aa(t,s.y,r.y,o.y,a.y),Aa(t,s.z,r.z,o.z,a.z)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this.v3.copy(t.v3),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t.v3=this.v3.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this.v3.fromArray(t.v3),this}},Ha=class extends yi{constructor(t=new gt,e=new gt){super(),this.isLineCurve=!0,this.type="LineCurve",this.v1=t,this.v2=e}getPoint(t,e=new gt){let n=e;return t===1?n.copy(this.v2):(n.copy(this.v2).sub(this.v1),n.multiplyScalar(t).add(this.v1)),n}getPointAt(t,e){return this.getPoint(t,e)}getTangent(t,e=new gt){return e.subVectors(this.v2,this.v1).normalize()}getTangentAt(t,e){return this.getTangent(t,e)}copy(t){return super.copy(t),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Mc=class extends yi{constructor(t=new Q,e=new Q){super(),this.isLineCurve3=!0,this.type="LineCurve3",this.v1=t,this.v2=e}getPoint(t,e=new Q){let n=e;return t===1?n.copy(this.v2):(n.copy(this.v2).sub(this.v1),n.multiplyScalar(t).add(this.v1)),n}getPointAt(t,e){return this.getPoint(t,e)}getTangent(t,e=new Q){return e.subVectors(this.v2,this.v1).normalize()}getTangentAt(t,e){return this.getTangent(t,e)}copy(t){return super.copy(t),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},za=class extends yi{constructor(t=new gt,e=new gt,n=new gt){super(),this.isQuadraticBezierCurve=!0,this.type="QuadraticBezierCurve",this.v0=t,this.v1=e,this.v2=n}getPoint(t,e=new gt){let n=e,s=this.v0,r=this.v1,o=this.v2;return n.set(Ta(t,s.x,r.x,o.x),Ta(t,s.y,r.y,o.y)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Va=class extends yi{constructor(t=new Q,e=new Q,n=new Q){super(),this.isQuadraticBezierCurve3=!0,this.type="QuadraticBezierCurve3",this.v0=t,this.v1=e,this.v2=n}getPoint(t,e=new Q){let n=e,s=this.v0,r=this.v1,o=this.v2;return n.set(Ta(t,s.x,r.x,o.x),Ta(t,s.y,r.y,o.y),Ta(t,s.z,r.z,o.z)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Qa=class extends yi{constructor(t=[]){super(),this.isSplineCurve=!0,this.type="SplineCurve",this.points=t}getPoint(t,e=new gt){let n=e,s=this.points,r=(s.length-1)*t,o=Math.floor(r),a=r-o,l=s[o===0?o:o-1],c=s[o],h=s[o>s.length-2?s.length-1:o+1],u=s[o>s.length-3?s.length-1:o+2];return n.set(td(a,l.x,c.x,h.x,u.x),td(a,l.y,c.y,h.y,u.y)),n}copy(t){super.copy(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(s.clone())}return this}toJSON(){let t=super.toJSON();t.points=[];for(let e=0,n=this.points.length;e<n;e++){let s=this.points[e];t.points.push(s.toArray())}return t}fromJSON(t){super.fromJSON(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(new gt().fromArray(s))}return this}},bc=Object.freeze({__proto__:null,ArcCurve:_c,CatmullRomCurve3:zo,CubicBezierCurve:ka,CubicBezierCurve3:xc,EllipseCurve:Ho,LineCurve:Ha,LineCurve3:Mc,QuadraticBezierCurve:za,QuadraticBezierCurve3:Va,SplineCurve:Qa}),Sc=class extends yi{constructor(){super(),this.type="CurvePath",this.curves=[],this.autoClose=!1}add(t){this.curves.push(t)}closePath(){let t=this.curves[0].getPoint(0),e=this.curves[this.curves.length-1].getPoint(1);if(!t.equals(e)){let n=t.isVector2===!0?"LineCurve":"LineCurve3";this.curves.push(new bc[n](e,t))}return this}getPoint(t,e){let n=t*this.getLength(),s=this.getCurveLengths(),r=0;for(;r<s.length;){if(s[r]>=n){let o=s[r]-n,a=this.curves[r],l=a.getLength(),c=l===0?0:1-o/l;return a.getPointAt(c,e)}r++}return null}getLength(){let t=this.getCurveLengths();return t[t.length-1]}updateArcLengths(){this.needsUpdate=!0,this.cacheLengths=null,this.getCurveLengths()}getCurveLengths(){if(this.cacheLengths&&this.cacheLengths.length===this.curves.length)return this.cacheLengths;let t=[],e=0;for(let n=0,s=this.curves.length;n<s;n++)e+=this.curves[n].getLength(),t.push(e);return this.cacheLengths=t,t}getSpacedPoints(t=40){let e=[];for(let n=0;n<=t;n++)e.push(this.getPoint(n/t));return this.autoClose&&e.push(e[0]),e}getPoints(t=12){let e=[],n;for(let s=0,r=this.curves;s<r.length;s++){let o=r[s],a=o.isEllipseCurve?t*2:o.isLineCurve||o.isLineCurve3?1:o.isSplineCurve?t*o.points.length:t,l=o.getPoints(a);for(let c=0;c<l.length;c++){let h=l[c];n&&n.equals(h)||(e.push(h),n=h)}}return this.autoClose&&e.length>1&&!e[e.length-1].equals(e[0])&&e.push(e[0]),e}copy(t){super.copy(t),this.curves=[];for(let e=0,n=t.curves.length;e<n;e++){let s=t.curves[e];this.curves.push(s.clone())}return this.autoClose=t.autoClose,this}toJSON(){let t=super.toJSON();t.autoClose=this.autoClose,t.curves=[];for(let e=0,n=this.curves.length;e<n;e++){let s=this.curves[e];t.curves.push(s.toJSON())}return t}fromJSON(t){super.fromJSON(t),this.autoClose=t.autoClose,this.curves=[];for(let e=0,n=t.curves.length;e<n;e++){let s=t.curves[e];this.curves.push(new bc[s.type]().fromJSON(s))}return this}},vi=class extends Sc{constructor(t){super(),this.type="Path",this.currentPoint=new gt,t&&this.setFromPoints(t)}setFromPoints(t){this.moveTo(t[0].x,t[0].y);for(let e=1,n=t.length;e<n;e++)this.lineTo(t[e].x,t[e].y);return this}moveTo(t,e){return this.currentPoint.set(t,e),this}lineTo(t,e){let n=new Ha(this.currentPoint.clone(),new gt(t,e));return this.curves.push(n),this.currentPoint.set(t,e),this}quadraticCurveTo(t,e,n,s){let r=new za(this.currentPoint.clone(),new gt(t,e),new gt(n,s));return this.curves.push(r),this.currentPoint.set(n,s),this}bezierCurveTo(t,e,n,s,r,o){let a=new ka(this.currentPoint.clone(),new gt(t,e),new gt(n,s),new gt(r,o));return this.curves.push(a),this.currentPoint.set(r,o),this}splineThru(t){let e=[this.currentPoint.clone()].concat(t),n=new Qa(e);return this.curves.push(n),this.currentPoint.copy(t[t.length-1]),this}arc(t,e,n,s,r,o){let a=this.currentPoint.x,l=this.currentPoint.y;return this.absarc(t+a,e+l,n,s,r,o),this}absarc(t,e,n,s,r,o){return this.absellipse(t,e,n,n,s,r,o),this}ellipse(t,e,n,s,r,o,a,l){let c=this.currentPoint.x,h=this.currentPoint.y;return this.absellipse(t+c,e+h,n,s,r,o,a,l),this}absellipse(t,e,n,s,r,o,a,l){let c=new Ho(t,e,n,s,r,o,a,l);if(this.curves.length>0){let u=c.getPoint(0);u.equals(this.currentPoint)||this.lineTo(u.x,u.y)}this.curves.push(c);let h=c.getPoint(1);return this.currentPoint.copy(h),this}copy(t){return super.copy(t),this.currentPoint.copy(t.currentPoint),this}toJSON(){let t=super.toJSON();return t.currentPoint=this.currentPoint.toArray(),t}fromJSON(t){return super.fromJSON(t),this.currentPoint.fromArray(t.currentPoint),this}};var Ga=class i extends nn{constructor(t=1,e=32,n=0,s=Math.PI*2){super(),this.type="CircleGeometry",this.parameters={radius:t,segments:e,thetaStart:n,thetaLength:s},e=Math.max(3,e);let r=[],o=[],a=[],l=[],c=new Q,h=new gt;o.push(0,0,0),a.push(0,0,1),l.push(.5,.5);for(let u=0,f=3;u<=e;u++,f+=3){let p=n+u/e*s;c.x=t*Math.cos(p),c.y=t*Math.sin(p),o.push(c.x,c.y,c.z),a.push(0,0,1),h.x=(o[f]/t+1)/2,h.y=(o[f+1]/t+1)/2,l.push(h.x,h.y)}for(let u=1;u<=e;u++)r.push(u,u+1,0);this.setIndex(r),this.setAttribute("position",new Qe(o,3)),this.setAttribute("normal",new Qe(a,3)),this.setAttribute("uv",new Qe(l,2))}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.radius,t.segments,t.thetaStart,t.thetaLength)}},Vo=class i extends nn{constructor(t=1,e=1,n=1,s=32,r=1,o=!1,a=0,l=Math.PI*2){super(),this.type="CylinderGeometry",this.parameters={radiusTop:t,radiusBottom:e,height:n,radialSegments:s,heightSegments:r,openEnded:o,thetaStart:a,thetaLength:l};let c=this;s=Math.floor(s),r=Math.floor(r);let h=[],u=[],f=[],p=[],g=0,y=[],m=n/2,d=0;R(),o===!1&&(t>0&&_(!0),e>0&&_(!1)),this.setIndex(h),this.setAttribute("position",new Qe(u,3)),this.setAttribute("normal",new Qe(f,3)),this.setAttribute("uv",new Qe(p,2));function R(){let M=new Q,C=new Q,A=0,w=(e-t)/n;for(let L=0;L<=r;L++){let v=[],x=L/r,U=x*(e-t)+t;for(let z=0;z<=s;z++){let Z=z/s,$=Z*l+a,at=Math.sin($),J=Math.cos($);C.x=U*at,C.y=-x*n+m,C.z=U*J,u.push(C.x,C.y,C.z),M.set(at,w,J).normalize(),f.push(M.x,M.y,M.z),p.push(Z,1-x),v.push(g++)}y.push(v)}for(let L=0;L<s;L++)for(let v=0;v<r;v++){let x=y[v][L],U=y[v+1][L],z=y[v+1][L+1],Z=y[v][L+1];(t>0||v!==0)&&(h.push(x,U,Z),A+=3),(e>0||v!==r-1)&&(h.push(U,z,Z),A+=3)}c.addGroup(d,A,0),d+=A}function _(M){let C=g,A=new gt,w=new Q,L=0,v=M===!0?t:e,x=M===!0?1:-1;for(let z=1;z<=s;z++)u.push(0,m*x,0),f.push(0,x,0),p.push(.5,.5),g++;let U=g;for(let z=0;z<=s;z++){let $=z/s*l+a,at=Math.cos($),J=Math.sin($);w.x=v*J,w.y=m*x,w.z=v*at,u.push(w.x,w.y,w.z),f.push(0,x,0),A.x=at*.5+.5,A.y=J*.5*x+.5,p.push(A.x,A.y),g++}for(let z=0;z<s;z++){let Z=C+z,$=U+z;M===!0?h.push($,$+1,Z):h.push($+1,$,Z),L+=3}c.addGroup(d,L,M===!0?1:2),d+=L}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.radiusTop,t.radiusBottom,t.height,t.radialSegments,t.heightSegments,t.openEnded,t.thetaStart,t.thetaLength)}};var Zn=class extends vi{constructor(t){super(t),this.uuid=qr(),this.type="Shape",this.holes=[]}getPointsHoles(t){let e=[];for(let n=0,s=this.holes.length;n<s;n++)e[n]=this.holes[n].getPoints(t);return e}extractPoints(t){return{shape:this.getPoints(t),holes:this.getPointsHoles(t)}}copy(t){super.copy(t),this.holes=[];for(let e=0,n=t.holes.length;e<n;e++){let s=t.holes[e];this.holes.push(s.clone())}return this}toJSON(){let t=super.toJSON();t.uuid=this.uuid,t.holes=[];for(let e=0,n=this.holes.length;e<n;e++){let s=this.holes[e];t.holes.push(s.toJSON())}return t}fromJSON(t){super.fromJSON(t),this.uuid=t.uuid,this.holes=[];for(let e=0,n=t.holes.length;e<n;e++){let s=t.holes[e];this.holes.push(new vi().fromJSON(s))}return this}},$h=class{static triangulate(t,e,n=2){let s=e&&e.length,r=s?e[0]*n:t.length,o=ip(t,0,r,n,!0),a=[];if(!o||o.next===o.prev)return a;let l,c,h,u,f,p,g;if(s&&(o=D1(t,e,o,n)),t.length>80*n){l=h=t[0],c=u=t[1];for(let y=n;y<r;y+=n)f=t[y],p=t[y+1],f<l&&(l=f),p<c&&(c=p),f>h&&(h=f),p>u&&(u=p);g=Math.max(h-l,u-c),g=g!==0?32767/g:0}return Wa(o,a,n,l,c,g,0),a}};function ip(i,t,e,n,s){let r,o;if(s===G1(i,t,e,n)>0)for(r=t;r<e;r+=n)o=ed(r,i[r],i[r+1],o);else for(r=e-n;r>=t;r-=n)o=ed(r,i[r],i[r+1],o);return o&&w0(o,o.next)&&(qa(o),o=o.next),o}function Br(i,t){if(!i)return i;t||(t=i);let e=i,n;do if(n=!1,!e.steiner&&(w0(e,e.next)||tn(e.prev,e,e.next)===0)){if(qa(e),e=t=e.prev,e===e.next)break;n=!0}else e=e.next;while(n||e!==t);return t}function Wa(i,t,e,n,s,r,o){if(!i)return;!o&&r&&B1(i,n,s,r);let a=i,l,c;for(;i.prev!==i.next;){if(l=i.prev,c=i.next,r?P1(i,n,s,r):C1(i)){t.push(l.i/e|0),t.push(i.i/e|0),t.push(c.i/e|0),qa(i),i=c.next,a=c.next;continue}if(i=c,i===a){o?o===1?(i=I1(Br(i),t,e),Wa(i,t,e,n,s,r,2)):o===2&&L1(i,t,e,n,s,r):Wa(Br(i),t,e,n,s,r,1);break}}}function C1(i){let t=i.prev,e=i,n=i.next;if(tn(t,e,n)>=0)return!1;let s=t.x,r=e.x,o=n.x,a=t.y,l=e.y,c=n.y,h=s<r?s<o?s:o:r<o?r:o,u=a<l?a<c?a:c:l<c?l:c,f=s>r?s>o?s:o:r>o?r:o,p=a>l?a>c?a:c:l>c?l:c,g=n.next;for(;g!==t;){if(g.x>=h&&g.x<=f&&g.y>=u&&g.y<=p&&Io(s,a,r,l,o,c,g.x,g.y)&&tn(g.prev,g,g.next)>=0)return!1;g=g.next}return!0}function P1(i,t,e,n){let s=i.prev,r=i,o=i.next;if(tn(s,r,o)>=0)return!1;let a=s.x,l=r.x,c=o.x,h=s.y,u=r.y,f=o.y,p=a<l?a<c?a:c:l<c?l:c,g=h<u?h<f?h:f:u<f?u:f,y=a>l?a>c?a:c:l>c?l:c,m=h>u?h>f?h:f:u>f?u:f,d=Kh(p,g,t,e,n),R=Kh(y,m,t,e,n),_=i.prevZ,M=i.nextZ;for(;_&&_.z>=d&&M&&M.z<=R;){if(_.x>=p&&_.x<=y&&_.y>=g&&_.y<=m&&_!==s&&_!==o&&Io(a,h,l,u,c,f,_.x,_.y)&&tn(_.prev,_,_.next)>=0||(_=_.prevZ,M.x>=p&&M.x<=y&&M.y>=g&&M.y<=m&&M!==s&&M!==o&&Io(a,h,l,u,c,f,M.x,M.y)&&tn(M.prev,M,M.next)>=0))return!1;M=M.nextZ}for(;_&&_.z>=d;){if(_.x>=p&&_.x<=y&&_.y>=g&&_.y<=m&&_!==s&&_!==o&&Io(a,h,l,u,c,f,_.x,_.y)&&tn(_.prev,_,_.next)>=0)return!1;_=_.prevZ}for(;M&&M.z<=R;){if(M.x>=p&&M.x<=y&&M.y>=g&&M.y<=m&&M!==s&&M!==o&&Io(a,h,l,u,c,f,M.x,M.y)&&tn(M.prev,M,M.next)>=0)return!1;M=M.nextZ}return!0}function I1(i,t,e){let n=i;do{let s=n.prev,r=n.next.next;!w0(s,r)&&sp(s,n,n.next,r)&&Xa(s,r)&&Xa(r,s)&&(t.push(s.i/e|0),t.push(n.i/e|0),t.push(r.i/e|0),qa(n),qa(n.next),n=i=r),n=n.next}while(n!==i);return Br(n)}function L1(i,t,e,n,s,r){let o=i;do{let a=o.next.next;for(;a!==o.prev;){if(o.i!==a.i&&z1(o,a)){let l=rp(o,a);o=Br(o,o.next),l=Br(l,l.next),Wa(o,t,e,n,s,r,0),Wa(l,t,e,n,s,r,0);return}a=a.next}o=o.next}while(o!==i)}function D1(i,t,e,n){let s=[],r,o,a,l,c;for(r=0,o=t.length;r<o;r++)a=t[r]*n,l=r<o-1?t[r+1]*n:i.length,c=ip(i,a,l,n,!1),c===c.next&&(c.steiner=!0),s.push(H1(c));for(s.sort(N1),r=0;r<s.length;r++)e=U1(s[r],e);return e}function N1(i,t){return i.x-t.x}function U1(i,t){let e=F1(i,t);if(!e)return t;let n=rp(e,i);return Br(n,n.next),Br(e,e.next)}function F1(i,t){let e=t,n=-1/0,s,r=i.x,o=i.y;do{if(o<=e.y&&o>=e.next.y&&e.next.y!==e.y){let f=e.x+(o-e.y)*(e.next.x-e.x)/(e.next.y-e.y);if(f<=r&&f>n&&(n=f,s=e.x<e.next.x?e:e.next,f===r))return s}e=e.next}while(e!==t);if(!s)return null;let a=s,l=s.x,c=s.y,h=1/0,u;e=s;do r>=e.x&&e.x>=l&&r!==e.x&&Io(o<c?r:n,o,l,c,o<c?n:r,o,e.x,e.y)&&(u=Math.abs(o-e.y)/(r-e.x),Xa(e,i)&&(u<h||u===h&&(e.x>s.x||e.x===s.x&&O1(s,e)))&&(s=e,h=u)),e=e.next;while(e!==a);return s}function O1(i,t){return tn(i.prev,i,t.prev)<0&&tn(t.next,i,i.next)<0}function B1(i,t,e,n){let s=i;do s.z===0&&(s.z=Kh(s.x,s.y,t,e,n)),s.prevZ=s.prev,s.nextZ=s.next,s=s.next;while(s!==i);s.prevZ.nextZ=null,s.prevZ=null,k1(s)}function k1(i){let t,e,n,s,r,o,a,l,c=1;do{for(e=i,i=null,r=null,o=0;e;){for(o++,n=e,a=0,t=0;t<c&&(a++,n=n.nextZ,!!n);t++);for(l=c;a>0||l>0&&n;)a!==0&&(l===0||!n||e.z<=n.z)?(s=e,e=e.nextZ,a--):(s=n,n=n.nextZ,l--),r?r.nextZ=s:i=s,s.prevZ=r,r=s;e=n}r.nextZ=null,c*=2}while(o>1);return i}function Kh(i,t,e,n,s){return i=(i-e)*s|0,t=(t-n)*s|0,i=(i|i<<8)&16711935,i=(i|i<<4)&252645135,i=(i|i<<2)&858993459,i=(i|i<<1)&1431655765,t=(t|t<<8)&16711935,t=(t|t<<4)&252645135,t=(t|t<<2)&858993459,t=(t|t<<1)&1431655765,i|t<<1}function H1(i){let t=i,e=i;do(t.x<e.x||t.x===e.x&&t.y<e.y)&&(e=t),t=t.next;while(t!==i);return e}function Io(i,t,e,n,s,r,o,a){return(s-o)*(t-a)>=(i-o)*(r-a)&&(i-o)*(n-a)>=(e-o)*(t-a)&&(e-o)*(r-a)>=(s-o)*(n-a)}function z1(i,t){return i.next.i!==t.i&&i.prev.i!==t.i&&!V1(i,t)&&(Xa(i,t)&&Xa(t,i)&&Q1(i,t)&&(tn(i.prev,i,t.prev)||tn(i,t.prev,t))||w0(i,t)&&tn(i.prev,i,i.next)>0&&tn(t.prev,t,t.next)>0)}function tn(i,t,e){return(t.y-i.y)*(e.x-t.x)-(t.x-i.x)*(e.y-t.y)}function w0(i,t){return i.x===t.x&&i.y===t.y}function sp(i,t,e,n){let s=oc(tn(i,t,e)),r=oc(tn(i,t,n)),o=oc(tn(e,n,i)),a=oc(tn(e,n,t));return!!(s!==r&&o!==a||s===0&&rc(i,e,t)||r===0&&rc(i,n,t)||o===0&&rc(e,i,n)||a===0&&rc(e,t,n))}function rc(i,t,e){return t.x<=Math.max(i.x,e.x)&&t.x>=Math.min(i.x,e.x)&&t.y<=Math.max(i.y,e.y)&&t.y>=Math.min(i.y,e.y)}function oc(i){return i>0?1:i<0?-1:0}function V1(i,t){let e=i;do{if(e.i!==i.i&&e.next.i!==i.i&&e.i!==t.i&&e.next.i!==t.i&&sp(e,e.next,i,t))return!0;e=e.next}while(e!==i);return!1}function Xa(i,t){return tn(i.prev,i,i.next)<0?tn(i,t,i.next)>=0&&tn(i,i.prev,t)>=0:tn(i,t,i.prev)<0||tn(i,i.next,t)<0}function Q1(i,t){let e=i,n=!1,s=(i.x+t.x)/2,r=(i.y+t.y)/2;do e.y>r!=e.next.y>r&&e.next.y!==e.y&&s<(e.next.x-e.x)*(r-e.y)/(e.next.y-e.y)+e.x&&(n=!n),e=e.next;while(e!==i);return n}function rp(i,t){let e=new Jh(i.i,i.x,i.y),n=new Jh(t.i,t.x,t.y),s=i.next,r=t.prev;return i.next=t,t.prev=i,e.next=s,s.prev=e,n.next=e,e.prev=n,r.next=n,n.prev=r,n}function ed(i,t,e,n){let s=new Jh(i,t,e);return n?(s.next=n.next,s.prev=n,n.next.prev=s,n.next=s):(s.prev=s,s.next=s),s}function qa(i){i.next.prev=i.prev,i.prev.next=i.next,i.prevZ&&(i.prevZ.nextZ=i.nextZ),i.nextZ&&(i.nextZ.prevZ=i.prevZ)}function Jh(i,t,e){this.i=i,this.x=t,this.y=e,this.prev=null,this.next=null,this.z=0,this.prevZ=null,this.nextZ=null,this.steiner=!1}function G1(i,t,e,n){let s=0;for(let r=t,o=e-n;r<e;r+=n)s+=(i[o]-i[r])*(i[r+1]+i[o+1]),o=r;return s}var Ei=class i{static area(t){let e=t.length,n=0;for(let s=e-1,r=0;r<e;s=r++)n+=t[s].x*t[r].y-t[r].x*t[s].y;return n*.5}static isClockWise(t){return i.area(t)<0}static triangulateShape(t,e){let n=[],s=[],r=[];nd(t),id(n,t);let o=t.length;e.forEach(nd);for(let l=0;l<e.length;l++)s.push(o),o+=e[l].length,id(n,e[l]);let a=$h.triangulate(n,s);for(let l=0;l<a.length;l+=3)r.push(a.slice(l,l+3));return r}};function nd(i){let t=i.length;t>2&&i[t-1].equals(i[0])&&i.pop()}function id(i,t){for(let e=0;e<t.length;e++)i.push(t[e].x),i.push(t[e].y)}var sr=class i extends nn{constructor(t=new Zn([new gt(.5,.5),new gt(-.5,.5),new gt(-.5,-.5),new gt(.5,-.5)]),e={}){super(),this.type="ExtrudeGeometry",this.parameters={shapes:t,options:e},t=Array.isArray(t)?t:[t];let n=this,s=[],r=[];for(let a=0,l=t.length;a<l;a++){let c=t[a];o(c)}this.setAttribute("position",new Qe(s,3)),this.setAttribute("uv",new Qe(r,2)),this.computeVertexNormals();function o(a){let l=[],c=e.curveSegments!==void 0?e.curveSegments:12,h=e.steps!==void 0?e.steps:1,u=e.depth!==void 0?e.depth:1,f=e.bevelEnabled!==void 0?e.bevelEnabled:!0,p=e.bevelThickness!==void 0?e.bevelThickness:.2,g=e.bevelSize!==void 0?e.bevelSize:p-.1,y=e.bevelOffset!==void 0?e.bevelOffset:0,m=e.bevelSegments!==void 0?e.bevelSegments:3,d=e.extrudePath,R=e.UVGenerator!==void 0?e.UVGenerator:W1,_,M=!1,C,A,w,L;d&&(_=d.getSpacedPoints(h),M=!0,f=!1,C=d.computeFrenetFrames(h,!1),A=new Q,w=new Q,L=new Q),f||(m=0,p=0,g=0,y=0);let v=a.extractPoints(c),x=v.shape,U=v.holes;if(!Ei.isClockWise(x)){x=x.reverse();for(let W=0,V=U.length;W<V;W++){let b=U[W];Ei.isClockWise(b)&&(U[W]=b.reverse())}}let Z=Ei.triangulateShape(x,U),$=x;for(let W=0,V=U.length;W<V;W++){let b=U[W];x=x.concat(b)}function at(W,V,b){return V||console.error("THREE.ExtrudeGeometry: vec does not exist"),W.clone().addScaledVector(V,b)}let J=x.length,dt=Z.length;function G(W,V,b){let et,q,nt,F=W.x-V.x,O=W.y-V.y,ht=b.x-W.x,P=b.y-W.y,E=F*F+O*O,ot=F*P-O*ht;if(Math.abs(ot)>Number.EPSILON){let pt=Math.sqrt(E),vt=Math.sqrt(ht*ht+P*P),mt=V.x-O/pt,Bt=V.y+F/pt,Pt=b.x-P/vt,Xt=b.y+ht/vt,le=((Pt-mt)*P-(Xt-Bt)*ht)/(F*P-O*ht);et=mt+F*le-W.x,q=Bt+O*le-W.y;let Ct=et*et+q*q;if(Ct<=2)return new gt(et,q);nt=Math.sqrt(Ct/2)}else{let pt=!1;F>Number.EPSILON?ht>Number.EPSILON&&(pt=!0):F<-Number.EPSILON?ht<-Number.EPSILON&&(pt=!0):Math.sign(O)===Math.sign(P)&&(pt=!0),pt?(et=-O,q=F,nt=Math.sqrt(E)):(et=F,q=O,nt=Math.sqrt(E/2))}return new gt(et/nt,q/nt)}let _t=[];for(let W=0,V=$.length,b=V-1,et=W+1;W<V;W++,b++,et++)b===V&&(b=0),et===V&&(et=0),_t[W]=G($[W],$[b],$[et]);let Tt=[],Rt,Zt=_t.concat();for(let W=0,V=U.length;W<V;W++){let b=U[W];Rt=[];for(let et=0,q=b.length,nt=q-1,F=et+1;et<q;et++,nt++,F++)nt===q&&(nt=0),F===q&&(F=0),Rt[et]=G(b[et],b[nt],b[F]);Tt.push(Rt),Zt=Zt.concat(Rt)}for(let W=0;W<m;W++){let V=W/m,b=p*Math.cos(V*Math.PI/2),et=g*Math.sin(V*Math.PI/2)+y;for(let q=0,nt=$.length;q<nt;q++){let F=at($[q],_t[q],et);T(F.x,F.y,-b)}for(let q=0,nt=U.length;q<nt;q++){let F=U[q];Rt=Tt[q];for(let O=0,ht=F.length;O<ht;O++){let P=at(F[O],Rt[O],et);T(P.x,P.y,-b)}}}let se=g+y;for(let W=0;W<J;W++){let V=f?at(x[W],Zt[W],se):x[W];M?(w.copy(C.normals[0]).multiplyScalar(V.x),A.copy(C.binormals[0]).multiplyScalar(V.y),L.copy(_[0]).add(w).add(A),T(L.x,L.y,L.z)):T(V.x,V.y,0)}for(let W=1;W<=h;W++)for(let V=0;V<J;V++){let b=f?at(x[V],Zt[V],se):x[V];M?(w.copy(C.normals[W]).multiplyScalar(b.x),A.copy(C.binormals[W]).multiplyScalar(b.y),L.copy(_[W]).add(w).add(A),T(L.x,L.y,L.z)):T(b.x,b.y,u/h*W)}for(let W=m-1;W>=0;W--){let V=W/m,b=p*Math.cos(V*Math.PI/2),et=g*Math.sin(V*Math.PI/2)+y;for(let q=0,nt=$.length;q<nt;q++){let F=at($[q],_t[q],et);T(F.x,F.y,u+b)}for(let q=0,nt=U.length;q<nt;q++){let F=U[q];Rt=Tt[q];for(let O=0,ht=F.length;O<ht;O++){let P=at(F[O],Rt[O],et);M?T(P.x,P.y+_[h-1].y,_[h-1].x+b):T(P.x,P.y,u+b)}}}k(),B();function k(){let W=s.length/3;if(f){let V=0,b=J*V;for(let et=0;et<dt;et++){let q=Z[et];lt(q[2]+b,q[1]+b,q[0]+b)}V=h+m*2,b=J*V;for(let et=0;et<dt;et++){let q=Z[et];lt(q[0]+b,q[1]+b,q[2]+b)}}else{for(let V=0;V<dt;V++){let b=Z[V];lt(b[2],b[1],b[0])}for(let V=0;V<dt;V++){let b=Z[V];lt(b[0]+J*h,b[1]+J*h,b[2]+J*h)}}n.addGroup(W,s.length/3-W,0)}function B(){let W=s.length/3,V=0;N($,V),V+=$.length;for(let b=0,et=U.length;b<et;b++){let q=U[b];N(q,V),V+=q.length}n.addGroup(W,s.length/3-W,1)}function N(W,V){let b=W.length;for(;--b>=0;){let et=b,q=b-1;q<0&&(q=W.length-1);for(let nt=0,F=h+m*2;nt<F;nt++){let O=J*nt,ht=J*(nt+1),P=V+et+O,E=V+q+O,ot=V+q+ht,pt=V+et+ht;tt(P,E,ot,pt)}}}function T(W,V,b){l.push(W),l.push(V),l.push(b)}function lt(W,V,b){H(W),H(V),H(b);let et=s.length/3,q=R.generateTopUV(n,s,et-3,et-2,et-1);st(q[0]),st(q[1]),st(q[2])}function tt(W,V,b,et){H(W),H(V),H(et),H(V),H(b),H(et);let q=s.length/3,nt=R.generateSideWallUV(n,s,q-6,q-3,q-2,q-1);st(nt[0]),st(nt[1]),st(nt[3]),st(nt[1]),st(nt[2]),st(nt[3])}function H(W){s.push(l[W*3+0]),s.push(l[W*3+1]),s.push(l[W*3+2])}function st(W){r.push(W.x),r.push(W.y)}}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}toJSON(){let t=super.toJSON(),e=this.parameters.shapes,n=this.parameters.options;return X1(e,n,t)}static fromJSON(t,e){let n=[];for(let r=0,o=t.shapes.length;r<o;r++){let a=e[t.shapes[r]];n.push(a)}let s=t.options.extrudePath;return s!==void 0&&(t.options.extrudePath=new bc[s.type]().fromJSON(s)),new i(n,t.options)}},W1={generateTopUV:function(i,t,e,n,s){let r=t[e*3],o=t[e*3+1],a=t[n*3],l=t[n*3+1],c=t[s*3],h=t[s*3+1];return[new gt(r,o),new gt(a,l),new gt(c,h)]},generateSideWallUV:function(i,t,e,n,s,r){let o=t[e*3],a=t[e*3+1],l=t[e*3+2],c=t[n*3],h=t[n*3+1],u=t[n*3+2],f=t[s*3],p=t[s*3+1],g=t[s*3+2],y=t[r*3],m=t[r*3+1],d=t[r*3+2];return Math.abs(a-h)<Math.abs(o-c)?[new gt(o,1-l),new gt(c,1-u),new gt(f,1-g),new gt(y,1-d)]:[new gt(a,1-l),new gt(h,1-u),new gt(p,1-g),new gt(m,1-d)]}};function X1(i,t,e){if(e.shapes=[],Array.isArray(i))for(let n=0,s=i.length;n<s;n++){let r=i[n];e.shapes.push(r.uuid)}else e.shapes.push(i.uuid);return e.options=Object.assign({},t),t.extrudePath!==void 0&&(e.options.extrudePath=t.extrudePath.toJSON()),e}var ai=class i extends nn{constructor(t=1,e=1,n=1,s=1){super(),this.type="PlaneGeometry",this.parameters={width:t,height:e,widthSegments:n,heightSegments:s};let r=t/2,o=e/2,a=Math.floor(n),l=Math.floor(s),c=a+1,h=l+1,u=t/a,f=e/l,p=[],g=[],y=[],m=[];for(let d=0;d<h;d++){let R=d*f-o;for(let _=0;_<c;_++){let M=_*u-r;g.push(M,-R,0),y.push(0,0,1),m.push(_/a),m.push(1-d/l)}}for(let d=0;d<l;d++)for(let R=0;R<a;R++){let _=R+c*d,M=R+c*(d+1),C=R+1+c*(d+1),A=R+1+c*d;p.push(_,M,A),p.push(M,C,A)}this.setIndex(p),this.setAttribute("position",new Qe(g,3)),this.setAttribute("normal",new Qe(y,3)),this.setAttribute("uv",new Qe(m,2))}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.width,t.height,t.widthSegments,t.heightSegments)}};var Kn=class i extends nn{constructor(t=new Zn([new gt(0,.5),new gt(-.5,-.5),new gt(.5,-.5)]),e=12){super(),this.type="ShapeGeometry",this.parameters={shapes:t,curveSegments:e};let n=[],s=[],r=[],o=[],a=0,l=0;if(Array.isArray(t)===!1)c(t);else for(let h=0;h<t.length;h++)c(t[h]),this.addGroup(a,l,h),a+=l,l=0;this.setIndex(n),this.setAttribute("position",new Qe(s,3)),this.setAttribute("normal",new Qe(r,3)),this.setAttribute("uv",new Qe(o,2));function c(h){let u=s.length/3,f=h.extractPoints(e),p=f.shape,g=f.holes;Ei.isClockWise(p)===!1&&(p=p.reverse());for(let m=0,d=g.length;m<d;m++){let R=g[m];Ei.isClockWise(R)===!0&&(g[m]=R.reverse())}let y=Ei.triangulateShape(p,g);for(let m=0,d=g.length;m<d;m++){let R=g[m];p=p.concat(R)}for(let m=0,d=p.length;m<d;m++){let R=p[m];s.push(R.x,R.y,0),r.push(0,0,1),o.push(R.x,R.y)}for(let m=0,d=y.length;m<d;m++){let R=y[m],_=R[0]+u,M=R[1]+u,C=R[2]+u;n.push(_,M,C),l+=3}}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}toJSON(){let t=super.toJSON(),e=this.parameters.shapes;return q1(e,t)}static fromJSON(t,e){let n=[];for(let s=0,r=t.shapes.length;s<r;s++){let o=e[t.shapes[s]];n.push(o)}return new i(n,t.curveSegments)}};function q1(i,t){if(t.shapes=[],Array.isArray(i))for(let e=0,n=i.length;e<n;e++){let s=i[e];t.shapes.push(s.uuid)}else t.shapes.push(i.uuid);return t}var Ya=class i extends nn{constructor(t=new Va(new Q(-1,-1,0),new Q(-1,1,0),new Q(1,1,0)),e=64,n=1,s=8,r=!1){super(),this.type="TubeGeometry",this.parameters={path:t,tubularSegments:e,radius:n,radialSegments:s,closed:r};let o=t.computeFrenetFrames(e,r);this.tangents=o.tangents,this.normals=o.normals,this.binormals=o.binormals;let a=new Q,l=new Q,c=new gt,h=new Q,u=[],f=[],p=[],g=[];y(),this.setIndex(g),this.setAttribute("position",new Qe(u,3)),this.setAttribute("normal",new Qe(f,3)),this.setAttribute("uv",new Qe(p,2));function y(){for(let _=0;_<e;_++)m(_);m(r===!1?e:0),R(),d()}function m(_){h=t.getPointAt(_/e,h);let M=o.normals[_],C=o.binormals[_];for(let A=0;A<=s;A++){let w=A/s*Math.PI*2,L=Math.sin(w),v=-Math.cos(w);l.x=v*M.x+L*C.x,l.y=v*M.y+L*C.y,l.z=v*M.z+L*C.z,l.normalize(),f.push(l.x,l.y,l.z),a.x=h.x+n*l.x,a.y=h.y+n*l.y,a.z=h.z+n*l.z,u.push(a.x,a.y,a.z)}}function d(){for(let _=1;_<=e;_++)for(let M=1;M<=s;M++){let C=(s+1)*(_-1)+(M-1),A=(s+1)*_+(M-1),w=(s+1)*_+M,L=(s+1)*(_-1)+M;g.push(C,A,L),g.push(A,w,L)}}function R(){for(let _=0;_<=e;_++)for(let M=0;M<=s;M++)c.x=_/e,c.y=M/s,p.push(c.x,c.y)}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}toJSON(){let t=super.toJSON();return t.path=this.parameters.path.toJSON(),t}static fromJSON(t){return new i(new bc[t.path.type]().fromJSON(t.path),t.tubularSegments,t.radius,t.radialSegments,t.closed)}};var Cn=class extends ir{constructor(t){super(),this.isMeshStandardMaterial=!0,this.type="MeshStandardMaterial",this.defines={STANDARD:""},this.color=new ce(16777215),this.roughness=1,this.metalness=0,this.map=null,this.lightMap=null,this.lightMapIntensity=1,this.aoMap=null,this.aoMapIntensity=1,this.emissive=new ce(0),this.emissiveIntensity=1,this.emissiveMap=null,this.bumpMap=null,this.bumpScale=1,this.normalMap=null,this.normalMapType=xu,this.normalScale=new gt(1,1),this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.roughnessMap=null,this.metalnessMap=null,this.alphaMap=null,this.envMap=null,this.envMapRotation=new oi,this.envMapIntensity=1,this.wireframe=!1,this.wireframeLinewidth=1,this.wireframeLinecap="round",this.wireframeLinejoin="round",this.flatShading=!1,this.fog=!0,this.setValues(t)}copy(t){return super.copy(t),this.defines={STANDARD:""},this.color.copy(t.color),this.roughness=t.roughness,this.metalness=t.metalness,this.map=t.map,this.lightMap=t.lightMap,this.lightMapIntensity=t.lightMapIntensity,this.aoMap=t.aoMap,this.aoMapIntensity=t.aoMapIntensity,this.emissive.copy(t.emissive),this.emissiveMap=t.emissiveMap,this.emissiveIntensity=t.emissiveIntensity,this.bumpMap=t.bumpMap,this.bumpScale=t.bumpScale,this.normalMap=t.normalMap,this.normalMapType=t.normalMapType,this.normalScale.copy(t.normalScale),this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this.roughnessMap=t.roughnessMap,this.metalnessMap=t.metalnessMap,this.alphaMap=t.alphaMap,this.envMap=t.envMap,this.envMapRotation.copy(t.envMapRotation),this.envMapIntensity=t.envMapIntensity,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.wireframeLinecap=t.wireframeLinecap,this.wireframeLinejoin=t.wireframeLinejoin,this.flatShading=t.flatShading,this.fog=t.fog,this}},kr=class extends Cn{constructor(t){super(),this.isMeshPhysicalMaterial=!0,this.defines={STANDARD:"",PHYSICAL:""},this.type="MeshPhysicalMaterial",this.anisotropyRotation=0,this.anisotropyMap=null,this.clearcoatMap=null,this.clearcoatRoughness=0,this.clearcoatRoughnessMap=null,this.clearcoatNormalScale=new gt(1,1),this.clearcoatNormalMap=null,this.ior=1.5,Object.defineProperty(this,"reflectivity",{get:function(){return xe(2.5*(this.ior-1)/(this.ior+1),0,1)},set:function(e){this.ior=(1+.4*e)/(1-.4*e)}}),this.iridescenceMap=null,this.iridescenceIOR=1.3,this.iridescenceThicknessRange=[100,400],this.iridescenceThicknessMap=null,this.sheenColor=new ce(0),this.sheenColorMap=null,this.sheenRoughness=1,this.sheenRoughnessMap=null,this.transmissionMap=null,this.thickness=0,this.thicknessMap=null,this.attenuationDistance=1/0,this.attenuationColor=new ce(1,1,1),this.specularIntensity=1,this.specularIntensityMap=null,this.specularColor=new ce(1,1,1),this.specularColorMap=null,this._anisotropy=0,this._clearcoat=0,this._dispersion=0,this._iridescence=0,this._sheen=0,this._transmission=0,this.setValues(t)}get anisotropy(){return this._anisotropy}set anisotropy(t){this._anisotropy>0!=t>0&&this.version++,this._anisotropy=t}get clearcoat(){return this._clearcoat}set clearcoat(t){this._clearcoat>0!=t>0&&this.version++,this._clearcoat=t}get iridescence(){return this._iridescence}set iridescence(t){this._iridescence>0!=t>0&&this.version++,this._iridescence=t}get dispersion(){return this._dispersion}set dispersion(t){this._dispersion>0!=t>0&&this.version++,this._dispersion=t}get sheen(){return this._sheen}set sheen(t){this._sheen>0!=t>0&&this.version++,this._sheen=t}get transmission(){return this._transmission}set transmission(t){this._transmission>0!=t>0&&this.version++,this._transmission=t}copy(t){return super.copy(t),this.defines={STANDARD:"",PHYSICAL:""},this.anisotropy=t.anisotropy,this.anisotropyRotation=t.anisotropyRotation,this.anisotropyMap=t.anisotropyMap,this.clearcoat=t.clearcoat,this.clearcoatMap=t.clearcoatMap,this.clearcoatRoughness=t.clearcoatRoughness,this.clearcoatRoughnessMap=t.clearcoatRoughnessMap,this.clearcoatNormalMap=t.clearcoatNormalMap,this.clearcoatNormalScale.copy(t.clearcoatNormalScale),this.dispersion=t.dispersion,this.ior=t.ior,this.iridescence=t.iridescence,this.iridescenceMap=t.iridescenceMap,this.iridescenceIOR=t.iridescenceIOR,this.iridescenceThicknessRange=[...t.iridescenceThicknessRange],this.iridescenceThicknessMap=t.iridescenceThicknessMap,this.sheen=t.sheen,this.sheenColor.copy(t.sheenColor),this.sheenColorMap=t.sheenColorMap,this.sheenRoughness=t.sheenRoughness,this.sheenRoughnessMap=t.sheenRoughnessMap,this.transmission=t.transmission,this.transmissionMap=t.transmissionMap,this.thickness=t.thickness,this.thicknessMap=t.thicknessMap,this.attenuationDistance=t.attenuationDistance,this.attenuationColor.copy(t.attenuationColor),this.specularIntensity=t.specularIntensity,this.specularIntensityMap=t.specularIntensityMap,this.specularColor.copy(t.specularColor),this.specularColorMap=t.specularColorMap,this}};var Ec=class extends ir{constructor(t){super(),this.isMeshDepthMaterial=!0,this.type="MeshDepthMaterial",this.depthPacking=zd,this.map=null,this.alphaMap=null,this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.wireframe=!1,this.wireframeLinewidth=1,this.setValues(t)}copy(t){return super.copy(t),this.depthPacking=t.depthPacking,this.map=t.map,this.alphaMap=t.alphaMap,this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this}},wc=class extends ir{constructor(t){super(),this.isMeshDistanceMaterial=!0,this.type="MeshDistanceMaterial",this.map=null,this.alphaMap=null,this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.setValues(t)}copy(t){return super.copy(t),this.map=t.map,this.alphaMap=t.alphaMap,this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this}};function ac(i,t,e){return!i||!e&&i.constructor===t?i:typeof t.BYTES_PER_ELEMENT=="number"?new t(i):Array.prototype.slice.call(i)}function Y1(i){return ArrayBuffer.isView(i)&&!(i instanceof DataView)}var Hr=class{constructor(t,e,n,s){this.parameterPositions=t,this._cachedIndex=0,this.resultBuffer=s!==void 0?s:new e.constructor(n),this.sampleValues=e,this.valueSize=n,this.settings=null,this.DefaultSettings_={}}evaluate(t){let e=this.parameterPositions,n=this._cachedIndex,s=e[n],r=e[n-1];n:{t:{let o;e:{i:if(!(t<s)){for(let a=n+2;;){if(s===void 0){if(t<r)break i;return n=e.length,this._cachedIndex=n,this.copySampleValue_(n-1)}if(n===a)break;if(r=s,s=e[++n],t<s)break t}o=e.length;break e}if(!(t>=r)){let a=e[1];t<a&&(n=2,r=a);for(let l=n-2;;){if(r===void 0)return this._cachedIndex=0,this.copySampleValue_(0);if(n===l)break;if(s=r,r=e[--n-1],t>=r)break t}o=n,n=0;break e}break n}for(;n<o;){let a=n+o>>>1;t<e[a]?o=a:n=a+1}if(s=e[n],r=e[n-1],r===void 0)return this._cachedIndex=0,this.copySampleValue_(0);if(s===void 0)return n=e.length,this._cachedIndex=n,this.copySampleValue_(n-1)}this._cachedIndex=n,this.intervalChanged_(n,r,s)}return this.interpolate_(n,r,t,s)}getSettings_(){return this.settings||this.DefaultSettings_}copySampleValue_(t){let e=this.resultBuffer,n=this.sampleValues,s=this.valueSize,r=t*s;for(let o=0;o!==s;++o)e[o]=n[r+o];return e}interpolate_(){throw new Error("call to abstract method")}intervalChanged_(){}},Tc=class extends Hr{constructor(t,e,n,s){super(t,e,n,s),this._weightPrev=-0,this._offsetPrev=-0,this._weightNext=-0,this._offsetNext=-0,this.DefaultSettings_={endingStart:Wh,endingEnd:Wh}}intervalChanged_(t,e,n){let s=this.parameterPositions,r=t-2,o=t+1,a=s[r],l=s[o];if(a===void 0)switch(this.getSettings_().endingStart){case Xh:r=t,a=2*e-n;break;case qh:r=s.length-2,a=e+s[r]-s[r+1];break;default:r=t,a=n}if(l===void 0)switch(this.getSettings_().endingEnd){case Xh:o=t,l=2*n-e;break;case qh:o=1,l=n+s[1]-s[0];break;default:o=t-1,l=e}let c=(n-e)*.5,h=this.valueSize;this._weightPrev=c/(e-a),this._weightNext=c/(l-n),this._offsetPrev=r*h,this._offsetNext=o*h}interpolate_(t,e,n,s){let r=this.resultBuffer,o=this.sampleValues,a=this.valueSize,l=t*a,c=l-a,h=this._offsetPrev,u=this._offsetNext,f=this._weightPrev,p=this._weightNext,g=(n-e)/(s-e),y=g*g,m=y*g,d=-f*m+2*f*y-f*g,R=(1+f)*m+(-1.5-2*f)*y+(-.5+f)*g+1,_=(-1-p)*m+(1.5+p)*y+.5*g,M=p*m-p*y;for(let C=0;C!==a;++C)r[C]=d*o[h+C]+R*o[c+C]+_*o[l+C]+M*o[u+C];return r}},Ac=class extends Hr{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t,e,n,s){let r=this.resultBuffer,o=this.sampleValues,a=this.valueSize,l=t*a,c=l-a,h=(n-e)/(s-e),u=1-h;for(let f=0;f!==a;++f)r[f]=o[c+f]*u+o[l+f]*h;return r}},Rc=class extends Hr{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t){return this.copySampleValue_(t-1)}},Ti=class{constructor(t,e,n,s){if(t===void 0)throw new Error("THREE.KeyframeTrack: track name is undefined");if(e===void 0||e.length===0)throw new Error("THREE.KeyframeTrack: no keyframes in track named "+t);this.name=t,this.times=ac(e,this.TimeBufferType),this.values=ac(n,this.ValueBufferType),this.setInterpolation(s||this.DefaultInterpolation)}static toJSON(t){let e=t.constructor,n;if(e.toJSON!==this.toJSON)n=e.toJSON(t);else{n={name:t.name,times:ac(t.times,Array),values:ac(t.values,Array)};let s=t.getInterpolation();s!==t.DefaultInterpolation&&(n.interpolation=s)}return n.type=t.ValueTypeName,n}InterpolantFactoryMethodDiscrete(t){return new Rc(this.times,this.values,this.getValueSize(),t)}InterpolantFactoryMethodLinear(t){return new Ac(this.times,this.values,this.getValueSize(),t)}InterpolantFactoryMethodSmooth(t){return new Tc(this.times,this.values,this.getValueSize(),t)}setInterpolation(t){let e;switch(t){case Ra:e=this.InterpolantFactoryMethodDiscrete;break;case fc:e=this.InterpolantFactoryMethodLinear;break;case lc:e=this.InterpolantFactoryMethodSmooth;break}if(e===void 0){let n="unsupported interpolation for "+this.ValueTypeName+" keyframe track named "+this.name;if(this.createInterpolant===void 0)if(t!==this.DefaultInterpolation)this.setInterpolation(this.DefaultInterpolation);else throw new Error(n);return console.warn("THREE.KeyframeTrack:",n),this}return this.createInterpolant=e,this}getInterpolation(){switch(this.createInterpolant){case this.InterpolantFactoryMethodDiscrete:return Ra;case this.InterpolantFactoryMethodLinear:return fc;case this.InterpolantFactoryMethodSmooth:return lc}}getValueSize(){return this.values.length/this.times.length}shift(t){if(t!==0){let e=this.times;for(let n=0,s=e.length;n!==s;++n)e[n]+=t}return this}scale(t){if(t!==1){let e=this.times;for(let n=0,s=e.length;n!==s;++n)e[n]*=t}return this}trim(t,e){let n=this.times,s=n.length,r=0,o=s-1;for(;r!==s&&n[r]<t;)++r;for(;o!==-1&&n[o]>e;)--o;if(++o,r!==0||o!==s){r>=o&&(o=Math.max(o,1),r=o-1);let a=this.getValueSize();this.times=n.slice(r,o),this.values=this.values.slice(r*a,o*a)}return this}validate(){let t=!0,e=this.getValueSize();e-Math.floor(e)!==0&&(console.error("THREE.KeyframeTrack: Invalid value size in track.",this),t=!1);let n=this.times,s=this.values,r=n.length;r===0&&(console.error("THREE.KeyframeTrack: Track is empty.",this),t=!1);let o=null;for(let a=0;a!==r;a++){let l=n[a];if(typeof l=="number"&&isNaN(l)){console.error("THREE.KeyframeTrack: Time is not a valid number.",this,a,l),t=!1;break}if(o!==null&&o>l){console.error("THREE.KeyframeTrack: Out of order keys.",this,a,l,o),t=!1;break}o=l}if(s!==void 0&&Y1(s))for(let a=0,l=s.length;a!==l;++a){let c=s[a];if(isNaN(c)){console.error("THREE.KeyframeTrack: Value is not a valid number.",this,a,c),t=!1;break}}return t}optimize(){let t=this.times.slice(),e=this.values.slice(),n=this.getValueSize(),s=this.getInterpolation()===lc,r=t.length-1,o=1;for(let a=1;a<r;++a){let l=!1,c=t[a],h=t[a+1];if(c!==h&&(a!==1||c!==t[0]))if(s)l=!0;else{let u=a*n,f=u-n,p=u+n;for(let g=0;g!==n;++g){let y=e[u+g];if(y!==e[f+g]||y!==e[p+g]){l=!0;break}}}if(l){if(a!==o){t[o]=t[a];let u=a*n,f=o*n;for(let p=0;p!==n;++p)e[f+p]=e[u+p]}++o}}if(r>0){t[o]=t[r];for(let a=r*n,l=o*n,c=0;c!==n;++c)e[l+c]=e[a+c];++o}return o!==t.length?(this.times=t.slice(0,o),this.values=e.slice(0,o*n)):(this.times=t,this.values=e),this}clone(){let t=this.times.slice(),e=this.values.slice(),n=this.constructor,s=new n(this.name,t,e);return s.createInterpolant=this.createInterpolant,s}};Ti.prototype.TimeBufferType=Float32Array;Ti.prototype.ValueBufferType=Float32Array;Ti.prototype.DefaultInterpolation=fc;var rr=class extends Ti{constructor(t,e,n){super(t,e,n)}};rr.prototype.ValueTypeName="bool";rr.prototype.ValueBufferType=Array;rr.prototype.DefaultInterpolation=Ra;rr.prototype.InterpolantFactoryMethodLinear=void 0;rr.prototype.InterpolantFactoryMethodSmooth=void 0;var Cc=class extends Ti{};Cc.prototype.ValueTypeName="color";var Pc=class extends Ti{};Pc.prototype.ValueTypeName="number";var Ic=class extends Hr{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t,e,n,s){let r=this.resultBuffer,o=this.sampleValues,a=this.valueSize,l=(n-e)/(s-e),c=t*a;for(let h=c+a;c!==h;c+=4)ri.slerpFlat(r,0,o,c-a,o,c,l);return r}},Za=class extends Ti{InterpolantFactoryMethodLinear(t){return new Ic(this.times,this.values,this.getValueSize(),t)}};Za.prototype.ValueTypeName="quaternion";Za.prototype.InterpolantFactoryMethodSmooth=void 0;var or=class extends Ti{constructor(t,e,n){super(t,e,n)}};or.prototype.ValueTypeName="string";or.prototype.ValueBufferType=Array;or.prototype.DefaultInterpolation=Ra;or.prototype.InterpolantFactoryMethodLinear=void 0;or.prototype.InterpolantFactoryMethodSmooth=void 0;var Lc=class extends Ti{};Lc.prototype.ValueTypeName="vector";var jh={enabled:!1,files:{},add:function(i,t){this.enabled!==!1&&(this.files[i]=t)},get:function(i){if(this.enabled!==!1)return this.files[i]},remove:function(i){delete this.files[i]},clear:function(){this.files={}}},Dc=class{constructor(t,e,n){let s=this,r=!1,o=0,a=0,l,c=[];this.onStart=void 0,this.onLoad=t,this.onProgress=e,this.onError=n,this.itemStart=function(h){a++,r===!1&&s.onStart!==void 0&&s.onStart(h,o,a),r=!0},this.itemEnd=function(h){o++,s.onProgress!==void 0&&s.onProgress(h,o,a),o===a&&(r=!1,s.onLoad!==void 0&&s.onLoad())},this.itemError=function(h){s.onError!==void 0&&s.onError(h)},this.resolveURL=function(h){return l?l(h):h},this.setURLModifier=function(h){return l=h,this},this.addHandler=function(h,u){return c.push(h,u),this},this.removeHandler=function(h){let u=c.indexOf(h);return u!==-1&&c.splice(u,2),this},this.getHandler=function(h){for(let u=0,f=c.length;u<f;u+=2){let p=c[u],g=c[u+1];if(p.global&&(p.lastIndex=0),p.test(h))return g}return null}}},op=new Dc,zr=class{constructor(t){this.manager=t!==void 0?t:op,this.crossOrigin="anonymous",this.withCredentials=!1,this.path="",this.resourcePath="",this.requestHeader={}}load(){}loadAsync(t,e){let n=this;return new Promise(function(s,r){n.load(t,s,e,r)})}parse(){}setCrossOrigin(t){return this.crossOrigin=t,this}setWithCredentials(t){return this.withCredentials=t,this}setPath(t){return this.path=t,this}setResourcePath(t){return this.resourcePath=t,this}setRequestHeader(t){return this.requestHeader=t,this}};zr.DEFAULT_MATERIAL_NAME="__DEFAULT";var ws={},tu=class extends Error{constructor(t,e){super(t),this.response=e}},$a=class extends zr{constructor(t){super(t)}load(t,e,n,s){t===void 0&&(t=""),this.path!==void 0&&(t=this.path+t),t=this.manager.resolveURL(t);let r=jh.get(t);if(r!==void 0)return this.manager.itemStart(t),setTimeout(()=>{e&&e(r),this.manager.itemEnd(t)},0),r;if(ws[t]!==void 0){ws[t].push({onLoad:e,onProgress:n,onError:s});return}ws[t]=[],ws[t].push({onLoad:e,onProgress:n,onError:s});let o=new Request(t,{headers:new Headers(this.requestHeader),credentials:this.withCredentials?"include":"same-origin"}),a=this.mimeType,l=this.responseType;fetch(o).then(c=>{if(c.status===200||c.status===0){if(c.status===0&&console.warn("THREE.FileLoader: HTTP Status 0 received."),typeof ReadableStream>"u"||c.body===void 0||c.body.getReader===void 0)return c;let h=ws[t],u=c.body.getReader(),f=c.headers.get("X-File-Size")||c.headers.get("Content-Length"),p=f?parseInt(f):0,g=p!==0,y=0,m=new ReadableStream({start(d){R();function R(){u.read().then(({done:_,value:M})=>{if(_)d.close();else{y+=M.byteLength;let C=new ProgressEvent("progress",{lengthComputable:g,loaded:y,total:p});for(let A=0,w=h.length;A<w;A++){let L=h[A];L.onProgress&&L.onProgress(C)}d.enqueue(M),R()}},_=>{d.error(_)})}}});return new Response(m)}else throw new tu(`fetch for "${c.url}" responded with ${c.status}: ${c.statusText}`,c)}).then(c=>{switch(l){case"arraybuffer":return c.arrayBuffer();case"blob":return c.blob();case"document":return c.text().then(h=>new DOMParser().parseFromString(h,a));case"json":return c.json();default:if(a===void 0)return c.text();{let u=/charset="?([^;"\s]*)"?/i.exec(a),f=u&&u[1]?u[1].toLowerCase():void 0,p=new TextDecoder(f);return c.arrayBuffer().then(g=>p.decode(g))}}}).then(c=>{jh.add(t,c);let h=ws[t];delete ws[t];for(let u=0,f=h.length;u<f;u++){let p=h[u];p.onLoad&&p.onLoad(c)}}).catch(c=>{let h=ws[t];if(h===void 0)throw this.manager.itemError(t),c;delete ws[t];for(let u=0,f=h.length;u<f;u++){let p=h[u];p.onError&&p.onError(c)}this.manager.itemError(t)}).finally(()=>{this.manager.itemEnd(t)}),this.manager.itemStart(t)}setResponseType(t){return this.responseType=t,this}setMimeType(t){return this.mimeType=t,this}};var Ka=class extends fn{constructor(t,e=1){super(),this.isLight=!0,this.type="Light",this.color=new ce(t),this.intensity=e}dispose(){}copy(t,e){return super.copy(t,e),this.color.copy(t.color),this.intensity=t.intensity,this}toJSON(t){let e=super.toJSON(t);return e.object.color=this.color.getHex(),e.object.intensity=this.intensity,this.groundColor!==void 0&&(e.object.groundColor=this.groundColor.getHex()),this.distance!==void 0&&(e.object.distance=this.distance),this.angle!==void 0&&(e.object.angle=this.angle),this.decay!==void 0&&(e.object.decay=this.decay),this.penumbra!==void 0&&(e.object.penumbra=this.penumbra),this.shadow!==void 0&&(e.object.shadow=this.shadow.toJSON()),this.target!==void 0&&(e.object.target=this.target.uuid),e}};var Qh=new Ge,sd=new Q,rd=new Q,Nc=class{constructor(t){this.camera=t,this.intensity=1,this.bias=0,this.normalBias=0,this.radius=1,this.blurSamples=8,this.mapSize=new gt(512,512),this.map=null,this.mapPass=null,this.matrix=new Ge,this.autoUpdate=!0,this.needsUpdate=!1,this._frustum=new ko,this._frameExtents=new gt(1,1),this._viewportCount=1,this._viewports=[new Ne(0,0,1,1)]}getViewportCount(){return this._viewportCount}getFrustum(){return this._frustum}updateMatrices(t){let e=this.camera,n=this.matrix;sd.setFromMatrixPosition(t.matrixWorld),e.position.copy(sd),rd.setFromMatrixPosition(t.target.matrixWorld),e.lookAt(rd),e.updateMatrixWorld(),Qh.multiplyMatrices(e.projectionMatrix,e.matrixWorldInverse),this._frustum.setFromProjectionMatrix(Qh),n.set(.5,0,0,.5,0,.5,0,.5,0,0,.5,.5,0,0,0,1),n.multiply(Qh)}getViewport(t){return this._viewports[t]}getFrameExtents(){return this._frameExtents}dispose(){this.map&&this.map.dispose(),this.mapPass&&this.mapPass.dispose()}copy(t){return this.camera=t.camera.clone(),this.intensity=t.intensity,this.bias=t.bias,this.radius=t.radius,this.mapSize.copy(t.mapSize),this}clone(){return new this.constructor().copy(this)}toJSON(){let t={};return this.intensity!==1&&(t.intensity=this.intensity),this.bias!==0&&(t.bias=this.bias),this.normalBias!==0&&(t.normalBias=this.normalBias),this.radius!==1&&(t.radius=this.radius),(this.mapSize.x!==512||this.mapSize.y!==512)&&(t.mapSize=this.mapSize.toArray()),t.camera=this.camera.toJSON(!1).object,delete t.camera.matrix,t}};var od=new Ge,Sa=new Q,Gh=new Q,eu=class extends Nc{constructor(){super(new Fn(90,1,.5,500)),this.isPointLightShadow=!0,this._frameExtents=new gt(4,2),this._viewportCount=6,this._viewports=[new Ne(2,1,1,1),new Ne(0,1,1,1),new Ne(3,1,1,1),new Ne(1,1,1,1),new Ne(3,0,1,1),new Ne(1,0,1,1)],this._cubeDirections=[new Q(1,0,0),new Q(-1,0,0),new Q(0,0,1),new Q(0,0,-1),new Q(0,1,0),new Q(0,-1,0)],this._cubeUps=[new Q(0,1,0),new Q(0,1,0),new Q(0,1,0),new Q(0,1,0),new Q(0,0,1),new Q(0,0,-1)]}updateMatrices(t,e=0){let n=this.camera,s=this.matrix,r=t.distance||n.far;r!==n.far&&(n.far=r,n.updateProjectionMatrix()),Sa.setFromMatrixPosition(t.matrixWorld),n.position.copy(Sa),Gh.copy(n.position),Gh.add(this._cubeDirections[e]),n.up.copy(this._cubeUps[e]),n.lookAt(Gh),n.updateMatrixWorld(),s.makeTranslation(-Sa.x,-Sa.y,-Sa.z),od.multiplyMatrices(n.projectionMatrix,n.matrixWorldInverse),this._frustum.setFromProjectionMatrix(od)}},Vr=class extends Ka{constructor(t,e,n=0,s=2){super(t,e),this.isPointLight=!0,this.type="PointLight",this.distance=n,this.decay=s,this.shadow=new eu}get power(){return this.intensity*4*Math.PI}set power(t){this.intensity=t/(4*Math.PI)}dispose(){this.shadow.dispose()}copy(t,e){return super.copy(t,e),this.distance=t.distance,this.decay=t.decay,this.shadow=t.shadow.clone(),this}},Ja=class extends Or{constructor(t=-1,e=1,n=1,s=-1,r=.1,o=2e3){super(),this.isOrthographicCamera=!0,this.type="OrthographicCamera",this.zoom=1,this.view=null,this.left=t,this.right=e,this.top=n,this.bottom=s,this.near=r,this.far=o,this.updateProjectionMatrix()}copy(t,e){return super.copy(t,e),this.left=t.left,this.right=t.right,this.top=t.top,this.bottom=t.bottom,this.near=t.near,this.far=t.far,this.zoom=t.zoom,this.view=t.view===null?null:Object.assign({},t.view),this}setViewOffset(t,e,n,s,r,o){this.view===null&&(this.view={enabled:!0,fullWidth:1,fullHeight:1,offsetX:0,offsetY:0,width:1,height:1}),this.view.enabled=!0,this.view.fullWidth=t,this.view.fullHeight=e,this.view.offsetX=n,this.view.offsetY=s,this.view.width=r,this.view.height=o,this.updateProjectionMatrix()}clearViewOffset(){this.view!==null&&(this.view.enabled=!1),this.updateProjectionMatrix()}updateProjectionMatrix(){let t=(this.right-this.left)/(2*this.zoom),e=(this.top-this.bottom)/(2*this.zoom),n=(this.right+this.left)/2,s=(this.top+this.bottom)/2,r=n-t,o=n+t,a=s+e,l=s-e;if(this.view!==null&&this.view.enabled){let c=(this.right-this.left)/this.view.fullWidth/this.zoom,h=(this.top-this.bottom)/this.view.fullHeight/this.zoom;r+=c*this.view.offsetX,o=r+c*this.view.width,a-=h*this.view.offsetY,l=a-h*this.view.height}this.projectionMatrix.makeOrthographic(r,o,a,l,this.near,this.far,this.coordinateSystem),this.projectionMatrixInverse.copy(this.projectionMatrix).invert()}toJSON(t){let e=super.toJSON(t);return e.object.zoom=this.zoom,e.object.left=this.left,e.object.right=this.right,e.object.top=this.top,e.object.bottom=this.bottom,e.object.near=this.near,e.object.far=this.far,this.view!==null&&(e.object.view=Object.assign({},this.view)),e}},nu=class extends Nc{constructor(){super(new Ja(-5,5,5,-5,.5,500)),this.isDirectionalLightShadow=!0}},Qo=class extends Ka{constructor(t,e){super(t,e),this.isDirectionalLight=!0,this.type="DirectionalLight",this.position.copy(fn.DEFAULT_UP),this.updateMatrix(),this.target=new fn,this.shadow=new nu}dispose(){this.shadow.dispose()}copy(t){return super.copy(t),this.target=t.target.clone(),this.shadow=t.shadow.clone(),this}};var Uc=class extends Fn{constructor(t=[]){super(),this.isArrayCamera=!0,this.cameras=t,this.index=0}};var Ru="\\[\\]\\.:\\/",Z1=new RegExp("["+Ru+"]","g"),Cu="[^"+Ru+"]",$1="[^"+Ru.replace("\\.","")+"]",K1=/((?:WC+[\/:])*)/.source.replace("WC",Cu),J1=/(WCOD+)?/.source.replace("WCOD",$1),j1=/(?:\.(WC+)(?:\[(.+)\])?)?/.source.replace("WC",Cu),tg=/\.(WC+)(?:\[(.+)\])?/.source.replace("WC",Cu),eg=new RegExp("^"+K1+J1+j1+tg+"$"),ng=["material","materials","bones","map"],iu=class{constructor(t,e,n){let s=n||$e.parseTrackName(e);this._targetGroup=t,this._bindings=t.subscribe_(e,s)}getValue(t,e){this.bind();let n=this._targetGroup.nCachedObjects_,s=this._bindings[n];s!==void 0&&s.getValue(t,e)}setValue(t,e){let n=this._bindings;for(let s=this._targetGroup.nCachedObjects_,r=n.length;s!==r;++s)n[s].setValue(t,e)}bind(){let t=this._bindings;for(let e=this._targetGroup.nCachedObjects_,n=t.length;e!==n;++e)t[e].bind()}unbind(){let t=this._bindings;for(let e=this._targetGroup.nCachedObjects_,n=t.length;e!==n;++e)t[e].unbind()}},$e=class i{constructor(t,e,n){this.path=e,this.parsedPath=n||i.parseTrackName(e),this.node=i.findNode(t,this.parsedPath.nodeName),this.rootNode=t,this.getValue=this._getValue_unbound,this.setValue=this._setValue_unbound}static create(t,e,n){return t&&t.isAnimationObjectGroup?new i.Composite(t,e,n):new i(t,e,n)}static sanitizeNodeName(t){return t.replace(/\s/g,"_").replace(Z1,"")}static parseTrackName(t){let e=eg.exec(t);if(e===null)throw new Error("PropertyBinding: Cannot parse trackName: "+t);let n={nodeName:e[2],objectName:e[3],objectIndex:e[4],propertyName:e[5],propertyIndex:e[6]},s=n.nodeName&&n.nodeName.lastIndexOf(".");if(s!==void 0&&s!==-1){let r=n.nodeName.substring(s+1);ng.indexOf(r)!==-1&&(n.nodeName=n.nodeName.substring(0,s),n.objectName=r)}if(n.propertyName===null||n.propertyName.length===0)throw new Error("PropertyBinding: can not parse propertyName from trackName: "+t);return n}static findNode(t,e){if(e===void 0||e===""||e==="."||e===-1||e===t.name||e===t.uuid)return t;if(t.skeleton){let n=t.skeleton.getBoneByName(e);if(n!==void 0)return n}if(t.children){let n=function(r){for(let o=0;o<r.length;o++){let a=r[o];if(a.name===e||a.uuid===e)return a;let l=n(a.children);if(l)return l}return null},s=n(t.children);if(s)return s}return null}_getValue_unavailable(){}_setValue_unavailable(){}_getValue_direct(t,e){t[e]=this.targetObject[this.propertyName]}_getValue_array(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)t[e++]=n[s]}_getValue_arrayElement(t,e){t[e]=this.resolvedProperty[this.propertyIndex]}_getValue_toArray(t,e){this.resolvedProperty.toArray(t,e)}_setValue_direct(t,e){this.targetObject[this.propertyName]=t[e]}_setValue_direct_setNeedsUpdate(t,e){this.targetObject[this.propertyName]=t[e],this.targetObject.needsUpdate=!0}_setValue_direct_setMatrixWorldNeedsUpdate(t,e){this.targetObject[this.propertyName]=t[e],this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_array(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++]}_setValue_array_setNeedsUpdate(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++];this.targetObject.needsUpdate=!0}_setValue_array_setMatrixWorldNeedsUpdate(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++];this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_arrayElement(t,e){this.resolvedProperty[this.propertyIndex]=t[e]}_setValue_arrayElement_setNeedsUpdate(t,e){this.resolvedProperty[this.propertyIndex]=t[e],this.targetObject.needsUpdate=!0}_setValue_arrayElement_setMatrixWorldNeedsUpdate(t,e){this.resolvedProperty[this.propertyIndex]=t[e],this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_fromArray(t,e){this.resolvedProperty.fromArray(t,e)}_setValue_fromArray_setNeedsUpdate(t,e){this.resolvedProperty.fromArray(t,e),this.targetObject.needsUpdate=!0}_setValue_fromArray_setMatrixWorldNeedsUpdate(t,e){this.resolvedProperty.fromArray(t,e),this.targetObject.matrixWorldNeedsUpdate=!0}_getValue_unbound(t,e){this.bind(),this.getValue(t,e)}_setValue_unbound(t,e){this.bind(),this.setValue(t,e)}bind(){let t=this.node,e=this.parsedPath,n=e.objectName,s=e.propertyName,r=e.propertyIndex;if(t||(t=i.findNode(this.rootNode,e.nodeName),this.node=t),this.getValue=this._getValue_unavailable,this.setValue=this._setValue_unavailable,!t){console.warn("THREE.PropertyBinding: No target node found for track: "+this.path+".");return}if(n){let c=e.objectIndex;switch(n){case"materials":if(!t.material){console.error("THREE.PropertyBinding: Can not bind to material as node does not have a material.",this);return}if(!t.material.materials){console.error("THREE.PropertyBinding: Can not bind to material.materials as node.material does not have a materials array.",this);return}t=t.material.materials;break;case"bones":if(!t.skeleton){console.error("THREE.PropertyBinding: Can not bind to bones as node does not have a skeleton.",this);return}t=t.skeleton.bones;for(let h=0;h<t.length;h++)if(t[h].name===c){c=h;break}break;case"map":if("map"in t){t=t.map;break}if(!t.material){console.error("THREE.PropertyBinding: Can not bind to material as node does not have a material.",this);return}if(!t.material.map){console.error("THREE.PropertyBinding: Can not bind to material.map as node.material does not have a map.",this);return}t=t.material.map;break;default:if(t[n]===void 0){console.error("THREE.PropertyBinding: Can not bind to objectName of node undefined.",this);return}t=t[n]}if(c!==void 0){if(t[c]===void 0){console.error("THREE.PropertyBinding: Trying to bind to objectIndex of objectName, but is undefined.",this,t);return}t=t[c]}}let o=t[s];if(o===void 0){let c=e.nodeName;console.error("THREE.PropertyBinding: Trying to update property for track: "+c+"."+s+" but it wasn't found.",t);return}let a=this.Versioning.None;this.targetObject=t,t.isMaterial===!0?a=this.Versioning.NeedsUpdate:t.isObject3D===!0&&(a=this.Versioning.MatrixWorldNeedsUpdate);let l=this.BindingType.Direct;if(r!==void 0){if(s==="morphTargetInfluences"){if(!t.geometry){console.error("THREE.PropertyBinding: Can not bind to morphTargetInfluences because node does not have a geometry.",this);return}if(!t.geometry.morphAttributes){console.error("THREE.PropertyBinding: Can not bind to morphTargetInfluences because node does not have a geometry.morphAttributes.",this);return}t.morphTargetDictionary[r]!==void 0&&(r=t.morphTargetDictionary[r])}l=this.BindingType.ArrayElement,this.resolvedProperty=o,this.propertyIndex=r}else o.fromArray!==void 0&&o.toArray!==void 0?(l=this.BindingType.HasFromToArray,this.resolvedProperty=o):Array.isArray(o)?(l=this.BindingType.EntireArray,this.resolvedProperty=o):this.propertyName=s;this.getValue=this.GetterByBindingType[l],this.setValue=this.SetterByBindingTypeAndVersioning[l][a]}unbind(){this.node=null,this.getValue=this._getValue_unbound,this.setValue=this._setValue_unbound}};$e.Composite=iu;$e.prototype.BindingType={Direct:0,EntireArray:1,ArrayElement:2,HasFromToArray:3};$e.prototype.Versioning={None:0,NeedsUpdate:1,MatrixWorldNeedsUpdate:2};$e.prototype.GetterByBindingType=[$e.prototype._getValue_direct,$e.prototype._getValue_array,$e.prototype._getValue_arrayElement,$e.prototype._getValue_toArray];$e.prototype.SetterByBindingTypeAndVersioning=[[$e.prototype._setValue_direct,$e.prototype._setValue_direct_setNeedsUpdate,$e.prototype._setValue_direct_setMatrixWorldNeedsUpdate],[$e.prototype._setValue_array,$e.prototype._setValue_array_setNeedsUpdate,$e.prototype._setValue_array_setMatrixWorldNeedsUpdate],[$e.prototype._setValue_arrayElement,$e.prototype._setValue_arrayElement_setNeedsUpdate,$e.prototype._setValue_arrayElement_setMatrixWorldNeedsUpdate],[$e.prototype._setValue_fromArray,$e.prototype._setValue_fromArray_setNeedsUpdate,$e.prototype._setValue_fromArray_setMatrixWorldNeedsUpdate]];var O_=new Float32Array(1);var ad=new Ge,ja=class{constructor(t,e,n=0,s=1/0){this.ray=new Da(t,e),this.near=n,this.far=s,this.camera=null,this.layers=new Fo,this.params={Mesh:{},Line:{threshold:1},LOD:{},Points:{threshold:1},Sprite:{}}}set(t,e){this.ray.set(t,e)}setFromCamera(t,e){e.isPerspectiveCamera?(this.ray.origin.setFromMatrixPosition(e.matrixWorld),this.ray.direction.set(t.x,t.y,.5).unproject(e).sub(this.ray.origin).normalize(),this.camera=e):e.isOrthographicCamera?(this.ray.origin.set(t.x,t.y,(e.near+e.far)/(e.near-e.far)).unproject(e),this.ray.direction.set(0,0,-1).transformDirection(e.matrixWorld),this.camera=e):console.error("THREE.Raycaster: Unsupported camera type: "+e.type)}setFromXRController(t){return ad.identity().extractRotation(t.matrixWorld),this.ray.origin.setFromMatrixPosition(t.matrixWorld),this.ray.direction.set(0,0,-1).applyMatrix4(ad),this}intersectObject(t,e=!0,n=[]){return su(t,this,n,e),n.sort(ld),n}intersectObjects(t,e=!0,n=[]){for(let s=0,r=t.length;s<r;s++)su(t[s],this,n,e);return n.sort(ld),n}};function ld(i,t){return i.distance-t.distance}function su(i,t,e,n){let s=!0;if(i.layers.test(t.layers)&&i.raycast(t,e)===!1&&(s=!1),s===!0&&n===!0){let r=i.children;for(let o=0,a=r.length;o<a;o++)su(r[o],t,e,!0)}}var cd=new gt,tl=class{constructor(t=new gt(1/0,1/0),e=new gt(-1/0,-1/0)){this.isBox2=!0,this.min=t,this.max=e}set(t,e){return this.min.copy(t),this.max.copy(e),this}setFromPoints(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e++)this.expandByPoint(t[e]);return this}setFromCenterAndSize(t,e){let n=cd.copy(e).multiplyScalar(.5);return this.min.copy(t).sub(n),this.max.copy(t).add(n),this}clone(){return new this.constructor().copy(this)}copy(t){return this.min.copy(t.min),this.max.copy(t.max),this}makeEmpty(){return this.min.x=this.min.y=1/0,this.max.x=this.max.y=-1/0,this}isEmpty(){return this.max.x<this.min.x||this.max.y<this.min.y}getCenter(t){return this.isEmpty()?t.set(0,0):t.addVectors(this.min,this.max).multiplyScalar(.5)}getSize(t){return this.isEmpty()?t.set(0,0):t.subVectors(this.max,this.min)}expandByPoint(t){return this.min.min(t),this.max.max(t),this}expandByVector(t){return this.min.sub(t),this.max.add(t),this}expandByScalar(t){return this.min.addScalar(-t),this.max.addScalar(t),this}containsPoint(t){return t.x>=this.min.x&&t.x<=this.max.x&&t.y>=this.min.y&&t.y<=this.max.y}containsBox(t){return this.min.x<=t.min.x&&t.max.x<=this.max.x&&this.min.y<=t.min.y&&t.max.y<=this.max.y}getParameter(t,e){return e.set((t.x-this.min.x)/(this.max.x-this.min.x),(t.y-this.min.y)/(this.max.y-this.min.y))}intersectsBox(t){return t.max.x>=this.min.x&&t.min.x<=this.max.x&&t.max.y>=this.min.y&&t.min.y<=this.max.y}clampPoint(t,e){return e.copy(t).clamp(this.min,this.max)}distanceToPoint(t){return this.clampPoint(t,cd).distanceTo(t)}intersect(t){return this.min.max(t.min),this.max.min(t.max),this.isEmpty()&&this.makeEmpty(),this}union(t){return this.min.min(t.min),this.max.max(t.max),this}translate(t){return this.min.add(t),this.max.add(t),this}equals(t){return t.min.equals(this.min)&&t.max.equals(this.max)}};var Vi=class{constructor(){this.type="ShapePath",this.color=new ce,this.subPaths=[],this.currentPath=null}moveTo(t,e){return this.currentPath=new vi,this.subPaths.push(this.currentPath),this.currentPath.moveTo(t,e),this}lineTo(t,e){return this.currentPath.lineTo(t,e),this}quadraticCurveTo(t,e,n,s){return this.currentPath.quadraticCurveTo(t,e,n,s),this}bezierCurveTo(t,e,n,s,r,o){return this.currentPath.bezierCurveTo(t,e,n,s,r,o),this}splineThru(t){return this.currentPath.splineThru(t),this}toShapes(t){function e(d){let R=[];for(let _=0,M=d.length;_<M;_++){let C=d[_],A=new Zn;A.curves=C.curves,R.push(A)}return R}function n(d,R){let _=R.length,M=!1;for(let C=_-1,A=0;A<_;C=A++){let w=R[C],L=R[A],v=L.x-w.x,x=L.y-w.y;if(Math.abs(x)>Number.EPSILON){if(x<0&&(w=R[A],v=-v,L=R[C],x=-x),d.y<w.y||d.y>L.y)continue;if(d.y===w.y){if(d.x===w.x)return!0}else{let U=x*(d.x-w.x)-v*(d.y-w.y);if(U===0)return!0;if(U<0)continue;M=!M}}else{if(d.y!==w.y)continue;if(L.x<=d.x&&d.x<=w.x||w.x<=d.x&&d.x<=L.x)return!0}}return M}let s=Ei.isClockWise,r=this.subPaths;if(r.length===0)return[];let o,a,l,c=[];if(r.length===1)return a=r[0],l=new Zn,l.curves=a.curves,c.push(l),c;let h=!s(r[0].getPoints());h=t?!h:h;let u=[],f=[],p=[],g=0,y;f[g]=void 0,p[g]=[];for(let d=0,R=r.length;d<R;d++)a=r[d],y=a.getPoints(),o=s(y),o=t?!o:o,o?(!h&&f[g]&&g++,f[g]={s:new Zn,p:y},f[g].s.curves=a.curves,h&&g++,p[g]=[]):p[g].push({h:a,p:y[0]});if(!f[0])return e(r);if(f.length>1){let d=!1,R=0;for(let _=0,M=f.length;_<M;_++)u[_]=[];for(let _=0,M=f.length;_<M;_++){let C=p[_];for(let A=0;A<C.length;A++){let w=C[A],L=!0;for(let v=0;v<f.length;v++)n(w.p,f[v].p)&&(_!==v&&R++,L?(L=!1,u[v].push(w)):d=!0);L&&u[_].push(w)}}R>0&&d===!1&&(p=u)}let m;for(let d=0,R=f.length;d<R;d++){l=f[d].s,c.push(l),m=p[d];for(let _=0,M=m.length;_<M;_++)l.holes.push(m[_].h)}return c}};function Pu(i,t,e,n){let s=ig(n);switch(e){case pu:return i*t;case gu:return i*t;case yu:return i*t*2;case Zc:return i*t/s.components*s.byteLength;case $c:return i*t/s.components*s.byteLength;case vu:return i*t*2/s.components*s.byteLength;case Kc:return i*t*2/s.components*s.byteLength;case mu:return i*t*3/s.components*s.byteLength;case Ai:return i*t*4/s.components*s.byteLength;case Jc:return i*t*4/s.components*s.byteLength;case il:case sl:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*8;case rl:case ol:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case t0:case n0:return Math.max(i,16)*Math.max(t,8)/4;case jc:case e0:return Math.max(i,8)*Math.max(t,8)/2;case i0:case s0:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*8;case r0:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case o0:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case a0:return Math.floor((i+4)/5)*Math.floor((t+3)/4)*16;case l0:return Math.floor((i+4)/5)*Math.floor((t+4)/5)*16;case c0:return Math.floor((i+5)/6)*Math.floor((t+4)/5)*16;case h0:return Math.floor((i+5)/6)*Math.floor((t+5)/6)*16;case u0:return Math.floor((i+7)/8)*Math.floor((t+4)/5)*16;case f0:return Math.floor((i+7)/8)*Math.floor((t+5)/6)*16;case d0:return Math.floor((i+7)/8)*Math.floor((t+7)/8)*16;case p0:return Math.floor((i+9)/10)*Math.floor((t+4)/5)*16;case m0:return Math.floor((i+9)/10)*Math.floor((t+5)/6)*16;case g0:return Math.floor((i+9)/10)*Math.floor((t+7)/8)*16;case y0:return Math.floor((i+9)/10)*Math.floor((t+9)/10)*16;case v0:return Math.floor((i+11)/12)*Math.floor((t+9)/10)*16;case _0:return Math.floor((i+11)/12)*Math.floor((t+11)/12)*16;case al:case x0:case M0:return Math.ceil(i/4)*Math.ceil(t/4)*16;case _u:case b0:return Math.ceil(i/4)*Math.ceil(t/4)*8;case S0:case E0:return Math.ceil(i/4)*Math.ceil(t/4)*16}throw new Error(`Unable to determine texture byte length for ${e} format.`)}function ig(i){switch(i){case as:case uu:return{byteLength:1,components:1};case Go:case fu:case lr:return{byteLength:2,components:1};case qc:case Yc:return{byteLength:2,components:4};case ar:case Xc:case Gi:return{byteLength:4,components:1};case du:return{byteLength:4,components:3}}throw new Error(`Unknown texture type ${i}.`)}typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("register",{detail:{revision:"174"}}));typeof window<"u"&&(window.__THREE__?console.warn("WARNING: Multiple instances of Three.js being imported."):window.__THREE__="174");function Pp(){let i=null,t=!1,e=null,n=null;function s(r,o){e(r,o),n=i.requestAnimationFrame(s)}return{start:function(){t!==!0&&e!==null&&(n=i.requestAnimationFrame(s),t=!0)},stop:function(){i.cancelAnimationFrame(n),t=!1},setAnimationLoop:function(r){e=r},setContext:function(r){i=r}}}function hg(i){let t=new WeakMap;function e(a,l){let c=a.array,h=a.usage,u=c.byteLength,f=i.createBuffer();i.bindBuffer(l,f),i.bufferData(l,c,h),a.onUploadCallback();let p;if(c instanceof Float32Array)p=i.FLOAT;else if(c instanceof Uint16Array)a.isFloat16BufferAttribute?p=i.HALF_FLOAT:p=i.UNSIGNED_SHORT;else if(c instanceof Int16Array)p=i.SHORT;else if(c instanceof Uint32Array)p=i.UNSIGNED_INT;else if(c instanceof Int32Array)p=i.INT;else if(c instanceof Int8Array)p=i.BYTE;else if(c instanceof Uint8Array)p=i.UNSIGNED_BYTE;else if(c instanceof Uint8ClampedArray)p=i.UNSIGNED_BYTE;else throw new Error("THREE.WebGLAttributes: Unsupported buffer data format: "+c);return{buffer:f,type:p,bytesPerElement:c.BYTES_PER_ELEMENT,version:a.version,size:u}}function n(a,l,c){let h=l.array,u=l.updateRanges;if(i.bindBuffer(c,a),u.length===0)i.bufferSubData(c,0,h);else{u.sort((p,g)=>p.start-g.start);let f=0;for(let p=1;p<u.length;p++){let g=u[f],y=u[p];y.start<=g.start+g.count+1?g.count=Math.max(g.count,y.start+y.count-g.start):(++f,u[f]=y)}u.length=f+1;for(let p=0,g=u.length;p<g;p++){let y=u[p];i.bufferSubData(c,y.start*h.BYTES_PER_ELEMENT,h,y.start,y.count)}l.clearUpdateRanges()}l.onUploadCallback()}function s(a){return a.isInterleavedBufferAttribute&&(a=a.data),t.get(a)}function r(a){a.isInterleavedBufferAttribute&&(a=a.data);let l=t.get(a);l&&(i.deleteBuffer(l.buffer),t.delete(a))}function o(a,l){if(a.isInterleavedBufferAttribute&&(a=a.data),a.isGLBufferAttribute){let h=t.get(a);(!h||h.version<a.version)&&t.set(a,{buffer:a.buffer,type:a.type,bytesPerElement:a.elementSize,version:a.version});return}let c=t.get(a);if(c===void 0)t.set(a,e(a,l));else if(c.version<a.version){if(c.size!==a.array.byteLength)throw new Error("THREE.WebGLAttributes: The size of the buffer attribute's array buffer does not match the original size. Resizing buffer attributes is not supported.");n(c.buffer,a,l),c.version=a.version}}return{get:s,remove:r,update:o}}var ug=`#ifdef USE_ALPHAHASH
	if ( diffuseColor.a < getAlphaHashThreshold( vPosition ) ) discard;
#endif`,fg=`#ifdef USE_ALPHAHASH
	const float ALPHA_HASH_SCALE = 0.05;
	float hash2D( vec2 value ) {
		return fract( 1.0e4 * sin( 17.0 * value.x + 0.1 * value.y ) * ( 0.1 + abs( sin( 13.0 * value.y + value.x ) ) ) );
	}
	float hash3D( vec3 value ) {
		return hash2D( vec2( hash2D( value.xy ), value.z ) );
	}
	float getAlphaHashThreshold( vec3 position ) {
		float maxDeriv = max(
			length( dFdx( position.xyz ) ),
			length( dFdy( position.xyz ) )
		);
		float pixScale = 1.0 / ( ALPHA_HASH_SCALE * maxDeriv );
		vec2 pixScales = vec2(
			exp2( floor( log2( pixScale ) ) ),
			exp2( ceil( log2( pixScale ) ) )
		);
		vec2 alpha = vec2(
			hash3D( floor( pixScales.x * position.xyz ) ),
			hash3D( floor( pixScales.y * position.xyz ) )
		);
		float lerpFactor = fract( log2( pixScale ) );
		float x = ( 1.0 - lerpFactor ) * alpha.x + lerpFactor * alpha.y;
		float a = min( lerpFactor, 1.0 - lerpFactor );
		vec3 cases = vec3(
			x * x / ( 2.0 * a * ( 1.0 - a ) ),
			( x - 0.5 * a ) / ( 1.0 - a ),
			1.0 - ( ( 1.0 - x ) * ( 1.0 - x ) / ( 2.0 * a * ( 1.0 - a ) ) )
		);
		float threshold = ( x < ( 1.0 - a ) )
			? ( ( x < a ) ? cases.x : cases.y )
			: cases.z;
		return clamp( threshold , 1.0e-6, 1.0 );
	}
#endif`,dg=`#ifdef USE_ALPHAMAP
	diffuseColor.a *= texture2D( alphaMap, vAlphaMapUv ).g;
#endif`,pg=`#ifdef USE_ALPHAMAP
	uniform sampler2D alphaMap;
#endif`,mg=`#ifdef USE_ALPHATEST
	#ifdef ALPHA_TO_COVERAGE
	diffuseColor.a = smoothstep( alphaTest, alphaTest + fwidth( diffuseColor.a ), diffuseColor.a );
	if ( diffuseColor.a == 0.0 ) discard;
	#else
	if ( diffuseColor.a < alphaTest ) discard;
	#endif
#endif`,gg=`#ifdef USE_ALPHATEST
	uniform float alphaTest;
#endif`,yg=`#ifdef USE_AOMAP
	float ambientOcclusion = ( texture2D( aoMap, vAoMapUv ).r - 1.0 ) * aoMapIntensity + 1.0;
	reflectedLight.indirectDiffuse *= ambientOcclusion;
	#if defined( USE_CLEARCOAT ) 
		clearcoatSpecularIndirect *= ambientOcclusion;
	#endif
	#if defined( USE_SHEEN ) 
		sheenSpecularIndirect *= ambientOcclusion;
	#endif
	#if defined( USE_ENVMAP ) && defined( STANDARD )
		float dotNV = saturate( dot( geometryNormal, geometryViewDir ) );
		reflectedLight.indirectSpecular *= computeSpecularOcclusion( dotNV, ambientOcclusion, material.roughness );
	#endif
#endif`,vg=`#ifdef USE_AOMAP
	uniform sampler2D aoMap;
	uniform float aoMapIntensity;
#endif`,_g=`#ifdef USE_BATCHING
	#if ! defined( GL_ANGLE_multi_draw )
	#define gl_DrawID _gl_DrawID
	uniform int _gl_DrawID;
	#endif
	uniform highp sampler2D batchingTexture;
	uniform highp usampler2D batchingIdTexture;
	mat4 getBatchingMatrix( const in float i ) {
		int size = textureSize( batchingTexture, 0 ).x;
		int j = int( i ) * 4;
		int x = j % size;
		int y = j / size;
		vec4 v1 = texelFetch( batchingTexture, ivec2( x, y ), 0 );
		vec4 v2 = texelFetch( batchingTexture, ivec2( x + 1, y ), 0 );
		vec4 v3 = texelFetch( batchingTexture, ivec2( x + 2, y ), 0 );
		vec4 v4 = texelFetch( batchingTexture, ivec2( x + 3, y ), 0 );
		return mat4( v1, v2, v3, v4 );
	}
	float getIndirectIndex( const in int i ) {
		int size = textureSize( batchingIdTexture, 0 ).x;
		int x = i % size;
		int y = i / size;
		return float( texelFetch( batchingIdTexture, ivec2( x, y ), 0 ).r );
	}
#endif
#ifdef USE_BATCHING_COLOR
	uniform sampler2D batchingColorTexture;
	vec3 getBatchingColor( const in float i ) {
		int size = textureSize( batchingColorTexture, 0 ).x;
		int j = int( i );
		int x = j % size;
		int y = j / size;
		return texelFetch( batchingColorTexture, ivec2( x, y ), 0 ).rgb;
	}
#endif`,xg=`#ifdef USE_BATCHING
	mat4 batchingMatrix = getBatchingMatrix( getIndirectIndex( gl_DrawID ) );
#endif`,Mg=`vec3 transformed = vec3( position );
#ifdef USE_ALPHAHASH
	vPosition = vec3( position );
#endif`,bg=`vec3 objectNormal = vec3( normal );
#ifdef USE_TANGENT
	vec3 objectTangent = vec3( tangent.xyz );
#endif`,Sg=`float G_BlinnPhong_Implicit( ) {
	return 0.25;
}
float D_BlinnPhong( const in float shininess, const in float dotNH ) {
	return RECIPROCAL_PI * ( shininess * 0.5 + 1.0 ) * pow( dotNH, shininess );
}
vec3 BRDF_BlinnPhong( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, const in vec3 specularColor, const in float shininess ) {
	vec3 halfDir = normalize( lightDir + viewDir );
	float dotNH = saturate( dot( normal, halfDir ) );
	float dotVH = saturate( dot( viewDir, halfDir ) );
	vec3 F = F_Schlick( specularColor, 1.0, dotVH );
	float G = G_BlinnPhong_Implicit( );
	float D = D_BlinnPhong( shininess, dotNH );
	return F * ( G * D );
} // validated`,Eg=`#ifdef USE_IRIDESCENCE
	const mat3 XYZ_TO_REC709 = mat3(
		 3.2404542, -0.9692660,  0.0556434,
		-1.5371385,  1.8760108, -0.2040259,
		-0.4985314,  0.0415560,  1.0572252
	);
	vec3 Fresnel0ToIor( vec3 fresnel0 ) {
		vec3 sqrtF0 = sqrt( fresnel0 );
		return ( vec3( 1.0 ) + sqrtF0 ) / ( vec3( 1.0 ) - sqrtF0 );
	}
	vec3 IorToFresnel0( vec3 transmittedIor, float incidentIor ) {
		return pow2( ( transmittedIor - vec3( incidentIor ) ) / ( transmittedIor + vec3( incidentIor ) ) );
	}
	float IorToFresnel0( float transmittedIor, float incidentIor ) {
		return pow2( ( transmittedIor - incidentIor ) / ( transmittedIor + incidentIor ));
	}
	vec3 evalSensitivity( float OPD, vec3 shift ) {
		float phase = 2.0 * PI * OPD * 1.0e-9;
		vec3 val = vec3( 5.4856e-13, 4.4201e-13, 5.2481e-13 );
		vec3 pos = vec3( 1.6810e+06, 1.7953e+06, 2.2084e+06 );
		vec3 var = vec3( 4.3278e+09, 9.3046e+09, 6.6121e+09 );
		vec3 xyz = val * sqrt( 2.0 * PI * var ) * cos( pos * phase + shift ) * exp( - pow2( phase ) * var );
		xyz.x += 9.7470e-14 * sqrt( 2.0 * PI * 4.5282e+09 ) * cos( 2.2399e+06 * phase + shift[ 0 ] ) * exp( - 4.5282e+09 * pow2( phase ) );
		xyz /= 1.0685e-7;
		vec3 rgb = XYZ_TO_REC709 * xyz;
		return rgb;
	}
	vec3 evalIridescence( float outsideIOR, float eta2, float cosTheta1, float thinFilmThickness, vec3 baseF0 ) {
		vec3 I;
		float iridescenceIOR = mix( outsideIOR, eta2, smoothstep( 0.0, 0.03, thinFilmThickness ) );
		float sinTheta2Sq = pow2( outsideIOR / iridescenceIOR ) * ( 1.0 - pow2( cosTheta1 ) );
		float cosTheta2Sq = 1.0 - sinTheta2Sq;
		if ( cosTheta2Sq < 0.0 ) {
			return vec3( 1.0 );
		}
		float cosTheta2 = sqrt( cosTheta2Sq );
		float R0 = IorToFresnel0( iridescenceIOR, outsideIOR );
		float R12 = F_Schlick( R0, 1.0, cosTheta1 );
		float T121 = 1.0 - R12;
		float phi12 = 0.0;
		if ( iridescenceIOR < outsideIOR ) phi12 = PI;
		float phi21 = PI - phi12;
		vec3 baseIOR = Fresnel0ToIor( clamp( baseF0, 0.0, 0.9999 ) );		vec3 R1 = IorToFresnel0( baseIOR, iridescenceIOR );
		vec3 R23 = F_Schlick( R1, 1.0, cosTheta2 );
		vec3 phi23 = vec3( 0.0 );
		if ( baseIOR[ 0 ] < iridescenceIOR ) phi23[ 0 ] = PI;
		if ( baseIOR[ 1 ] < iridescenceIOR ) phi23[ 1 ] = PI;
		if ( baseIOR[ 2 ] < iridescenceIOR ) phi23[ 2 ] = PI;
		float OPD = 2.0 * iridescenceIOR * thinFilmThickness * cosTheta2;
		vec3 phi = vec3( phi21 ) + phi23;
		vec3 R123 = clamp( R12 * R23, 1e-5, 0.9999 );
		vec3 r123 = sqrt( R123 );
		vec3 Rs = pow2( T121 ) * R23 / ( vec3( 1.0 ) - R123 );
		vec3 C0 = R12 + Rs;
		I = C0;
		vec3 Cm = Rs - T121;
		for ( int m = 1; m <= 2; ++ m ) {
			Cm *= r123;
			vec3 Sm = 2.0 * evalSensitivity( float( m ) * OPD, float( m ) * phi );
			I += Cm * Sm;
		}
		return max( I, vec3( 0.0 ) );
	}
#endif`,wg=`#ifdef USE_BUMPMAP
	uniform sampler2D bumpMap;
	uniform float bumpScale;
	vec2 dHdxy_fwd() {
		vec2 dSTdx = dFdx( vBumpMapUv );
		vec2 dSTdy = dFdy( vBumpMapUv );
		float Hll = bumpScale * texture2D( bumpMap, vBumpMapUv ).x;
		float dBx = bumpScale * texture2D( bumpMap, vBumpMapUv + dSTdx ).x - Hll;
		float dBy = bumpScale * texture2D( bumpMap, vBumpMapUv + dSTdy ).x - Hll;
		return vec2( dBx, dBy );
	}
	vec3 perturbNormalArb( vec3 surf_pos, vec3 surf_norm, vec2 dHdxy, float faceDirection ) {
		vec3 vSigmaX = normalize( dFdx( surf_pos.xyz ) );
		vec3 vSigmaY = normalize( dFdy( surf_pos.xyz ) );
		vec3 vN = surf_norm;
		vec3 R1 = cross( vSigmaY, vN );
		vec3 R2 = cross( vN, vSigmaX );
		float fDet = dot( vSigmaX, R1 ) * faceDirection;
		vec3 vGrad = sign( fDet ) * ( dHdxy.x * R1 + dHdxy.y * R2 );
		return normalize( abs( fDet ) * surf_norm - vGrad );
	}
#endif`,Tg=`#if NUM_CLIPPING_PLANES > 0
	vec4 plane;
	#ifdef ALPHA_TO_COVERAGE
		float distanceToPlane, distanceGradient;
		float clipOpacity = 1.0;
		#pragma unroll_loop_start
		for ( int i = 0; i < UNION_CLIPPING_PLANES; i ++ ) {
			plane = clippingPlanes[ i ];
			distanceToPlane = - dot( vClipPosition, plane.xyz ) + plane.w;
			distanceGradient = fwidth( distanceToPlane ) / 2.0;
			clipOpacity *= smoothstep( - distanceGradient, distanceGradient, distanceToPlane );
			if ( clipOpacity == 0.0 ) discard;
		}
		#pragma unroll_loop_end
		#if UNION_CLIPPING_PLANES < NUM_CLIPPING_PLANES
			float unionClipOpacity = 1.0;
			#pragma unroll_loop_start
			for ( int i = UNION_CLIPPING_PLANES; i < NUM_CLIPPING_PLANES; i ++ ) {
				plane = clippingPlanes[ i ];
				distanceToPlane = - dot( vClipPosition, plane.xyz ) + plane.w;
				distanceGradient = fwidth( distanceToPlane ) / 2.0;
				unionClipOpacity *= 1.0 - smoothstep( - distanceGradient, distanceGradient, distanceToPlane );
			}
			#pragma unroll_loop_end
			clipOpacity *= 1.0 - unionClipOpacity;
		#endif
		diffuseColor.a *= clipOpacity;
		if ( diffuseColor.a == 0.0 ) discard;
	#else
		#pragma unroll_loop_start
		for ( int i = 0; i < UNION_CLIPPING_PLANES; i ++ ) {
			plane = clippingPlanes[ i ];
			if ( dot( vClipPosition, plane.xyz ) > plane.w ) discard;
		}
		#pragma unroll_loop_end
		#if UNION_CLIPPING_PLANES < NUM_CLIPPING_PLANES
			bool clipped = true;
			#pragma unroll_loop_start
			for ( int i = UNION_CLIPPING_PLANES; i < NUM_CLIPPING_PLANES; i ++ ) {
				plane = clippingPlanes[ i ];
				clipped = ( dot( vClipPosition, plane.xyz ) > plane.w ) && clipped;
			}
			#pragma unroll_loop_end
			if ( clipped ) discard;
		#endif
	#endif
#endif`,Ag=`#if NUM_CLIPPING_PLANES > 0
	varying vec3 vClipPosition;
	uniform vec4 clippingPlanes[ NUM_CLIPPING_PLANES ];
#endif`,Rg=`#if NUM_CLIPPING_PLANES > 0
	varying vec3 vClipPosition;
#endif`,Cg=`#if NUM_CLIPPING_PLANES > 0
	vClipPosition = - mvPosition.xyz;
#endif`,Pg=`#if defined( USE_COLOR_ALPHA )
	diffuseColor *= vColor;
#elif defined( USE_COLOR )
	diffuseColor.rgb *= vColor;
#endif`,Ig=`#if defined( USE_COLOR_ALPHA )
	varying vec4 vColor;
#elif defined( USE_COLOR )
	varying vec3 vColor;
#endif`,Lg=`#if defined( USE_COLOR_ALPHA )
	varying vec4 vColor;
#elif defined( USE_COLOR ) || defined( USE_INSTANCING_COLOR ) || defined( USE_BATCHING_COLOR )
	varying vec3 vColor;
#endif`,Dg=`#if defined( USE_COLOR_ALPHA )
	vColor = vec4( 1.0 );
#elif defined( USE_COLOR ) || defined( USE_INSTANCING_COLOR ) || defined( USE_BATCHING_COLOR )
	vColor = vec3( 1.0 );
#endif
#ifdef USE_COLOR
	vColor *= color;
#endif
#ifdef USE_INSTANCING_COLOR
	vColor.xyz *= instanceColor.xyz;
#endif
#ifdef USE_BATCHING_COLOR
	vec3 batchingColor = getBatchingColor( getIndirectIndex( gl_DrawID ) );
	vColor.xyz *= batchingColor.xyz;
#endif`,Ng=`#define PI 3.141592653589793
#define PI2 6.283185307179586
#define PI_HALF 1.5707963267948966
#define RECIPROCAL_PI 0.3183098861837907
#define RECIPROCAL_PI2 0.15915494309189535
#define EPSILON 1e-6
#ifndef saturate
#define saturate( a ) clamp( a, 0.0, 1.0 )
#endif
#define whiteComplement( a ) ( 1.0 - saturate( a ) )
float pow2( const in float x ) { return x*x; }
vec3 pow2( const in vec3 x ) { return x*x; }
float pow3( const in float x ) { return x*x*x; }
float pow4( const in float x ) { float x2 = x*x; return x2*x2; }
float max3( const in vec3 v ) { return max( max( v.x, v.y ), v.z ); }
float average( const in vec3 v ) { return dot( v, vec3( 0.3333333 ) ); }
highp float rand( const in vec2 uv ) {
	const highp float a = 12.9898, b = 78.233, c = 43758.5453;
	highp float dt = dot( uv.xy, vec2( a,b ) ), sn = mod( dt, PI );
	return fract( sin( sn ) * c );
}
#ifdef HIGH_PRECISION
	float precisionSafeLength( vec3 v ) { return length( v ); }
#else
	float precisionSafeLength( vec3 v ) {
		float maxComponent = max3( abs( v ) );
		return length( v / maxComponent ) * maxComponent;
	}
#endif
struct IncidentLight {
	vec3 color;
	vec3 direction;
	bool visible;
};
struct ReflectedLight {
	vec3 directDiffuse;
	vec3 directSpecular;
	vec3 indirectDiffuse;
	vec3 indirectSpecular;
};
#ifdef USE_ALPHAHASH
	varying vec3 vPosition;
#endif
vec3 transformDirection( in vec3 dir, in mat4 matrix ) {
	return normalize( ( matrix * vec4( dir, 0.0 ) ).xyz );
}
vec3 inverseTransformDirection( in vec3 dir, in mat4 matrix ) {
	return normalize( ( vec4( dir, 0.0 ) * matrix ).xyz );
}
mat3 transposeMat3( const in mat3 m ) {
	mat3 tmp;
	tmp[ 0 ] = vec3( m[ 0 ].x, m[ 1 ].x, m[ 2 ].x );
	tmp[ 1 ] = vec3( m[ 0 ].y, m[ 1 ].y, m[ 2 ].y );
	tmp[ 2 ] = vec3( m[ 0 ].z, m[ 1 ].z, m[ 2 ].z );
	return tmp;
}
bool isPerspectiveMatrix( mat4 m ) {
	return m[ 2 ][ 3 ] == - 1.0;
}
vec2 equirectUv( in vec3 dir ) {
	float u = atan( dir.z, dir.x ) * RECIPROCAL_PI2 + 0.5;
	float v = asin( clamp( dir.y, - 1.0, 1.0 ) ) * RECIPROCAL_PI + 0.5;
	return vec2( u, v );
}
vec3 BRDF_Lambert( const in vec3 diffuseColor ) {
	return RECIPROCAL_PI * diffuseColor;
}
vec3 F_Schlick( const in vec3 f0, const in float f90, const in float dotVH ) {
	float fresnel = exp2( ( - 5.55473 * dotVH - 6.98316 ) * dotVH );
	return f0 * ( 1.0 - fresnel ) + ( f90 * fresnel );
}
float F_Schlick( const in float f0, const in float f90, const in float dotVH ) {
	float fresnel = exp2( ( - 5.55473 * dotVH - 6.98316 ) * dotVH );
	return f0 * ( 1.0 - fresnel ) + ( f90 * fresnel );
} // validated`,Ug=`#ifdef ENVMAP_TYPE_CUBE_UV
	#define cubeUV_minMipLevel 4.0
	#define cubeUV_minTileSize 16.0
	float getFace( vec3 direction ) {
		vec3 absDirection = abs( direction );
		float face = - 1.0;
		if ( absDirection.x > absDirection.z ) {
			if ( absDirection.x > absDirection.y )
				face = direction.x > 0.0 ? 0.0 : 3.0;
			else
				face = direction.y > 0.0 ? 1.0 : 4.0;
		} else {
			if ( absDirection.z > absDirection.y )
				face = direction.z > 0.0 ? 2.0 : 5.0;
			else
				face = direction.y > 0.0 ? 1.0 : 4.0;
		}
		return face;
	}
	vec2 getUV( vec3 direction, float face ) {
		vec2 uv;
		if ( face == 0.0 ) {
			uv = vec2( direction.z, direction.y ) / abs( direction.x );
		} else if ( face == 1.0 ) {
			uv = vec2( - direction.x, - direction.z ) / abs( direction.y );
		} else if ( face == 2.0 ) {
			uv = vec2( - direction.x, direction.y ) / abs( direction.z );
		} else if ( face == 3.0 ) {
			uv = vec2( - direction.z, direction.y ) / abs( direction.x );
		} else if ( face == 4.0 ) {
			uv = vec2( - direction.x, direction.z ) / abs( direction.y );
		} else {
			uv = vec2( direction.x, direction.y ) / abs( direction.z );
		}
		return 0.5 * ( uv + 1.0 );
	}
	vec3 bilinearCubeUV( sampler2D envMap, vec3 direction, float mipInt ) {
		float face = getFace( direction );
		float filterInt = max( cubeUV_minMipLevel - mipInt, 0.0 );
		mipInt = max( mipInt, cubeUV_minMipLevel );
		float faceSize = exp2( mipInt );
		highp vec2 uv = getUV( direction, face ) * ( faceSize - 2.0 ) + 1.0;
		if ( face > 2.0 ) {
			uv.y += faceSize;
			face -= 3.0;
		}
		uv.x += face * faceSize;
		uv.x += filterInt * 3.0 * cubeUV_minTileSize;
		uv.y += 4.0 * ( exp2( CUBEUV_MAX_MIP ) - faceSize );
		uv.x *= CUBEUV_TEXEL_WIDTH;
		uv.y *= CUBEUV_TEXEL_HEIGHT;
		#ifdef texture2DGradEXT
			return texture2DGradEXT( envMap, uv, vec2( 0.0 ), vec2( 0.0 ) ).rgb;
		#else
			return texture2D( envMap, uv ).rgb;
		#endif
	}
	#define cubeUV_r0 1.0
	#define cubeUV_m0 - 2.0
	#define cubeUV_r1 0.8
	#define cubeUV_m1 - 1.0
	#define cubeUV_r4 0.4
	#define cubeUV_m4 2.0
	#define cubeUV_r5 0.305
	#define cubeUV_m5 3.0
	#define cubeUV_r6 0.21
	#define cubeUV_m6 4.0
	float roughnessToMip( float roughness ) {
		float mip = 0.0;
		if ( roughness >= cubeUV_r1 ) {
			mip = ( cubeUV_r0 - roughness ) * ( cubeUV_m1 - cubeUV_m0 ) / ( cubeUV_r0 - cubeUV_r1 ) + cubeUV_m0;
		} else if ( roughness >= cubeUV_r4 ) {
			mip = ( cubeUV_r1 - roughness ) * ( cubeUV_m4 - cubeUV_m1 ) / ( cubeUV_r1 - cubeUV_r4 ) + cubeUV_m1;
		} else if ( roughness >= cubeUV_r5 ) {
			mip = ( cubeUV_r4 - roughness ) * ( cubeUV_m5 - cubeUV_m4 ) / ( cubeUV_r4 - cubeUV_r5 ) + cubeUV_m4;
		} else if ( roughness >= cubeUV_r6 ) {
			mip = ( cubeUV_r5 - roughness ) * ( cubeUV_m6 - cubeUV_m5 ) / ( cubeUV_r5 - cubeUV_r6 ) + cubeUV_m5;
		} else {
			mip = - 2.0 * log2( 1.16 * roughness );		}
		return mip;
	}
	vec4 textureCubeUV( sampler2D envMap, vec3 sampleDir, float roughness ) {
		float mip = clamp( roughnessToMip( roughness ), cubeUV_m0, CUBEUV_MAX_MIP );
		float mipF = fract( mip );
		float mipInt = floor( mip );
		vec3 color0 = bilinearCubeUV( envMap, sampleDir, mipInt );
		if ( mipF == 0.0 ) {
			return vec4( color0, 1.0 );
		} else {
			vec3 color1 = bilinearCubeUV( envMap, sampleDir, mipInt + 1.0 );
			return vec4( mix( color0, color1, mipF ), 1.0 );
		}
	}
#endif`,Fg=`vec3 transformedNormal = objectNormal;
#ifdef USE_TANGENT
	vec3 transformedTangent = objectTangent;
#endif
#ifdef USE_BATCHING
	mat3 bm = mat3( batchingMatrix );
	transformedNormal /= vec3( dot( bm[ 0 ], bm[ 0 ] ), dot( bm[ 1 ], bm[ 1 ] ), dot( bm[ 2 ], bm[ 2 ] ) );
	transformedNormal = bm * transformedNormal;
	#ifdef USE_TANGENT
		transformedTangent = bm * transformedTangent;
	#endif
#endif
#ifdef USE_INSTANCING
	mat3 im = mat3( instanceMatrix );
	transformedNormal /= vec3( dot( im[ 0 ], im[ 0 ] ), dot( im[ 1 ], im[ 1 ] ), dot( im[ 2 ], im[ 2 ] ) );
	transformedNormal = im * transformedNormal;
	#ifdef USE_TANGENT
		transformedTangent = im * transformedTangent;
	#endif
#endif
transformedNormal = normalMatrix * transformedNormal;
#ifdef FLIP_SIDED
	transformedNormal = - transformedNormal;
#endif
#ifdef USE_TANGENT
	transformedTangent = ( modelViewMatrix * vec4( transformedTangent, 0.0 ) ).xyz;
	#ifdef FLIP_SIDED
		transformedTangent = - transformedTangent;
	#endif
#endif`,Og=`#ifdef USE_DISPLACEMENTMAP
	uniform sampler2D displacementMap;
	uniform float displacementScale;
	uniform float displacementBias;
#endif`,Bg=`#ifdef USE_DISPLACEMENTMAP
	transformed += normalize( objectNormal ) * ( texture2D( displacementMap, vDisplacementMapUv ).x * displacementScale + displacementBias );
#endif`,kg=`#ifdef USE_EMISSIVEMAP
	vec4 emissiveColor = texture2D( emissiveMap, vEmissiveMapUv );
	#ifdef DECODE_VIDEO_TEXTURE_EMISSIVE
		emissiveColor = sRGBTransferEOTF( emissiveColor );
	#endif
	totalEmissiveRadiance *= emissiveColor.rgb;
#endif`,Hg=`#ifdef USE_EMISSIVEMAP
	uniform sampler2D emissiveMap;
#endif`,zg="gl_FragColor = linearToOutputTexel( gl_FragColor );",Vg=`vec4 LinearTransferOETF( in vec4 value ) {
	return value;
}
vec4 sRGBTransferEOTF( in vec4 value ) {
	return vec4( mix( pow( value.rgb * 0.9478672986 + vec3( 0.0521327014 ), vec3( 2.4 ) ), value.rgb * 0.0773993808, vec3( lessThanEqual( value.rgb, vec3( 0.04045 ) ) ) ), value.a );
}
vec4 sRGBTransferOETF( in vec4 value ) {
	return vec4( mix( pow( value.rgb, vec3( 0.41666 ) ) * 1.055 - vec3( 0.055 ), value.rgb * 12.92, vec3( lessThanEqual( value.rgb, vec3( 0.0031308 ) ) ) ), value.a );
}`,Qg=`#ifdef USE_ENVMAP
	#ifdef ENV_WORLDPOS
		vec3 cameraToFrag;
		if ( isOrthographic ) {
			cameraToFrag = normalize( vec3( - viewMatrix[ 0 ][ 2 ], - viewMatrix[ 1 ][ 2 ], - viewMatrix[ 2 ][ 2 ] ) );
		} else {
			cameraToFrag = normalize( vWorldPosition - cameraPosition );
		}
		vec3 worldNormal = inverseTransformDirection( normal, viewMatrix );
		#ifdef ENVMAP_MODE_REFLECTION
			vec3 reflectVec = reflect( cameraToFrag, worldNormal );
		#else
			vec3 reflectVec = refract( cameraToFrag, worldNormal, refractionRatio );
		#endif
	#else
		vec3 reflectVec = vReflect;
	#endif
	#ifdef ENVMAP_TYPE_CUBE
		vec4 envColor = textureCube( envMap, envMapRotation * vec3( flipEnvMap * reflectVec.x, reflectVec.yz ) );
	#else
		vec4 envColor = vec4( 0.0 );
	#endif
	#ifdef ENVMAP_BLENDING_MULTIPLY
		outgoingLight = mix( outgoingLight, outgoingLight * envColor.xyz, specularStrength * reflectivity );
	#elif defined( ENVMAP_BLENDING_MIX )
		outgoingLight = mix( outgoingLight, envColor.xyz, specularStrength * reflectivity );
	#elif defined( ENVMAP_BLENDING_ADD )
		outgoingLight += envColor.xyz * specularStrength * reflectivity;
	#endif
#endif`,Gg=`#ifdef USE_ENVMAP
	uniform float envMapIntensity;
	uniform float flipEnvMap;
	uniform mat3 envMapRotation;
	#ifdef ENVMAP_TYPE_CUBE
		uniform samplerCube envMap;
	#else
		uniform sampler2D envMap;
	#endif
	
#endif`,Wg=`#ifdef USE_ENVMAP
	uniform float reflectivity;
	#if defined( USE_BUMPMAP ) || defined( USE_NORMALMAP ) || defined( PHONG ) || defined( LAMBERT )
		#define ENV_WORLDPOS
	#endif
	#ifdef ENV_WORLDPOS
		varying vec3 vWorldPosition;
		uniform float refractionRatio;
	#else
		varying vec3 vReflect;
	#endif
#endif`,Xg=`#ifdef USE_ENVMAP
	#if defined( USE_BUMPMAP ) || defined( USE_NORMALMAP ) || defined( PHONG ) || defined( LAMBERT )
		#define ENV_WORLDPOS
	#endif
	#ifdef ENV_WORLDPOS
		
		varying vec3 vWorldPosition;
	#else
		varying vec3 vReflect;
		uniform float refractionRatio;
	#endif
#endif`,qg=`#ifdef USE_ENVMAP
	#ifdef ENV_WORLDPOS
		vWorldPosition = worldPosition.xyz;
	#else
		vec3 cameraToVertex;
		if ( isOrthographic ) {
			cameraToVertex = normalize( vec3( - viewMatrix[ 0 ][ 2 ], - viewMatrix[ 1 ][ 2 ], - viewMatrix[ 2 ][ 2 ] ) );
		} else {
			cameraToVertex = normalize( worldPosition.xyz - cameraPosition );
		}
		vec3 worldNormal = inverseTransformDirection( transformedNormal, viewMatrix );
		#ifdef ENVMAP_MODE_REFLECTION
			vReflect = reflect( cameraToVertex, worldNormal );
		#else
			vReflect = refract( cameraToVertex, worldNormal, refractionRatio );
		#endif
	#endif
#endif`,Yg=`#ifdef USE_FOG
	vFogDepth = - mvPosition.z;
#endif`,Zg=`#ifdef USE_FOG
	varying float vFogDepth;
#endif`,$g=`#ifdef USE_FOG
	#ifdef FOG_EXP2
		float fogFactor = 1.0 - exp( - fogDensity * fogDensity * vFogDepth * vFogDepth );
	#else
		float fogFactor = smoothstep( fogNear, fogFar, vFogDepth );
	#endif
	gl_FragColor.rgb = mix( gl_FragColor.rgb, fogColor, fogFactor );
#endif`,Kg=`#ifdef USE_FOG
	uniform vec3 fogColor;
	varying float vFogDepth;
	#ifdef FOG_EXP2
		uniform float fogDensity;
	#else
		uniform float fogNear;
		uniform float fogFar;
	#endif
#endif`,Jg=`#ifdef USE_GRADIENTMAP
	uniform sampler2D gradientMap;
#endif
vec3 getGradientIrradiance( vec3 normal, vec3 lightDirection ) {
	float dotNL = dot( normal, lightDirection );
	vec2 coord = vec2( dotNL * 0.5 + 0.5, 0.0 );
	#ifdef USE_GRADIENTMAP
		return vec3( texture2D( gradientMap, coord ).r );
	#else
		vec2 fw = fwidth( coord ) * 0.5;
		return mix( vec3( 0.7 ), vec3( 1.0 ), smoothstep( 0.7 - fw.x, 0.7 + fw.x, coord.x ) );
	#endif
}`,jg=`#ifdef USE_LIGHTMAP
	uniform sampler2D lightMap;
	uniform float lightMapIntensity;
#endif`,t2=`LambertMaterial material;
material.diffuseColor = diffuseColor.rgb;
material.specularStrength = specularStrength;`,e2=`varying vec3 vViewPosition;
struct LambertMaterial {
	vec3 diffuseColor;
	float specularStrength;
};
void RE_Direct_Lambert( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in LambertMaterial material, inout ReflectedLight reflectedLight ) {
	float dotNL = saturate( dot( geometryNormal, directLight.direction ) );
	vec3 irradiance = dotNL * directLight.color;
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectDiffuse_Lambert( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in LambertMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
#define RE_Direct				RE_Direct_Lambert
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Lambert`,n2=`uniform bool receiveShadow;
uniform vec3 ambientLightColor;
#if defined( USE_LIGHT_PROBES )
	uniform vec3 lightProbe[ 9 ];
#endif
vec3 shGetIrradianceAt( in vec3 normal, in vec3 shCoefficients[ 9 ] ) {
	float x = normal.x, y = normal.y, z = normal.z;
	vec3 result = shCoefficients[ 0 ] * 0.886227;
	result += shCoefficients[ 1 ] * 2.0 * 0.511664 * y;
	result += shCoefficients[ 2 ] * 2.0 * 0.511664 * z;
	result += shCoefficients[ 3 ] * 2.0 * 0.511664 * x;
	result += shCoefficients[ 4 ] * 2.0 * 0.429043 * x * y;
	result += shCoefficients[ 5 ] * 2.0 * 0.429043 * y * z;
	result += shCoefficients[ 6 ] * ( 0.743125 * z * z - 0.247708 );
	result += shCoefficients[ 7 ] * 2.0 * 0.429043 * x * z;
	result += shCoefficients[ 8 ] * 0.429043 * ( x * x - y * y );
	return result;
}
vec3 getLightProbeIrradiance( const in vec3 lightProbe[ 9 ], const in vec3 normal ) {
	vec3 worldNormal = inverseTransformDirection( normal, viewMatrix );
	vec3 irradiance = shGetIrradianceAt( worldNormal, lightProbe );
	return irradiance;
}
vec3 getAmbientLightIrradiance( const in vec3 ambientLightColor ) {
	vec3 irradiance = ambientLightColor;
	return irradiance;
}
float getDistanceAttenuation( const in float lightDistance, const in float cutoffDistance, const in float decayExponent ) {
	float distanceFalloff = 1.0 / max( pow( lightDistance, decayExponent ), 0.01 );
	if ( cutoffDistance > 0.0 ) {
		distanceFalloff *= pow2( saturate( 1.0 - pow4( lightDistance / cutoffDistance ) ) );
	}
	return distanceFalloff;
}
float getSpotAttenuation( const in float coneCosine, const in float penumbraCosine, const in float angleCosine ) {
	return smoothstep( coneCosine, penumbraCosine, angleCosine );
}
#if NUM_DIR_LIGHTS > 0
	struct DirectionalLight {
		vec3 direction;
		vec3 color;
	};
	uniform DirectionalLight directionalLights[ NUM_DIR_LIGHTS ];
	void getDirectionalLightInfo( const in DirectionalLight directionalLight, out IncidentLight light ) {
		light.color = directionalLight.color;
		light.direction = directionalLight.direction;
		light.visible = true;
	}
#endif
#if NUM_POINT_LIGHTS > 0
	struct PointLight {
		vec3 position;
		vec3 color;
		float distance;
		float decay;
	};
	uniform PointLight pointLights[ NUM_POINT_LIGHTS ];
	void getPointLightInfo( const in PointLight pointLight, const in vec3 geometryPosition, out IncidentLight light ) {
		vec3 lVector = pointLight.position - geometryPosition;
		light.direction = normalize( lVector );
		float lightDistance = length( lVector );
		light.color = pointLight.color;
		light.color *= getDistanceAttenuation( lightDistance, pointLight.distance, pointLight.decay );
		light.visible = ( light.color != vec3( 0.0 ) );
	}
#endif
#if NUM_SPOT_LIGHTS > 0
	struct SpotLight {
		vec3 position;
		vec3 direction;
		vec3 color;
		float distance;
		float decay;
		float coneCos;
		float penumbraCos;
	};
	uniform SpotLight spotLights[ NUM_SPOT_LIGHTS ];
	void getSpotLightInfo( const in SpotLight spotLight, const in vec3 geometryPosition, out IncidentLight light ) {
		vec3 lVector = spotLight.position - geometryPosition;
		light.direction = normalize( lVector );
		float angleCos = dot( light.direction, spotLight.direction );
		float spotAttenuation = getSpotAttenuation( spotLight.coneCos, spotLight.penumbraCos, angleCos );
		if ( spotAttenuation > 0.0 ) {
			float lightDistance = length( lVector );
			light.color = spotLight.color * spotAttenuation;
			light.color *= getDistanceAttenuation( lightDistance, spotLight.distance, spotLight.decay );
			light.visible = ( light.color != vec3( 0.0 ) );
		} else {
			light.color = vec3( 0.0 );
			light.visible = false;
		}
	}
#endif
#if NUM_RECT_AREA_LIGHTS > 0
	struct RectAreaLight {
		vec3 color;
		vec3 position;
		vec3 halfWidth;
		vec3 halfHeight;
	};
	uniform sampler2D ltc_1;	uniform sampler2D ltc_2;
	uniform RectAreaLight rectAreaLights[ NUM_RECT_AREA_LIGHTS ];
#endif
#if NUM_HEMI_LIGHTS > 0
	struct HemisphereLight {
		vec3 direction;
		vec3 skyColor;
		vec3 groundColor;
	};
	uniform HemisphereLight hemisphereLights[ NUM_HEMI_LIGHTS ];
	vec3 getHemisphereLightIrradiance( const in HemisphereLight hemiLight, const in vec3 normal ) {
		float dotNL = dot( normal, hemiLight.direction );
		float hemiDiffuseWeight = 0.5 * dotNL + 0.5;
		vec3 irradiance = mix( hemiLight.groundColor, hemiLight.skyColor, hemiDiffuseWeight );
		return irradiance;
	}
#endif`,i2=`#ifdef USE_ENVMAP
	vec3 getIBLIrradiance( const in vec3 normal ) {
		#ifdef ENVMAP_TYPE_CUBE_UV
			vec3 worldNormal = inverseTransformDirection( normal, viewMatrix );
			vec4 envMapColor = textureCubeUV( envMap, envMapRotation * worldNormal, 1.0 );
			return PI * envMapColor.rgb * envMapIntensity;
		#else
			return vec3( 0.0 );
		#endif
	}
	vec3 getIBLRadiance( const in vec3 viewDir, const in vec3 normal, const in float roughness ) {
		#ifdef ENVMAP_TYPE_CUBE_UV
			vec3 reflectVec = reflect( - viewDir, normal );
			reflectVec = normalize( mix( reflectVec, normal, roughness * roughness) );
			reflectVec = inverseTransformDirection( reflectVec, viewMatrix );
			vec4 envMapColor = textureCubeUV( envMap, envMapRotation * reflectVec, roughness );
			return envMapColor.rgb * envMapIntensity;
		#else
			return vec3( 0.0 );
		#endif
	}
	#ifdef USE_ANISOTROPY
		vec3 getIBLAnisotropyRadiance( const in vec3 viewDir, const in vec3 normal, const in float roughness, const in vec3 bitangent, const in float anisotropy ) {
			#ifdef ENVMAP_TYPE_CUBE_UV
				vec3 bentNormal = cross( bitangent, viewDir );
				bentNormal = normalize( cross( bentNormal, bitangent ) );
				bentNormal = normalize( mix( bentNormal, normal, pow2( pow2( 1.0 - anisotropy * ( 1.0 - roughness ) ) ) ) );
				return getIBLRadiance( viewDir, bentNormal, roughness );
			#else
				return vec3( 0.0 );
			#endif
		}
	#endif
#endif`,s2=`ToonMaterial material;
material.diffuseColor = diffuseColor.rgb;`,r2=`varying vec3 vViewPosition;
struct ToonMaterial {
	vec3 diffuseColor;
};
void RE_Direct_Toon( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in ToonMaterial material, inout ReflectedLight reflectedLight ) {
	vec3 irradiance = getGradientIrradiance( geometryNormal, directLight.direction ) * directLight.color;
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectDiffuse_Toon( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in ToonMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
#define RE_Direct				RE_Direct_Toon
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Toon`,o2=`BlinnPhongMaterial material;
material.diffuseColor = diffuseColor.rgb;
material.specularColor = specular;
material.specularShininess = shininess;
material.specularStrength = specularStrength;`,a2=`varying vec3 vViewPosition;
struct BlinnPhongMaterial {
	vec3 diffuseColor;
	vec3 specularColor;
	float specularShininess;
	float specularStrength;
};
void RE_Direct_BlinnPhong( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in BlinnPhongMaterial material, inout ReflectedLight reflectedLight ) {
	float dotNL = saturate( dot( geometryNormal, directLight.direction ) );
	vec3 irradiance = dotNL * directLight.color;
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
	reflectedLight.directSpecular += irradiance * BRDF_BlinnPhong( directLight.direction, geometryViewDir, geometryNormal, material.specularColor, material.specularShininess ) * material.specularStrength;
}
void RE_IndirectDiffuse_BlinnPhong( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in BlinnPhongMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
#define RE_Direct				RE_Direct_BlinnPhong
#define RE_IndirectDiffuse		RE_IndirectDiffuse_BlinnPhong`,l2=`PhysicalMaterial material;
material.diffuseColor = diffuseColor.rgb * ( 1.0 - metalnessFactor );
vec3 dxy = max( abs( dFdx( nonPerturbedNormal ) ), abs( dFdy( nonPerturbedNormal ) ) );
float geometryRoughness = max( max( dxy.x, dxy.y ), dxy.z );
material.roughness = max( roughnessFactor, 0.0525 );material.roughness += geometryRoughness;
material.roughness = min( material.roughness, 1.0 );
#ifdef IOR
	material.ior = ior;
	#ifdef USE_SPECULAR
		float specularIntensityFactor = specularIntensity;
		vec3 specularColorFactor = specularColor;
		#ifdef USE_SPECULAR_COLORMAP
			specularColorFactor *= texture2D( specularColorMap, vSpecularColorMapUv ).rgb;
		#endif
		#ifdef USE_SPECULAR_INTENSITYMAP
			specularIntensityFactor *= texture2D( specularIntensityMap, vSpecularIntensityMapUv ).a;
		#endif
		material.specularF90 = mix( specularIntensityFactor, 1.0, metalnessFactor );
	#else
		float specularIntensityFactor = 1.0;
		vec3 specularColorFactor = vec3( 1.0 );
		material.specularF90 = 1.0;
	#endif
	material.specularColor = mix( min( pow2( ( material.ior - 1.0 ) / ( material.ior + 1.0 ) ) * specularColorFactor, vec3( 1.0 ) ) * specularIntensityFactor, diffuseColor.rgb, metalnessFactor );
#else
	material.specularColor = mix( vec3( 0.04 ), diffuseColor.rgb, metalnessFactor );
	material.specularF90 = 1.0;
#endif
#ifdef USE_CLEARCOAT
	material.clearcoat = clearcoat;
	material.clearcoatRoughness = clearcoatRoughness;
	material.clearcoatF0 = vec3( 0.04 );
	material.clearcoatF90 = 1.0;
	#ifdef USE_CLEARCOATMAP
		material.clearcoat *= texture2D( clearcoatMap, vClearcoatMapUv ).x;
	#endif
	#ifdef USE_CLEARCOAT_ROUGHNESSMAP
		material.clearcoatRoughness *= texture2D( clearcoatRoughnessMap, vClearcoatRoughnessMapUv ).y;
	#endif
	material.clearcoat = saturate( material.clearcoat );	material.clearcoatRoughness = max( material.clearcoatRoughness, 0.0525 );
	material.clearcoatRoughness += geometryRoughness;
	material.clearcoatRoughness = min( material.clearcoatRoughness, 1.0 );
#endif
#ifdef USE_DISPERSION
	material.dispersion = dispersion;
#endif
#ifdef USE_IRIDESCENCE
	material.iridescence = iridescence;
	material.iridescenceIOR = iridescenceIOR;
	#ifdef USE_IRIDESCENCEMAP
		material.iridescence *= texture2D( iridescenceMap, vIridescenceMapUv ).r;
	#endif
	#ifdef USE_IRIDESCENCE_THICKNESSMAP
		material.iridescenceThickness = (iridescenceThicknessMaximum - iridescenceThicknessMinimum) * texture2D( iridescenceThicknessMap, vIridescenceThicknessMapUv ).g + iridescenceThicknessMinimum;
	#else
		material.iridescenceThickness = iridescenceThicknessMaximum;
	#endif
#endif
#ifdef USE_SHEEN
	material.sheenColor = sheenColor;
	#ifdef USE_SHEEN_COLORMAP
		material.sheenColor *= texture2D( sheenColorMap, vSheenColorMapUv ).rgb;
	#endif
	material.sheenRoughness = clamp( sheenRoughness, 0.07, 1.0 );
	#ifdef USE_SHEEN_ROUGHNESSMAP
		material.sheenRoughness *= texture2D( sheenRoughnessMap, vSheenRoughnessMapUv ).a;
	#endif
#endif
#ifdef USE_ANISOTROPY
	#ifdef USE_ANISOTROPYMAP
		mat2 anisotropyMat = mat2( anisotropyVector.x, anisotropyVector.y, - anisotropyVector.y, anisotropyVector.x );
		vec3 anisotropyPolar = texture2D( anisotropyMap, vAnisotropyMapUv ).rgb;
		vec2 anisotropyV = anisotropyMat * normalize( 2.0 * anisotropyPolar.rg - vec2( 1.0 ) ) * anisotropyPolar.b;
	#else
		vec2 anisotropyV = anisotropyVector;
	#endif
	material.anisotropy = length( anisotropyV );
	if( material.anisotropy == 0.0 ) {
		anisotropyV = vec2( 1.0, 0.0 );
	} else {
		anisotropyV /= material.anisotropy;
		material.anisotropy = saturate( material.anisotropy );
	}
	material.alphaT = mix( pow2( material.roughness ), 1.0, pow2( material.anisotropy ) );
	material.anisotropyT = tbn[ 0 ] * anisotropyV.x + tbn[ 1 ] * anisotropyV.y;
	material.anisotropyB = tbn[ 1 ] * anisotropyV.x - tbn[ 0 ] * anisotropyV.y;
#endif`,c2=`struct PhysicalMaterial {
	vec3 diffuseColor;
	float roughness;
	vec3 specularColor;
	float specularF90;
	float dispersion;
	#ifdef USE_CLEARCOAT
		float clearcoat;
		float clearcoatRoughness;
		vec3 clearcoatF0;
		float clearcoatF90;
	#endif
	#ifdef USE_IRIDESCENCE
		float iridescence;
		float iridescenceIOR;
		float iridescenceThickness;
		vec3 iridescenceFresnel;
		vec3 iridescenceF0;
	#endif
	#ifdef USE_SHEEN
		vec3 sheenColor;
		float sheenRoughness;
	#endif
	#ifdef IOR
		float ior;
	#endif
	#ifdef USE_TRANSMISSION
		float transmission;
		float transmissionAlpha;
		float thickness;
		float attenuationDistance;
		vec3 attenuationColor;
	#endif
	#ifdef USE_ANISOTROPY
		float anisotropy;
		float alphaT;
		vec3 anisotropyT;
		vec3 anisotropyB;
	#endif
};
vec3 clearcoatSpecularDirect = vec3( 0.0 );
vec3 clearcoatSpecularIndirect = vec3( 0.0 );
vec3 sheenSpecularDirect = vec3( 0.0 );
vec3 sheenSpecularIndirect = vec3(0.0 );
vec3 Schlick_to_F0( const in vec3 f, const in float f90, const in float dotVH ) {
    float x = clamp( 1.0 - dotVH, 0.0, 1.0 );
    float x2 = x * x;
    float x5 = clamp( x * x2 * x2, 0.0, 0.9999 );
    return ( f - vec3( f90 ) * x5 ) / ( 1.0 - x5 );
}
float V_GGX_SmithCorrelated( const in float alpha, const in float dotNL, const in float dotNV ) {
	float a2 = pow2( alpha );
	float gv = dotNL * sqrt( a2 + ( 1.0 - a2 ) * pow2( dotNV ) );
	float gl = dotNV * sqrt( a2 + ( 1.0 - a2 ) * pow2( dotNL ) );
	return 0.5 / max( gv + gl, EPSILON );
}
float D_GGX( const in float alpha, const in float dotNH ) {
	float a2 = pow2( alpha );
	float denom = pow2( dotNH ) * ( a2 - 1.0 ) + 1.0;
	return RECIPROCAL_PI * a2 / pow2( denom );
}
#ifdef USE_ANISOTROPY
	float V_GGX_SmithCorrelated_Anisotropic( const in float alphaT, const in float alphaB, const in float dotTV, const in float dotBV, const in float dotTL, const in float dotBL, const in float dotNV, const in float dotNL ) {
		float gv = dotNL * length( vec3( alphaT * dotTV, alphaB * dotBV, dotNV ) );
		float gl = dotNV * length( vec3( alphaT * dotTL, alphaB * dotBL, dotNL ) );
		float v = 0.5 / ( gv + gl );
		return saturate(v);
	}
	float D_GGX_Anisotropic( const in float alphaT, const in float alphaB, const in float dotNH, const in float dotTH, const in float dotBH ) {
		float a2 = alphaT * alphaB;
		highp vec3 v = vec3( alphaB * dotTH, alphaT * dotBH, a2 * dotNH );
		highp float v2 = dot( v, v );
		float w2 = a2 / v2;
		return RECIPROCAL_PI * a2 * pow2 ( w2 );
	}
#endif
#ifdef USE_CLEARCOAT
	vec3 BRDF_GGX_Clearcoat( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, const in PhysicalMaterial material) {
		vec3 f0 = material.clearcoatF0;
		float f90 = material.clearcoatF90;
		float roughness = material.clearcoatRoughness;
		float alpha = pow2( roughness );
		vec3 halfDir = normalize( lightDir + viewDir );
		float dotNL = saturate( dot( normal, lightDir ) );
		float dotNV = saturate( dot( normal, viewDir ) );
		float dotNH = saturate( dot( normal, halfDir ) );
		float dotVH = saturate( dot( viewDir, halfDir ) );
		vec3 F = F_Schlick( f0, f90, dotVH );
		float V = V_GGX_SmithCorrelated( alpha, dotNL, dotNV );
		float D = D_GGX( alpha, dotNH );
		return F * ( V * D );
	}
#endif
vec3 BRDF_GGX( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, const in PhysicalMaterial material ) {
	vec3 f0 = material.specularColor;
	float f90 = material.specularF90;
	float roughness = material.roughness;
	float alpha = pow2( roughness );
	vec3 halfDir = normalize( lightDir + viewDir );
	float dotNL = saturate( dot( normal, lightDir ) );
	float dotNV = saturate( dot( normal, viewDir ) );
	float dotNH = saturate( dot( normal, halfDir ) );
	float dotVH = saturate( dot( viewDir, halfDir ) );
	vec3 F = F_Schlick( f0, f90, dotVH );
	#ifdef USE_IRIDESCENCE
		F = mix( F, material.iridescenceFresnel, material.iridescence );
	#endif
	#ifdef USE_ANISOTROPY
		float dotTL = dot( material.anisotropyT, lightDir );
		float dotTV = dot( material.anisotropyT, viewDir );
		float dotTH = dot( material.anisotropyT, halfDir );
		float dotBL = dot( material.anisotropyB, lightDir );
		float dotBV = dot( material.anisotropyB, viewDir );
		float dotBH = dot( material.anisotropyB, halfDir );
		float V = V_GGX_SmithCorrelated_Anisotropic( material.alphaT, alpha, dotTV, dotBV, dotTL, dotBL, dotNV, dotNL );
		float D = D_GGX_Anisotropic( material.alphaT, alpha, dotNH, dotTH, dotBH );
	#else
		float V = V_GGX_SmithCorrelated( alpha, dotNL, dotNV );
		float D = D_GGX( alpha, dotNH );
	#endif
	return F * ( V * D );
}
vec2 LTC_Uv( const in vec3 N, const in vec3 V, const in float roughness ) {
	const float LUT_SIZE = 64.0;
	const float LUT_SCALE = ( LUT_SIZE - 1.0 ) / LUT_SIZE;
	const float LUT_BIAS = 0.5 / LUT_SIZE;
	float dotNV = saturate( dot( N, V ) );
	vec2 uv = vec2( roughness, sqrt( 1.0 - dotNV ) );
	uv = uv * LUT_SCALE + LUT_BIAS;
	return uv;
}
float LTC_ClippedSphereFormFactor( const in vec3 f ) {
	float l = length( f );
	return max( ( l * l + f.z ) / ( l + 1.0 ), 0.0 );
}
vec3 LTC_EdgeVectorFormFactor( const in vec3 v1, const in vec3 v2 ) {
	float x = dot( v1, v2 );
	float y = abs( x );
	float a = 0.8543985 + ( 0.4965155 + 0.0145206 * y ) * y;
	float b = 3.4175940 + ( 4.1616724 + y ) * y;
	float v = a / b;
	float theta_sintheta = ( x > 0.0 ) ? v : 0.5 * inversesqrt( max( 1.0 - x * x, 1e-7 ) ) - v;
	return cross( v1, v2 ) * theta_sintheta;
}
vec3 LTC_Evaluate( const in vec3 N, const in vec3 V, const in vec3 P, const in mat3 mInv, const in vec3 rectCoords[ 4 ] ) {
	vec3 v1 = rectCoords[ 1 ] - rectCoords[ 0 ];
	vec3 v2 = rectCoords[ 3 ] - rectCoords[ 0 ];
	vec3 lightNormal = cross( v1, v2 );
	if( dot( lightNormal, P - rectCoords[ 0 ] ) < 0.0 ) return vec3( 0.0 );
	vec3 T1, T2;
	T1 = normalize( V - N * dot( V, N ) );
	T2 = - cross( N, T1 );
	mat3 mat = mInv * transposeMat3( mat3( T1, T2, N ) );
	vec3 coords[ 4 ];
	coords[ 0 ] = mat * ( rectCoords[ 0 ] - P );
	coords[ 1 ] = mat * ( rectCoords[ 1 ] - P );
	coords[ 2 ] = mat * ( rectCoords[ 2 ] - P );
	coords[ 3 ] = mat * ( rectCoords[ 3 ] - P );
	coords[ 0 ] = normalize( coords[ 0 ] );
	coords[ 1 ] = normalize( coords[ 1 ] );
	coords[ 2 ] = normalize( coords[ 2 ] );
	coords[ 3 ] = normalize( coords[ 3 ] );
	vec3 vectorFormFactor = vec3( 0.0 );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 0 ], coords[ 1 ] );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 1 ], coords[ 2 ] );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 2 ], coords[ 3 ] );
	vectorFormFactor += LTC_EdgeVectorFormFactor( coords[ 3 ], coords[ 0 ] );
	float result = LTC_ClippedSphereFormFactor( vectorFormFactor );
	return vec3( result );
}
#if defined( USE_SHEEN )
float D_Charlie( float roughness, float dotNH ) {
	float alpha = pow2( roughness );
	float invAlpha = 1.0 / alpha;
	float cos2h = dotNH * dotNH;
	float sin2h = max( 1.0 - cos2h, 0.0078125 );
	return ( 2.0 + invAlpha ) * pow( sin2h, invAlpha * 0.5 ) / ( 2.0 * PI );
}
float V_Neubelt( float dotNV, float dotNL ) {
	return saturate( 1.0 / ( 4.0 * ( dotNL + dotNV - dotNL * dotNV ) ) );
}
vec3 BRDF_Sheen( const in vec3 lightDir, const in vec3 viewDir, const in vec3 normal, vec3 sheenColor, const in float sheenRoughness ) {
	vec3 halfDir = normalize( lightDir + viewDir );
	float dotNL = saturate( dot( normal, lightDir ) );
	float dotNV = saturate( dot( normal, viewDir ) );
	float dotNH = saturate( dot( normal, halfDir ) );
	float D = D_Charlie( sheenRoughness, dotNH );
	float V = V_Neubelt( dotNV, dotNL );
	return sheenColor * ( D * V );
}
#endif
float IBLSheenBRDF( const in vec3 normal, const in vec3 viewDir, const in float roughness ) {
	float dotNV = saturate( dot( normal, viewDir ) );
	float r2 = roughness * roughness;
	float a = roughness < 0.25 ? -339.2 * r2 + 161.4 * roughness - 25.9 : -8.48 * r2 + 14.3 * roughness - 9.95;
	float b = roughness < 0.25 ? 44.0 * r2 - 23.7 * roughness + 3.26 : 1.97 * r2 - 3.27 * roughness + 0.72;
	float DG = exp( a * dotNV + b ) + ( roughness < 0.25 ? 0.0 : 0.1 * ( roughness - 0.25 ) );
	return saturate( DG * RECIPROCAL_PI );
}
vec2 DFGApprox( const in vec3 normal, const in vec3 viewDir, const in float roughness ) {
	float dotNV = saturate( dot( normal, viewDir ) );
	const vec4 c0 = vec4( - 1, - 0.0275, - 0.572, 0.022 );
	const vec4 c1 = vec4( 1, 0.0425, 1.04, - 0.04 );
	vec4 r = roughness * c0 + c1;
	float a004 = min( r.x * r.x, exp2( - 9.28 * dotNV ) ) * r.x + r.y;
	vec2 fab = vec2( - 1.04, 1.04 ) * a004 + r.zw;
	return fab;
}
vec3 EnvironmentBRDF( const in vec3 normal, const in vec3 viewDir, const in vec3 specularColor, const in float specularF90, const in float roughness ) {
	vec2 fab = DFGApprox( normal, viewDir, roughness );
	return specularColor * fab.x + specularF90 * fab.y;
}
#ifdef USE_IRIDESCENCE
void computeMultiscatteringIridescence( const in vec3 normal, const in vec3 viewDir, const in vec3 specularColor, const in float specularF90, const in float iridescence, const in vec3 iridescenceF0, const in float roughness, inout vec3 singleScatter, inout vec3 multiScatter ) {
#else
void computeMultiscattering( const in vec3 normal, const in vec3 viewDir, const in vec3 specularColor, const in float specularF90, const in float roughness, inout vec3 singleScatter, inout vec3 multiScatter ) {
#endif
	vec2 fab = DFGApprox( normal, viewDir, roughness );
	#ifdef USE_IRIDESCENCE
		vec3 Fr = mix( specularColor, iridescenceF0, iridescence );
	#else
		vec3 Fr = specularColor;
	#endif
	vec3 FssEss = Fr * fab.x + specularF90 * fab.y;
	float Ess = fab.x + fab.y;
	float Ems = 1.0 - Ess;
	vec3 Favg = Fr + ( 1.0 - Fr ) * 0.047619;	vec3 Fms = FssEss * Favg / ( 1.0 - Ems * Favg );
	singleScatter += FssEss;
	multiScatter += Fms * Ems;
}
#if NUM_RECT_AREA_LIGHTS > 0
	void RE_Direct_RectArea_Physical( const in RectAreaLight rectAreaLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight ) {
		vec3 normal = geometryNormal;
		vec3 viewDir = geometryViewDir;
		vec3 position = geometryPosition;
		vec3 lightPos = rectAreaLight.position;
		vec3 halfWidth = rectAreaLight.halfWidth;
		vec3 halfHeight = rectAreaLight.halfHeight;
		vec3 lightColor = rectAreaLight.color;
		float roughness = material.roughness;
		vec3 rectCoords[ 4 ];
		rectCoords[ 0 ] = lightPos + halfWidth - halfHeight;		rectCoords[ 1 ] = lightPos - halfWidth - halfHeight;
		rectCoords[ 2 ] = lightPos - halfWidth + halfHeight;
		rectCoords[ 3 ] = lightPos + halfWidth + halfHeight;
		vec2 uv = LTC_Uv( normal, viewDir, roughness );
		vec4 t1 = texture2D( ltc_1, uv );
		vec4 t2 = texture2D( ltc_2, uv );
		mat3 mInv = mat3(
			vec3( t1.x, 0, t1.y ),
			vec3(    0, 1,    0 ),
			vec3( t1.z, 0, t1.w )
		);
		vec3 fresnel = ( material.specularColor * t2.x + ( vec3( 1.0 ) - material.specularColor ) * t2.y );
		reflectedLight.directSpecular += lightColor * fresnel * LTC_Evaluate( normal, viewDir, position, mInv, rectCoords );
		reflectedLight.directDiffuse += lightColor * material.diffuseColor * LTC_Evaluate( normal, viewDir, position, mat3( 1.0 ), rectCoords );
	}
#endif
void RE_Direct_Physical( const in IncidentLight directLight, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight ) {
	float dotNL = saturate( dot( geometryNormal, directLight.direction ) );
	vec3 irradiance = dotNL * directLight.color;
	#ifdef USE_CLEARCOAT
		float dotNLcc = saturate( dot( geometryClearcoatNormal, directLight.direction ) );
		vec3 ccIrradiance = dotNLcc * directLight.color;
		clearcoatSpecularDirect += ccIrradiance * BRDF_GGX_Clearcoat( directLight.direction, geometryViewDir, geometryClearcoatNormal, material );
	#endif
	#ifdef USE_SHEEN
		sheenSpecularDirect += irradiance * BRDF_Sheen( directLight.direction, geometryViewDir, geometryNormal, material.sheenColor, material.sheenRoughness );
	#endif
	reflectedLight.directSpecular += irradiance * BRDF_GGX( directLight.direction, geometryViewDir, geometryNormal, material );
	reflectedLight.directDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectDiffuse_Physical( const in vec3 irradiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight ) {
	reflectedLight.indirectDiffuse += irradiance * BRDF_Lambert( material.diffuseColor );
}
void RE_IndirectSpecular_Physical( const in vec3 radiance, const in vec3 irradiance, const in vec3 clearcoatRadiance, const in vec3 geometryPosition, const in vec3 geometryNormal, const in vec3 geometryViewDir, const in vec3 geometryClearcoatNormal, const in PhysicalMaterial material, inout ReflectedLight reflectedLight) {
	#ifdef USE_CLEARCOAT
		clearcoatSpecularIndirect += clearcoatRadiance * EnvironmentBRDF( geometryClearcoatNormal, geometryViewDir, material.clearcoatF0, material.clearcoatF90, material.clearcoatRoughness );
	#endif
	#ifdef USE_SHEEN
		sheenSpecularIndirect += irradiance * material.sheenColor * IBLSheenBRDF( geometryNormal, geometryViewDir, material.sheenRoughness );
	#endif
	vec3 singleScattering = vec3( 0.0 );
	vec3 multiScattering = vec3( 0.0 );
	vec3 cosineWeightedIrradiance = irradiance * RECIPROCAL_PI;
	#ifdef USE_IRIDESCENCE
		computeMultiscatteringIridescence( geometryNormal, geometryViewDir, material.specularColor, material.specularF90, material.iridescence, material.iridescenceFresnel, material.roughness, singleScattering, multiScattering );
	#else
		computeMultiscattering( geometryNormal, geometryViewDir, material.specularColor, material.specularF90, material.roughness, singleScattering, multiScattering );
	#endif
	vec3 totalScattering = singleScattering + multiScattering;
	vec3 diffuse = material.diffuseColor * ( 1.0 - max( max( totalScattering.r, totalScattering.g ), totalScattering.b ) );
	reflectedLight.indirectSpecular += radiance * singleScattering;
	reflectedLight.indirectSpecular += multiScattering * cosineWeightedIrradiance;
	reflectedLight.indirectDiffuse += diffuse * cosineWeightedIrradiance;
}
#define RE_Direct				RE_Direct_Physical
#define RE_Direct_RectArea		RE_Direct_RectArea_Physical
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Physical
#define RE_IndirectSpecular		RE_IndirectSpecular_Physical
float computeSpecularOcclusion( const in float dotNV, const in float ambientOcclusion, const in float roughness ) {
	return saturate( pow( dotNV + ambientOcclusion, exp2( - 16.0 * roughness - 1.0 ) ) - 1.0 + ambientOcclusion );
}`,h2=`
vec3 geometryPosition = - vViewPosition;
vec3 geometryNormal = normal;
vec3 geometryViewDir = ( isOrthographic ) ? vec3( 0, 0, 1 ) : normalize( vViewPosition );
vec3 geometryClearcoatNormal = vec3( 0.0 );
#ifdef USE_CLEARCOAT
	geometryClearcoatNormal = clearcoatNormal;
#endif
#ifdef USE_IRIDESCENCE
	float dotNVi = saturate( dot( normal, geometryViewDir ) );
	if ( material.iridescenceThickness == 0.0 ) {
		material.iridescence = 0.0;
	} else {
		material.iridescence = saturate( material.iridescence );
	}
	if ( material.iridescence > 0.0 ) {
		material.iridescenceFresnel = evalIridescence( 1.0, material.iridescenceIOR, dotNVi, material.iridescenceThickness, material.specularColor );
		material.iridescenceF0 = Schlick_to_F0( material.iridescenceFresnel, 1.0, dotNVi );
	}
#endif
IncidentLight directLight;
#if ( NUM_POINT_LIGHTS > 0 ) && defined( RE_Direct )
	PointLight pointLight;
	#if defined( USE_SHADOWMAP ) && NUM_POINT_LIGHT_SHADOWS > 0
	PointLightShadow pointLightShadow;
	#endif
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_POINT_LIGHTS; i ++ ) {
		pointLight = pointLights[ i ];
		getPointLightInfo( pointLight, geometryPosition, directLight );
		#if defined( USE_SHADOWMAP ) && ( UNROLLED_LOOP_INDEX < NUM_POINT_LIGHT_SHADOWS )
		pointLightShadow = pointLightShadows[ i ];
		directLight.color *= ( directLight.visible && receiveShadow ) ? getPointShadow( pointShadowMap[ i ], pointLightShadow.shadowMapSize, pointLightShadow.shadowIntensity, pointLightShadow.shadowBias, pointLightShadow.shadowRadius, vPointShadowCoord[ i ], pointLightShadow.shadowCameraNear, pointLightShadow.shadowCameraFar ) : 1.0;
		#endif
		RE_Direct( directLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if ( NUM_SPOT_LIGHTS > 0 ) && defined( RE_Direct )
	SpotLight spotLight;
	vec4 spotColor;
	vec3 spotLightCoord;
	bool inSpotLightMap;
	#if defined( USE_SHADOWMAP ) && NUM_SPOT_LIGHT_SHADOWS > 0
	SpotLightShadow spotLightShadow;
	#endif
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_SPOT_LIGHTS; i ++ ) {
		spotLight = spotLights[ i ];
		getSpotLightInfo( spotLight, geometryPosition, directLight );
		#if ( UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS_WITH_MAPS )
		#define SPOT_LIGHT_MAP_INDEX UNROLLED_LOOP_INDEX
		#elif ( UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS )
		#define SPOT_LIGHT_MAP_INDEX NUM_SPOT_LIGHT_MAPS
		#else
		#define SPOT_LIGHT_MAP_INDEX ( UNROLLED_LOOP_INDEX - NUM_SPOT_LIGHT_SHADOWS + NUM_SPOT_LIGHT_SHADOWS_WITH_MAPS )
		#endif
		#if ( SPOT_LIGHT_MAP_INDEX < NUM_SPOT_LIGHT_MAPS )
			spotLightCoord = vSpotLightCoord[ i ].xyz / vSpotLightCoord[ i ].w;
			inSpotLightMap = all( lessThan( abs( spotLightCoord * 2. - 1. ), vec3( 1.0 ) ) );
			spotColor = texture2D( spotLightMap[ SPOT_LIGHT_MAP_INDEX ], spotLightCoord.xy );
			directLight.color = inSpotLightMap ? directLight.color * spotColor.rgb : directLight.color;
		#endif
		#undef SPOT_LIGHT_MAP_INDEX
		#if defined( USE_SHADOWMAP ) && ( UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS )
		spotLightShadow = spotLightShadows[ i ];
		directLight.color *= ( directLight.visible && receiveShadow ) ? getShadow( spotShadowMap[ i ], spotLightShadow.shadowMapSize, spotLightShadow.shadowIntensity, spotLightShadow.shadowBias, spotLightShadow.shadowRadius, vSpotLightCoord[ i ] ) : 1.0;
		#endif
		RE_Direct( directLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if ( NUM_DIR_LIGHTS > 0 ) && defined( RE_Direct )
	DirectionalLight directionalLight;
	#if defined( USE_SHADOWMAP ) && NUM_DIR_LIGHT_SHADOWS > 0
	DirectionalLightShadow directionalLightShadow;
	#endif
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_DIR_LIGHTS; i ++ ) {
		directionalLight = directionalLights[ i ];
		getDirectionalLightInfo( directionalLight, directLight );
		#if defined( USE_SHADOWMAP ) && ( UNROLLED_LOOP_INDEX < NUM_DIR_LIGHT_SHADOWS )
		directionalLightShadow = directionalLightShadows[ i ];
		directLight.color *= ( directLight.visible && receiveShadow ) ? getShadow( directionalShadowMap[ i ], directionalLightShadow.shadowMapSize, directionalLightShadow.shadowIntensity, directionalLightShadow.shadowBias, directionalLightShadow.shadowRadius, vDirectionalShadowCoord[ i ] ) : 1.0;
		#endif
		RE_Direct( directLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if ( NUM_RECT_AREA_LIGHTS > 0 ) && defined( RE_Direct_RectArea )
	RectAreaLight rectAreaLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_RECT_AREA_LIGHTS; i ++ ) {
		rectAreaLight = rectAreaLights[ i ];
		RE_Direct_RectArea( rectAreaLight, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
	}
	#pragma unroll_loop_end
#endif
#if defined( RE_IndirectDiffuse )
	vec3 iblIrradiance = vec3( 0.0 );
	vec3 irradiance = getAmbientLightIrradiance( ambientLightColor );
	#if defined( USE_LIGHT_PROBES )
		irradiance += getLightProbeIrradiance( lightProbe, geometryNormal );
	#endif
	#if ( NUM_HEMI_LIGHTS > 0 )
		#pragma unroll_loop_start
		for ( int i = 0; i < NUM_HEMI_LIGHTS; i ++ ) {
			irradiance += getHemisphereLightIrradiance( hemisphereLights[ i ], geometryNormal );
		}
		#pragma unroll_loop_end
	#endif
#endif
#if defined( RE_IndirectSpecular )
	vec3 radiance = vec3( 0.0 );
	vec3 clearcoatRadiance = vec3( 0.0 );
#endif`,u2=`#if defined( RE_IndirectDiffuse )
	#ifdef USE_LIGHTMAP
		vec4 lightMapTexel = texture2D( lightMap, vLightMapUv );
		vec3 lightMapIrradiance = lightMapTexel.rgb * lightMapIntensity;
		irradiance += lightMapIrradiance;
	#endif
	#if defined( USE_ENVMAP ) && defined( STANDARD ) && defined( ENVMAP_TYPE_CUBE_UV )
		iblIrradiance += getIBLIrradiance( geometryNormal );
	#endif
#endif
#if defined( USE_ENVMAP ) && defined( RE_IndirectSpecular )
	#ifdef USE_ANISOTROPY
		radiance += getIBLAnisotropyRadiance( geometryViewDir, geometryNormal, material.roughness, material.anisotropyB, material.anisotropy );
	#else
		radiance += getIBLRadiance( geometryViewDir, geometryNormal, material.roughness );
	#endif
	#ifdef USE_CLEARCOAT
		clearcoatRadiance += getIBLRadiance( geometryViewDir, geometryClearcoatNormal, material.clearcoatRoughness );
	#endif
#endif`,f2=`#if defined( RE_IndirectDiffuse )
	RE_IndirectDiffuse( irradiance, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
#endif
#if defined( RE_IndirectSpecular )
	RE_IndirectSpecular( radiance, iblIrradiance, clearcoatRadiance, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
#endif`,d2=`#if defined( USE_LOGDEPTHBUF )
	gl_FragDepth = vIsPerspective == 0.0 ? gl_FragCoord.z : log2( vFragDepth ) * logDepthBufFC * 0.5;
#endif`,p2=`#if defined( USE_LOGDEPTHBUF )
	uniform float logDepthBufFC;
	varying float vFragDepth;
	varying float vIsPerspective;
#endif`,m2=`#ifdef USE_LOGDEPTHBUF
	varying float vFragDepth;
	varying float vIsPerspective;
#endif`,g2=`#ifdef USE_LOGDEPTHBUF
	vFragDepth = 1.0 + gl_Position.w;
	vIsPerspective = float( isPerspectiveMatrix( projectionMatrix ) );
#endif`,y2=`#ifdef USE_MAP
	vec4 sampledDiffuseColor = texture2D( map, vMapUv );
	#ifdef DECODE_VIDEO_TEXTURE
		sampledDiffuseColor = sRGBTransferEOTF( sampledDiffuseColor );
	#endif
	diffuseColor *= sampledDiffuseColor;
#endif`,v2=`#ifdef USE_MAP
	uniform sampler2D map;
#endif`,_2=`#if defined( USE_MAP ) || defined( USE_ALPHAMAP )
	#if defined( USE_POINTS_UV )
		vec2 uv = vUv;
	#else
		vec2 uv = ( uvTransform * vec3( gl_PointCoord.x, 1.0 - gl_PointCoord.y, 1 ) ).xy;
	#endif
#endif
#ifdef USE_MAP
	diffuseColor *= texture2D( map, uv );
#endif
#ifdef USE_ALPHAMAP
	diffuseColor.a *= texture2D( alphaMap, uv ).g;
#endif`,x2=`#if defined( USE_POINTS_UV )
	varying vec2 vUv;
#else
	#if defined( USE_MAP ) || defined( USE_ALPHAMAP )
		uniform mat3 uvTransform;
	#endif
#endif
#ifdef USE_MAP
	uniform sampler2D map;
#endif
#ifdef USE_ALPHAMAP
	uniform sampler2D alphaMap;
#endif`,M2=`float metalnessFactor = metalness;
#ifdef USE_METALNESSMAP
	vec4 texelMetalness = texture2D( metalnessMap, vMetalnessMapUv );
	metalnessFactor *= texelMetalness.b;
#endif`,b2=`#ifdef USE_METALNESSMAP
	uniform sampler2D metalnessMap;
#endif`,S2=`#ifdef USE_INSTANCING_MORPH
	float morphTargetInfluences[ MORPHTARGETS_COUNT ];
	float morphTargetBaseInfluence = texelFetch( morphTexture, ivec2( 0, gl_InstanceID ), 0 ).r;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		morphTargetInfluences[i] =  texelFetch( morphTexture, ivec2( i + 1, gl_InstanceID ), 0 ).r;
	}
#endif`,E2=`#if defined( USE_MORPHCOLORS )
	vColor *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		#if defined( USE_COLOR_ALPHA )
			if ( morphTargetInfluences[ i ] != 0.0 ) vColor += getMorph( gl_VertexID, i, 2 ) * morphTargetInfluences[ i ];
		#elif defined( USE_COLOR )
			if ( morphTargetInfluences[ i ] != 0.0 ) vColor += getMorph( gl_VertexID, i, 2 ).rgb * morphTargetInfluences[ i ];
		#endif
	}
#endif`,w2=`#ifdef USE_MORPHNORMALS
	objectNormal *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		if ( morphTargetInfluences[ i ] != 0.0 ) objectNormal += getMorph( gl_VertexID, i, 1 ).xyz * morphTargetInfluences[ i ];
	}
#endif`,T2=`#ifdef USE_MORPHTARGETS
	#ifndef USE_INSTANCING_MORPH
		uniform float morphTargetBaseInfluence;
		uniform float morphTargetInfluences[ MORPHTARGETS_COUNT ];
	#endif
	uniform sampler2DArray morphTargetsTexture;
	uniform ivec2 morphTargetsTextureSize;
	vec4 getMorph( const in int vertexIndex, const in int morphTargetIndex, const in int offset ) {
		int texelIndex = vertexIndex * MORPHTARGETS_TEXTURE_STRIDE + offset;
		int y = texelIndex / morphTargetsTextureSize.x;
		int x = texelIndex - y * morphTargetsTextureSize.x;
		ivec3 morphUV = ivec3( x, y, morphTargetIndex );
		return texelFetch( morphTargetsTexture, morphUV, 0 );
	}
#endif`,A2=`#ifdef USE_MORPHTARGETS
	transformed *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		if ( morphTargetInfluences[ i ] != 0.0 ) transformed += getMorph( gl_VertexID, i, 0 ).xyz * morphTargetInfluences[ i ];
	}
#endif`,R2=`float faceDirection = gl_FrontFacing ? 1.0 : - 1.0;
#ifdef FLAT_SHADED
	vec3 fdx = dFdx( vViewPosition );
	vec3 fdy = dFdy( vViewPosition );
	vec3 normal = normalize( cross( fdx, fdy ) );
#else
	vec3 normal = normalize( vNormal );
	#ifdef DOUBLE_SIDED
		normal *= faceDirection;
	#endif
#endif
#if defined( USE_NORMALMAP_TANGENTSPACE ) || defined( USE_CLEARCOAT_NORMALMAP ) || defined( USE_ANISOTROPY )
	#ifdef USE_TANGENT
		mat3 tbn = mat3( normalize( vTangent ), normalize( vBitangent ), normal );
	#else
		mat3 tbn = getTangentFrame( - vViewPosition, normal,
		#if defined( USE_NORMALMAP )
			vNormalMapUv
		#elif defined( USE_CLEARCOAT_NORMALMAP )
			vClearcoatNormalMapUv
		#else
			vUv
		#endif
		);
	#endif
	#if defined( DOUBLE_SIDED ) && ! defined( FLAT_SHADED )
		tbn[0] *= faceDirection;
		tbn[1] *= faceDirection;
	#endif
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	#ifdef USE_TANGENT
		mat3 tbn2 = mat3( normalize( vTangent ), normalize( vBitangent ), normal );
	#else
		mat3 tbn2 = getTangentFrame( - vViewPosition, normal, vClearcoatNormalMapUv );
	#endif
	#if defined( DOUBLE_SIDED ) && ! defined( FLAT_SHADED )
		tbn2[0] *= faceDirection;
		tbn2[1] *= faceDirection;
	#endif
#endif
vec3 nonPerturbedNormal = normal;`,C2=`#ifdef USE_NORMALMAP_OBJECTSPACE
	normal = texture2D( normalMap, vNormalMapUv ).xyz * 2.0 - 1.0;
	#ifdef FLIP_SIDED
		normal = - normal;
	#endif
	#ifdef DOUBLE_SIDED
		normal = normal * faceDirection;
	#endif
	normal = normalize( normalMatrix * normal );
#elif defined( USE_NORMALMAP_TANGENTSPACE )
	vec3 mapN = texture2D( normalMap, vNormalMapUv ).xyz * 2.0 - 1.0;
	mapN.xy *= normalScale;
	normal = normalize( tbn * mapN );
#elif defined( USE_BUMPMAP )
	normal = perturbNormalArb( - vViewPosition, normal, dHdxy_fwd(), faceDirection );
#endif`,P2=`#ifndef FLAT_SHADED
	varying vec3 vNormal;
	#ifdef USE_TANGENT
		varying vec3 vTangent;
		varying vec3 vBitangent;
	#endif
#endif`,I2=`#ifndef FLAT_SHADED
	varying vec3 vNormal;
	#ifdef USE_TANGENT
		varying vec3 vTangent;
		varying vec3 vBitangent;
	#endif
#endif`,L2=`#ifndef FLAT_SHADED
	vNormal = normalize( transformedNormal );
	#ifdef USE_TANGENT
		vTangent = normalize( transformedTangent );
		vBitangent = normalize( cross( vNormal, vTangent ) * tangent.w );
	#endif
#endif`,D2=`#ifdef USE_NORMALMAP
	uniform sampler2D normalMap;
	uniform vec2 normalScale;
#endif
#ifdef USE_NORMALMAP_OBJECTSPACE
	uniform mat3 normalMatrix;
#endif
#if ! defined ( USE_TANGENT ) && ( defined ( USE_NORMALMAP_TANGENTSPACE ) || defined ( USE_CLEARCOAT_NORMALMAP ) || defined( USE_ANISOTROPY ) )
	mat3 getTangentFrame( vec3 eye_pos, vec3 surf_norm, vec2 uv ) {
		vec3 q0 = dFdx( eye_pos.xyz );
		vec3 q1 = dFdy( eye_pos.xyz );
		vec2 st0 = dFdx( uv.st );
		vec2 st1 = dFdy( uv.st );
		vec3 N = surf_norm;
		vec3 q1perp = cross( q1, N );
		vec3 q0perp = cross( N, q0 );
		vec3 T = q1perp * st0.x + q0perp * st1.x;
		vec3 B = q1perp * st0.y + q0perp * st1.y;
		float det = max( dot( T, T ), dot( B, B ) );
		float scale = ( det == 0.0 ) ? 0.0 : inversesqrt( det );
		return mat3( T * scale, B * scale, N );
	}
#endif`,N2=`#ifdef USE_CLEARCOAT
	vec3 clearcoatNormal = nonPerturbedNormal;
#endif`,U2=`#ifdef USE_CLEARCOAT_NORMALMAP
	vec3 clearcoatMapN = texture2D( clearcoatNormalMap, vClearcoatNormalMapUv ).xyz * 2.0 - 1.0;
	clearcoatMapN.xy *= clearcoatNormalScale;
	clearcoatNormal = normalize( tbn2 * clearcoatMapN );
#endif`,F2=`#ifdef USE_CLEARCOATMAP
	uniform sampler2D clearcoatMap;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	uniform sampler2D clearcoatNormalMap;
	uniform vec2 clearcoatNormalScale;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	uniform sampler2D clearcoatRoughnessMap;
#endif`,O2=`#ifdef USE_IRIDESCENCEMAP
	uniform sampler2D iridescenceMap;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	uniform sampler2D iridescenceThicknessMap;
#endif`,B2=`#ifdef OPAQUE
diffuseColor.a = 1.0;
#endif
#ifdef USE_TRANSMISSION
diffuseColor.a *= material.transmissionAlpha;
#endif
gl_FragColor = vec4( outgoingLight, diffuseColor.a );`,k2=`vec3 packNormalToRGB( const in vec3 normal ) {
	return normalize( normal ) * 0.5 + 0.5;
}
vec3 unpackRGBToNormal( const in vec3 rgb ) {
	return 2.0 * rgb.xyz - 1.0;
}
const float PackUpscale = 256. / 255.;const float UnpackDownscale = 255. / 256.;const float ShiftRight8 = 1. / 256.;
const float Inv255 = 1. / 255.;
const vec4 PackFactors = vec4( 1.0, 256.0, 256.0 * 256.0, 256.0 * 256.0 * 256.0 );
const vec2 UnpackFactors2 = vec2( UnpackDownscale, 1.0 / PackFactors.g );
const vec3 UnpackFactors3 = vec3( UnpackDownscale / PackFactors.rg, 1.0 / PackFactors.b );
const vec4 UnpackFactors4 = vec4( UnpackDownscale / PackFactors.rgb, 1.0 / PackFactors.a );
vec4 packDepthToRGBA( const in float v ) {
	if( v <= 0.0 )
		return vec4( 0., 0., 0., 0. );
	if( v >= 1.0 )
		return vec4( 1., 1., 1., 1. );
	float vuf;
	float af = modf( v * PackFactors.a, vuf );
	float bf = modf( vuf * ShiftRight8, vuf );
	float gf = modf( vuf * ShiftRight8, vuf );
	return vec4( vuf * Inv255, gf * PackUpscale, bf * PackUpscale, af );
}
vec3 packDepthToRGB( const in float v ) {
	if( v <= 0.0 )
		return vec3( 0., 0., 0. );
	if( v >= 1.0 )
		return vec3( 1., 1., 1. );
	float vuf;
	float bf = modf( v * PackFactors.b, vuf );
	float gf = modf( vuf * ShiftRight8, vuf );
	return vec3( vuf * Inv255, gf * PackUpscale, bf );
}
vec2 packDepthToRG( const in float v ) {
	if( v <= 0.0 )
		return vec2( 0., 0. );
	if( v >= 1.0 )
		return vec2( 1., 1. );
	float vuf;
	float gf = modf( v * 256., vuf );
	return vec2( vuf * Inv255, gf );
}
float unpackRGBAToDepth( const in vec4 v ) {
	return dot( v, UnpackFactors4 );
}
float unpackRGBToDepth( const in vec3 v ) {
	return dot( v, UnpackFactors3 );
}
float unpackRGToDepth( const in vec2 v ) {
	return v.r * UnpackFactors2.r + v.g * UnpackFactors2.g;
}
vec4 pack2HalfToRGBA( const in vec2 v ) {
	vec4 r = vec4( v.x, fract( v.x * 255.0 ), v.y, fract( v.y * 255.0 ) );
	return vec4( r.x - r.y / 255.0, r.y, r.z - r.w / 255.0, r.w );
}
vec2 unpackRGBATo2Half( const in vec4 v ) {
	return vec2( v.x + ( v.y / 255.0 ), v.z + ( v.w / 255.0 ) );
}
float viewZToOrthographicDepth( const in float viewZ, const in float near, const in float far ) {
	return ( viewZ + near ) / ( near - far );
}
float orthographicDepthToViewZ( const in float depth, const in float near, const in float far ) {
	return depth * ( near - far ) - near;
}
float viewZToPerspectiveDepth( const in float viewZ, const in float near, const in float far ) {
	return ( ( near + viewZ ) * far ) / ( ( far - near ) * viewZ );
}
float perspectiveDepthToViewZ( const in float depth, const in float near, const in float far ) {
	return ( near * far ) / ( ( far - near ) * depth - far );
}`,H2=`#ifdef PREMULTIPLIED_ALPHA
	gl_FragColor.rgb *= gl_FragColor.a;
#endif`,z2=`vec4 mvPosition = vec4( transformed, 1.0 );
#ifdef USE_BATCHING
	mvPosition = batchingMatrix * mvPosition;
#endif
#ifdef USE_INSTANCING
	mvPosition = instanceMatrix * mvPosition;
#endif
mvPosition = modelViewMatrix * mvPosition;
gl_Position = projectionMatrix * mvPosition;`,V2=`#ifdef DITHERING
	gl_FragColor.rgb = dithering( gl_FragColor.rgb );
#endif`,Q2=`#ifdef DITHERING
	vec3 dithering( vec3 color ) {
		float grid_position = rand( gl_FragCoord.xy );
		vec3 dither_shift_RGB = vec3( 0.25 / 255.0, -0.25 / 255.0, 0.25 / 255.0 );
		dither_shift_RGB = mix( 2.0 * dither_shift_RGB, -2.0 * dither_shift_RGB, grid_position );
		return color + dither_shift_RGB;
	}
#endif`,G2=`float roughnessFactor = roughness;
#ifdef USE_ROUGHNESSMAP
	vec4 texelRoughness = texture2D( roughnessMap, vRoughnessMapUv );
	roughnessFactor *= texelRoughness.g;
#endif`,W2=`#ifdef USE_ROUGHNESSMAP
	uniform sampler2D roughnessMap;
#endif`,X2=`#if NUM_SPOT_LIGHT_COORDS > 0
	varying vec4 vSpotLightCoord[ NUM_SPOT_LIGHT_COORDS ];
#endif
#if NUM_SPOT_LIGHT_MAPS > 0
	uniform sampler2D spotLightMap[ NUM_SPOT_LIGHT_MAPS ];
#endif
#ifdef USE_SHADOWMAP
	#if NUM_DIR_LIGHT_SHADOWS > 0
		uniform sampler2D directionalShadowMap[ NUM_DIR_LIGHT_SHADOWS ];
		varying vec4 vDirectionalShadowCoord[ NUM_DIR_LIGHT_SHADOWS ];
		struct DirectionalLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform DirectionalLightShadow directionalLightShadows[ NUM_DIR_LIGHT_SHADOWS ];
	#endif
	#if NUM_SPOT_LIGHT_SHADOWS > 0
		uniform sampler2D spotShadowMap[ NUM_SPOT_LIGHT_SHADOWS ];
		struct SpotLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform SpotLightShadow spotLightShadows[ NUM_SPOT_LIGHT_SHADOWS ];
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
		uniform sampler2D pointShadowMap[ NUM_POINT_LIGHT_SHADOWS ];
		varying vec4 vPointShadowCoord[ NUM_POINT_LIGHT_SHADOWS ];
		struct PointLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
			float shadowCameraNear;
			float shadowCameraFar;
		};
		uniform PointLightShadow pointLightShadows[ NUM_POINT_LIGHT_SHADOWS ];
	#endif
	float texture2DCompare( sampler2D depths, vec2 uv, float compare ) {
		return step( compare, unpackRGBAToDepth( texture2D( depths, uv ) ) );
	}
	vec2 texture2DDistribution( sampler2D shadow, vec2 uv ) {
		return unpackRGBATo2Half( texture2D( shadow, uv ) );
	}
	float VSMShadow (sampler2D shadow, vec2 uv, float compare ){
		float occlusion = 1.0;
		vec2 distribution = texture2DDistribution( shadow, uv );
		float hard_shadow = step( compare , distribution.x );
		if (hard_shadow != 1.0 ) {
			float distance = compare - distribution.x ;
			float variance = max( 0.00000, distribution.y * distribution.y );
			float softness_probability = variance / (variance + distance * distance );			softness_probability = clamp( ( softness_probability - 0.3 ) / ( 0.95 - 0.3 ), 0.0, 1.0 );			occlusion = clamp( max( hard_shadow, softness_probability ), 0.0, 1.0 );
		}
		return occlusion;
	}
	float getShadow( sampler2D shadowMap, vec2 shadowMapSize, float shadowIntensity, float shadowBias, float shadowRadius, vec4 shadowCoord ) {
		float shadow = 1.0;
		shadowCoord.xyz /= shadowCoord.w;
		shadowCoord.z += shadowBias;
		bool inFrustum = shadowCoord.x >= 0.0 && shadowCoord.x <= 1.0 && shadowCoord.y >= 0.0 && shadowCoord.y <= 1.0;
		bool frustumTest = inFrustum && shadowCoord.z <= 1.0;
		if ( frustumTest ) {
		#if defined( SHADOWMAP_TYPE_PCF )
			vec2 texelSize = vec2( 1.0 ) / shadowMapSize;
			float dx0 = - texelSize.x * shadowRadius;
			float dy0 = - texelSize.y * shadowRadius;
			float dx1 = + texelSize.x * shadowRadius;
			float dy1 = + texelSize.y * shadowRadius;
			float dx2 = dx0 / 2.0;
			float dy2 = dy0 / 2.0;
			float dx3 = dx1 / 2.0;
			float dy3 = dy1 / 2.0;
			shadow = (
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx0, dy0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx1, dy0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx2, dy2 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy2 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx3, dy2 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx0, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx2, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy, shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx3, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx1, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx2, dy3 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy3 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx3, dy3 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx0, dy1 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( 0.0, dy1 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, shadowCoord.xy + vec2( dx1, dy1 ), shadowCoord.z )
			) * ( 1.0 / 17.0 );
		#elif defined( SHADOWMAP_TYPE_PCF_SOFT )
			vec2 texelSize = vec2( 1.0 ) / shadowMapSize;
			float dx = texelSize.x;
			float dy = texelSize.y;
			vec2 uv = shadowCoord.xy;
			vec2 f = fract( uv * shadowMapSize + 0.5 );
			uv -= f * texelSize;
			shadow = (
				texture2DCompare( shadowMap, uv, shadowCoord.z ) +
				texture2DCompare( shadowMap, uv + vec2( dx, 0.0 ), shadowCoord.z ) +
				texture2DCompare( shadowMap, uv + vec2( 0.0, dy ), shadowCoord.z ) +
				texture2DCompare( shadowMap, uv + texelSize, shadowCoord.z ) +
				mix( texture2DCompare( shadowMap, uv + vec2( -dx, 0.0 ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, 0.0 ), shadowCoord.z ),
					 f.x ) +
				mix( texture2DCompare( shadowMap, uv + vec2( -dx, dy ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, dy ), shadowCoord.z ),
					 f.x ) +
				mix( texture2DCompare( shadowMap, uv + vec2( 0.0, -dy ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( 0.0, 2.0 * dy ), shadowCoord.z ),
					 f.y ) +
				mix( texture2DCompare( shadowMap, uv + vec2( dx, -dy ), shadowCoord.z ),
					 texture2DCompare( shadowMap, uv + vec2( dx, 2.0 * dy ), shadowCoord.z ),
					 f.y ) +
				mix( mix( texture2DCompare( shadowMap, uv + vec2( -dx, -dy ), shadowCoord.z ),
						  texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, -dy ), shadowCoord.z ),
						  f.x ),
					 mix( texture2DCompare( shadowMap, uv + vec2( -dx, 2.0 * dy ), shadowCoord.z ),
						  texture2DCompare( shadowMap, uv + vec2( 2.0 * dx, 2.0 * dy ), shadowCoord.z ),
						  f.x ),
					 f.y )
			) * ( 1.0 / 9.0 );
		#elif defined( SHADOWMAP_TYPE_VSM )
			shadow = VSMShadow( shadowMap, shadowCoord.xy, shadowCoord.z );
		#else
			shadow = texture2DCompare( shadowMap, shadowCoord.xy, shadowCoord.z );
		#endif
		}
		return mix( 1.0, shadow, shadowIntensity );
	}
	vec2 cubeToUV( vec3 v, float texelSizeY ) {
		vec3 absV = abs( v );
		float scaleToCube = 1.0 / max( absV.x, max( absV.y, absV.z ) );
		absV *= scaleToCube;
		v *= scaleToCube * ( 1.0 - 2.0 * texelSizeY );
		vec2 planar = v.xy;
		float almostATexel = 1.5 * texelSizeY;
		float almostOne = 1.0 - almostATexel;
		if ( absV.z >= almostOne ) {
			if ( v.z > 0.0 )
				planar.x = 4.0 - v.x;
		} else if ( absV.x >= almostOne ) {
			float signX = sign( v.x );
			planar.x = v.z * signX + 2.0 * signX;
		} else if ( absV.y >= almostOne ) {
			float signY = sign( v.y );
			planar.x = v.x + 2.0 * signY + 2.0;
			planar.y = v.z * signY - 2.0;
		}
		return vec2( 0.125, 0.25 ) * planar + vec2( 0.375, 0.75 );
	}
	float getPointShadow( sampler2D shadowMap, vec2 shadowMapSize, float shadowIntensity, float shadowBias, float shadowRadius, vec4 shadowCoord, float shadowCameraNear, float shadowCameraFar ) {
		float shadow = 1.0;
		vec3 lightToPosition = shadowCoord.xyz;
		
		float lightToPositionLength = length( lightToPosition );
		if ( lightToPositionLength - shadowCameraFar <= 0.0 && lightToPositionLength - shadowCameraNear >= 0.0 ) {
			float dp = ( lightToPositionLength - shadowCameraNear ) / ( shadowCameraFar - shadowCameraNear );			dp += shadowBias;
			vec3 bd3D = normalize( lightToPosition );
			vec2 texelSize = vec2( 1.0 ) / ( shadowMapSize * vec2( 4.0, 2.0 ) );
			#if defined( SHADOWMAP_TYPE_PCF ) || defined( SHADOWMAP_TYPE_PCF_SOFT ) || defined( SHADOWMAP_TYPE_VSM )
				vec2 offset = vec2( - 1, 1 ) * shadowRadius * texelSize.y;
				shadow = (
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xyy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yyy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xyx, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yyx, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xxy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yxy, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.xxx, texelSize.y ), dp ) +
					texture2DCompare( shadowMap, cubeToUV( bd3D + offset.yxx, texelSize.y ), dp )
				) * ( 1.0 / 9.0 );
			#else
				shadow = texture2DCompare( shadowMap, cubeToUV( bd3D, texelSize.y ), dp );
			#endif
		}
		return mix( 1.0, shadow, shadowIntensity );
	}
#endif`,q2=`#if NUM_SPOT_LIGHT_COORDS > 0
	uniform mat4 spotLightMatrix[ NUM_SPOT_LIGHT_COORDS ];
	varying vec4 vSpotLightCoord[ NUM_SPOT_LIGHT_COORDS ];
#endif
#ifdef USE_SHADOWMAP
	#if NUM_DIR_LIGHT_SHADOWS > 0
		uniform mat4 directionalShadowMatrix[ NUM_DIR_LIGHT_SHADOWS ];
		varying vec4 vDirectionalShadowCoord[ NUM_DIR_LIGHT_SHADOWS ];
		struct DirectionalLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform DirectionalLightShadow directionalLightShadows[ NUM_DIR_LIGHT_SHADOWS ];
	#endif
	#if NUM_SPOT_LIGHT_SHADOWS > 0
		struct SpotLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
		};
		uniform SpotLightShadow spotLightShadows[ NUM_SPOT_LIGHT_SHADOWS ];
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
		uniform mat4 pointShadowMatrix[ NUM_POINT_LIGHT_SHADOWS ];
		varying vec4 vPointShadowCoord[ NUM_POINT_LIGHT_SHADOWS ];
		struct PointLightShadow {
			float shadowIntensity;
			float shadowBias;
			float shadowNormalBias;
			float shadowRadius;
			vec2 shadowMapSize;
			float shadowCameraNear;
			float shadowCameraFar;
		};
		uniform PointLightShadow pointLightShadows[ NUM_POINT_LIGHT_SHADOWS ];
	#endif
#endif`,Y2=`#if ( defined( USE_SHADOWMAP ) && ( NUM_DIR_LIGHT_SHADOWS > 0 || NUM_POINT_LIGHT_SHADOWS > 0 ) ) || ( NUM_SPOT_LIGHT_COORDS > 0 )
	vec3 shadowWorldNormal = inverseTransformDirection( transformedNormal, viewMatrix );
	vec4 shadowWorldPosition;
#endif
#if defined( USE_SHADOWMAP )
	#if NUM_DIR_LIGHT_SHADOWS > 0
		#pragma unroll_loop_start
		for ( int i = 0; i < NUM_DIR_LIGHT_SHADOWS; i ++ ) {
			shadowWorldPosition = worldPosition + vec4( shadowWorldNormal * directionalLightShadows[ i ].shadowNormalBias, 0 );
			vDirectionalShadowCoord[ i ] = directionalShadowMatrix[ i ] * shadowWorldPosition;
		}
		#pragma unroll_loop_end
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
		#pragma unroll_loop_start
		for ( int i = 0; i < NUM_POINT_LIGHT_SHADOWS; i ++ ) {
			shadowWorldPosition = worldPosition + vec4( shadowWorldNormal * pointLightShadows[ i ].shadowNormalBias, 0 );
			vPointShadowCoord[ i ] = pointShadowMatrix[ i ] * shadowWorldPosition;
		}
		#pragma unroll_loop_end
	#endif
#endif
#if NUM_SPOT_LIGHT_COORDS > 0
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_SPOT_LIGHT_COORDS; i ++ ) {
		shadowWorldPosition = worldPosition;
		#if ( defined( USE_SHADOWMAP ) && UNROLLED_LOOP_INDEX < NUM_SPOT_LIGHT_SHADOWS )
			shadowWorldPosition.xyz += shadowWorldNormal * spotLightShadows[ i ].shadowNormalBias;
		#endif
		vSpotLightCoord[ i ] = spotLightMatrix[ i ] * shadowWorldPosition;
	}
	#pragma unroll_loop_end
#endif`,Z2=`float getShadowMask() {
	float shadow = 1.0;
	#ifdef USE_SHADOWMAP
	#if NUM_DIR_LIGHT_SHADOWS > 0
	DirectionalLightShadow directionalLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_DIR_LIGHT_SHADOWS; i ++ ) {
		directionalLight = directionalLightShadows[ i ];
		shadow *= receiveShadow ? getShadow( directionalShadowMap[ i ], directionalLight.shadowMapSize, directionalLight.shadowIntensity, directionalLight.shadowBias, directionalLight.shadowRadius, vDirectionalShadowCoord[ i ] ) : 1.0;
	}
	#pragma unroll_loop_end
	#endif
	#if NUM_SPOT_LIGHT_SHADOWS > 0
	SpotLightShadow spotLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_SPOT_LIGHT_SHADOWS; i ++ ) {
		spotLight = spotLightShadows[ i ];
		shadow *= receiveShadow ? getShadow( spotShadowMap[ i ], spotLight.shadowMapSize, spotLight.shadowIntensity, spotLight.shadowBias, spotLight.shadowRadius, vSpotLightCoord[ i ] ) : 1.0;
	}
	#pragma unroll_loop_end
	#endif
	#if NUM_POINT_LIGHT_SHADOWS > 0
	PointLightShadow pointLight;
	#pragma unroll_loop_start
	for ( int i = 0; i < NUM_POINT_LIGHT_SHADOWS; i ++ ) {
		pointLight = pointLightShadows[ i ];
		shadow *= receiveShadow ? getPointShadow( pointShadowMap[ i ], pointLight.shadowMapSize, pointLight.shadowIntensity, pointLight.shadowBias, pointLight.shadowRadius, vPointShadowCoord[ i ], pointLight.shadowCameraNear, pointLight.shadowCameraFar ) : 1.0;
	}
	#pragma unroll_loop_end
	#endif
	#endif
	return shadow;
}`,$2=`#ifdef USE_SKINNING
	mat4 boneMatX = getBoneMatrix( skinIndex.x );
	mat4 boneMatY = getBoneMatrix( skinIndex.y );
	mat4 boneMatZ = getBoneMatrix( skinIndex.z );
	mat4 boneMatW = getBoneMatrix( skinIndex.w );
#endif`,K2=`#ifdef USE_SKINNING
	uniform mat4 bindMatrix;
	uniform mat4 bindMatrixInverse;
	uniform highp sampler2D boneTexture;
	mat4 getBoneMatrix( const in float i ) {
		int size = textureSize( boneTexture, 0 ).x;
		int j = int( i ) * 4;
		int x = j % size;
		int y = j / size;
		vec4 v1 = texelFetch( boneTexture, ivec2( x, y ), 0 );
		vec4 v2 = texelFetch( boneTexture, ivec2( x + 1, y ), 0 );
		vec4 v3 = texelFetch( boneTexture, ivec2( x + 2, y ), 0 );
		vec4 v4 = texelFetch( boneTexture, ivec2( x + 3, y ), 0 );
		return mat4( v1, v2, v3, v4 );
	}
#endif`,J2=`#ifdef USE_SKINNING
	vec4 skinVertex = bindMatrix * vec4( transformed, 1.0 );
	vec4 skinned = vec4( 0.0 );
	skinned += boneMatX * skinVertex * skinWeight.x;
	skinned += boneMatY * skinVertex * skinWeight.y;
	skinned += boneMatZ * skinVertex * skinWeight.z;
	skinned += boneMatW * skinVertex * skinWeight.w;
	transformed = ( bindMatrixInverse * skinned ).xyz;
#endif`,j2=`#ifdef USE_SKINNING
	mat4 skinMatrix = mat4( 0.0 );
	skinMatrix += skinWeight.x * boneMatX;
	skinMatrix += skinWeight.y * boneMatY;
	skinMatrix += skinWeight.z * boneMatZ;
	skinMatrix += skinWeight.w * boneMatW;
	skinMatrix = bindMatrixInverse * skinMatrix * bindMatrix;
	objectNormal = vec4( skinMatrix * vec4( objectNormal, 0.0 ) ).xyz;
	#ifdef USE_TANGENT
		objectTangent = vec4( skinMatrix * vec4( objectTangent, 0.0 ) ).xyz;
	#endif
#endif`,ty=`float specularStrength;
#ifdef USE_SPECULARMAP
	vec4 texelSpecular = texture2D( specularMap, vSpecularMapUv );
	specularStrength = texelSpecular.r;
#else
	specularStrength = 1.0;
#endif`,ey=`#ifdef USE_SPECULARMAP
	uniform sampler2D specularMap;
#endif`,ny=`#if defined( TONE_MAPPING )
	gl_FragColor.rgb = toneMapping( gl_FragColor.rgb );
#endif`,iy=`#ifndef saturate
#define saturate( a ) clamp( a, 0.0, 1.0 )
#endif
uniform float toneMappingExposure;
vec3 LinearToneMapping( vec3 color ) {
	return saturate( toneMappingExposure * color );
}
vec3 ReinhardToneMapping( vec3 color ) {
	color *= toneMappingExposure;
	return saturate( color / ( vec3( 1.0 ) + color ) );
}
vec3 CineonToneMapping( vec3 color ) {
	color *= toneMappingExposure;
	color = max( vec3( 0.0 ), color - 0.004 );
	return pow( ( color * ( 6.2 * color + 0.5 ) ) / ( color * ( 6.2 * color + 1.7 ) + 0.06 ), vec3( 2.2 ) );
}
vec3 RRTAndODTFit( vec3 v ) {
	vec3 a = v * ( v + 0.0245786 ) - 0.000090537;
	vec3 b = v * ( 0.983729 * v + 0.4329510 ) + 0.238081;
	return a / b;
}
vec3 ACESFilmicToneMapping( vec3 color ) {
	const mat3 ACESInputMat = mat3(
		vec3( 0.59719, 0.07600, 0.02840 ),		vec3( 0.35458, 0.90834, 0.13383 ),
		vec3( 0.04823, 0.01566, 0.83777 )
	);
	const mat3 ACESOutputMat = mat3(
		vec3(  1.60475, -0.10208, -0.00327 ),		vec3( -0.53108,  1.10813, -0.07276 ),
		vec3( -0.07367, -0.00605,  1.07602 )
	);
	color *= toneMappingExposure / 0.6;
	color = ACESInputMat * color;
	color = RRTAndODTFit( color );
	color = ACESOutputMat * color;
	return saturate( color );
}
const mat3 LINEAR_REC2020_TO_LINEAR_SRGB = mat3(
	vec3( 1.6605, - 0.1246, - 0.0182 ),
	vec3( - 0.5876, 1.1329, - 0.1006 ),
	vec3( - 0.0728, - 0.0083, 1.1187 )
);
const mat3 LINEAR_SRGB_TO_LINEAR_REC2020 = mat3(
	vec3( 0.6274, 0.0691, 0.0164 ),
	vec3( 0.3293, 0.9195, 0.0880 ),
	vec3( 0.0433, 0.0113, 0.8956 )
);
vec3 agxDefaultContrastApprox( vec3 x ) {
	vec3 x2 = x * x;
	vec3 x4 = x2 * x2;
	return + 15.5 * x4 * x2
		- 40.14 * x4 * x
		+ 31.96 * x4
		- 6.868 * x2 * x
		+ 0.4298 * x2
		+ 0.1191 * x
		- 0.00232;
}
vec3 AgXToneMapping( vec3 color ) {
	const mat3 AgXInsetMatrix = mat3(
		vec3( 0.856627153315983, 0.137318972929847, 0.11189821299995 ),
		vec3( 0.0951212405381588, 0.761241990602591, 0.0767994186031903 ),
		vec3( 0.0482516061458583, 0.101439036467562, 0.811302368396859 )
	);
	const mat3 AgXOutsetMatrix = mat3(
		vec3( 1.1271005818144368, - 0.1413297634984383, - 0.14132976349843826 ),
		vec3( - 0.11060664309660323, 1.157823702216272, - 0.11060664309660294 ),
		vec3( - 0.016493938717834573, - 0.016493938717834257, 1.2519364065950405 )
	);
	const float AgxMinEv = - 12.47393;	const float AgxMaxEv = 4.026069;
	color *= toneMappingExposure;
	color = LINEAR_SRGB_TO_LINEAR_REC2020 * color;
	color = AgXInsetMatrix * color;
	color = max( color, 1e-10 );	color = log2( color );
	color = ( color - AgxMinEv ) / ( AgxMaxEv - AgxMinEv );
	color = clamp( color, 0.0, 1.0 );
	color = agxDefaultContrastApprox( color );
	color = AgXOutsetMatrix * color;
	color = pow( max( vec3( 0.0 ), color ), vec3( 2.2 ) );
	color = LINEAR_REC2020_TO_LINEAR_SRGB * color;
	color = clamp( color, 0.0, 1.0 );
	return color;
}
vec3 NeutralToneMapping( vec3 color ) {
	const float StartCompression = 0.8 - 0.04;
	const float Desaturation = 0.15;
	color *= toneMappingExposure;
	float x = min( color.r, min( color.g, color.b ) );
	float offset = x < 0.08 ? x - 6.25 * x * x : 0.04;
	color -= offset;
	float peak = max( color.r, max( color.g, color.b ) );
	if ( peak < StartCompression ) return color;
	float d = 1. - StartCompression;
	float newPeak = 1. - d * d / ( peak + d - StartCompression );
	color *= newPeak / peak;
	float g = 1. - 1. / ( Desaturation * ( peak - newPeak ) + 1. );
	return mix( color, vec3( newPeak ), g );
}
vec3 CustomToneMapping( vec3 color ) { return color; }`,sy=`#ifdef USE_TRANSMISSION
	material.transmission = transmission;
	material.transmissionAlpha = 1.0;
	material.thickness = thickness;
	material.attenuationDistance = attenuationDistance;
	material.attenuationColor = attenuationColor;
	#ifdef USE_TRANSMISSIONMAP
		material.transmission *= texture2D( transmissionMap, vTransmissionMapUv ).r;
	#endif
	#ifdef USE_THICKNESSMAP
		material.thickness *= texture2D( thicknessMap, vThicknessMapUv ).g;
	#endif
	vec3 pos = vWorldPosition;
	vec3 v = normalize( cameraPosition - pos );
	vec3 n = inverseTransformDirection( normal, viewMatrix );
	vec4 transmitted = getIBLVolumeRefraction(
		n, v, material.roughness, material.diffuseColor, material.specularColor, material.specularF90,
		pos, modelMatrix, viewMatrix, projectionMatrix, material.dispersion, material.ior, material.thickness,
		material.attenuationColor, material.attenuationDistance );
	material.transmissionAlpha = mix( material.transmissionAlpha, transmitted.a, material.transmission );
	totalDiffuse = mix( totalDiffuse, transmitted.rgb, material.transmission );
#endif`,ry=`#ifdef USE_TRANSMISSION
	uniform float transmission;
	uniform float thickness;
	uniform float attenuationDistance;
	uniform vec3 attenuationColor;
	#ifdef USE_TRANSMISSIONMAP
		uniform sampler2D transmissionMap;
	#endif
	#ifdef USE_THICKNESSMAP
		uniform sampler2D thicknessMap;
	#endif
	uniform vec2 transmissionSamplerSize;
	uniform sampler2D transmissionSamplerMap;
	uniform mat4 modelMatrix;
	uniform mat4 projectionMatrix;
	varying vec3 vWorldPosition;
	float w0( float a ) {
		return ( 1.0 / 6.0 ) * ( a * ( a * ( - a + 3.0 ) - 3.0 ) + 1.0 );
	}
	float w1( float a ) {
		return ( 1.0 / 6.0 ) * ( a *  a * ( 3.0 * a - 6.0 ) + 4.0 );
	}
	float w2( float a ){
		return ( 1.0 / 6.0 ) * ( a * ( a * ( - 3.0 * a + 3.0 ) + 3.0 ) + 1.0 );
	}
	float w3( float a ) {
		return ( 1.0 / 6.0 ) * ( a * a * a );
	}
	float g0( float a ) {
		return w0( a ) + w1( a );
	}
	float g1( float a ) {
		return w2( a ) + w3( a );
	}
	float h0( float a ) {
		return - 1.0 + w1( a ) / ( w0( a ) + w1( a ) );
	}
	float h1( float a ) {
		return 1.0 + w3( a ) / ( w2( a ) + w3( a ) );
	}
	vec4 bicubic( sampler2D tex, vec2 uv, vec4 texelSize, float lod ) {
		uv = uv * texelSize.zw + 0.5;
		vec2 iuv = floor( uv );
		vec2 fuv = fract( uv );
		float g0x = g0( fuv.x );
		float g1x = g1( fuv.x );
		float h0x = h0( fuv.x );
		float h1x = h1( fuv.x );
		float h0y = h0( fuv.y );
		float h1y = h1( fuv.y );
		vec2 p0 = ( vec2( iuv.x + h0x, iuv.y + h0y ) - 0.5 ) * texelSize.xy;
		vec2 p1 = ( vec2( iuv.x + h1x, iuv.y + h0y ) - 0.5 ) * texelSize.xy;
		vec2 p2 = ( vec2( iuv.x + h0x, iuv.y + h1y ) - 0.5 ) * texelSize.xy;
		vec2 p3 = ( vec2( iuv.x + h1x, iuv.y + h1y ) - 0.5 ) * texelSize.xy;
		return g0( fuv.y ) * ( g0x * textureLod( tex, p0, lod ) + g1x * textureLod( tex, p1, lod ) ) +
			g1( fuv.y ) * ( g0x * textureLod( tex, p2, lod ) + g1x * textureLod( tex, p3, lod ) );
	}
	vec4 textureBicubic( sampler2D sampler, vec2 uv, float lod ) {
		vec2 fLodSize = vec2( textureSize( sampler, int( lod ) ) );
		vec2 cLodSize = vec2( textureSize( sampler, int( lod + 1.0 ) ) );
		vec2 fLodSizeInv = 1.0 / fLodSize;
		vec2 cLodSizeInv = 1.0 / cLodSize;
		vec4 fSample = bicubic( sampler, uv, vec4( fLodSizeInv, fLodSize ), floor( lod ) );
		vec4 cSample = bicubic( sampler, uv, vec4( cLodSizeInv, cLodSize ), ceil( lod ) );
		return mix( fSample, cSample, fract( lod ) );
	}
	vec3 getVolumeTransmissionRay( const in vec3 n, const in vec3 v, const in float thickness, const in float ior, const in mat4 modelMatrix ) {
		vec3 refractionVector = refract( - v, normalize( n ), 1.0 / ior );
		vec3 modelScale;
		modelScale.x = length( vec3( modelMatrix[ 0 ].xyz ) );
		modelScale.y = length( vec3( modelMatrix[ 1 ].xyz ) );
		modelScale.z = length( vec3( modelMatrix[ 2 ].xyz ) );
		return normalize( refractionVector ) * thickness * modelScale;
	}
	float applyIorToRoughness( const in float roughness, const in float ior ) {
		return roughness * clamp( ior * 2.0 - 2.0, 0.0, 1.0 );
	}
	vec4 getTransmissionSample( const in vec2 fragCoord, const in float roughness, const in float ior ) {
		float lod = log2( transmissionSamplerSize.x ) * applyIorToRoughness( roughness, ior );
		return textureBicubic( transmissionSamplerMap, fragCoord.xy, lod );
	}
	vec3 volumeAttenuation( const in float transmissionDistance, const in vec3 attenuationColor, const in float attenuationDistance ) {
		if ( isinf( attenuationDistance ) ) {
			return vec3( 1.0 );
		} else {
			vec3 attenuationCoefficient = -log( attenuationColor ) / attenuationDistance;
			vec3 transmittance = exp( - attenuationCoefficient * transmissionDistance );			return transmittance;
		}
	}
	vec4 getIBLVolumeRefraction( const in vec3 n, const in vec3 v, const in float roughness, const in vec3 diffuseColor,
		const in vec3 specularColor, const in float specularF90, const in vec3 position, const in mat4 modelMatrix,
		const in mat4 viewMatrix, const in mat4 projMatrix, const in float dispersion, const in float ior, const in float thickness,
		const in vec3 attenuationColor, const in float attenuationDistance ) {
		vec4 transmittedLight;
		vec3 transmittance;
		#ifdef USE_DISPERSION
			float halfSpread = ( ior - 1.0 ) * 0.025 * dispersion;
			vec3 iors = vec3( ior - halfSpread, ior, ior + halfSpread );
			for ( int i = 0; i < 3; i ++ ) {
				vec3 transmissionRay = getVolumeTransmissionRay( n, v, thickness, iors[ i ], modelMatrix );
				vec3 refractedRayExit = position + transmissionRay;
				vec4 ndcPos = projMatrix * viewMatrix * vec4( refractedRayExit, 1.0 );
				vec2 refractionCoords = ndcPos.xy / ndcPos.w;
				refractionCoords += 1.0;
				refractionCoords /= 2.0;
				vec4 transmissionSample = getTransmissionSample( refractionCoords, roughness, iors[ i ] );
				transmittedLight[ i ] = transmissionSample[ i ];
				transmittedLight.a += transmissionSample.a;
				transmittance[ i ] = diffuseColor[ i ] * volumeAttenuation( length( transmissionRay ), attenuationColor, attenuationDistance )[ i ];
			}
			transmittedLight.a /= 3.0;
		#else
			vec3 transmissionRay = getVolumeTransmissionRay( n, v, thickness, ior, modelMatrix );
			vec3 refractedRayExit = position + transmissionRay;
			vec4 ndcPos = projMatrix * viewMatrix * vec4( refractedRayExit, 1.0 );
			vec2 refractionCoords = ndcPos.xy / ndcPos.w;
			refractionCoords += 1.0;
			refractionCoords /= 2.0;
			transmittedLight = getTransmissionSample( refractionCoords, roughness, ior );
			transmittance = diffuseColor * volumeAttenuation( length( transmissionRay ), attenuationColor, attenuationDistance );
		#endif
		vec3 attenuatedColor = transmittance * transmittedLight.rgb;
		vec3 F = EnvironmentBRDF( n, v, specularColor, specularF90, roughness );
		float transmittanceFactor = ( transmittance.r + transmittance.g + transmittance.b ) / 3.0;
		return vec4( ( 1.0 - F ) * attenuatedColor, 1.0 - ( 1.0 - transmittedLight.a ) * transmittanceFactor );
	}
#endif`,oy=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
	varying vec2 vUv;
#endif
#ifdef USE_MAP
	varying vec2 vMapUv;
#endif
#ifdef USE_ALPHAMAP
	varying vec2 vAlphaMapUv;
#endif
#ifdef USE_LIGHTMAP
	varying vec2 vLightMapUv;
#endif
#ifdef USE_AOMAP
	varying vec2 vAoMapUv;
#endif
#ifdef USE_BUMPMAP
	varying vec2 vBumpMapUv;
#endif
#ifdef USE_NORMALMAP
	varying vec2 vNormalMapUv;
#endif
#ifdef USE_EMISSIVEMAP
	varying vec2 vEmissiveMapUv;
#endif
#ifdef USE_METALNESSMAP
	varying vec2 vMetalnessMapUv;
#endif
#ifdef USE_ROUGHNESSMAP
	varying vec2 vRoughnessMapUv;
#endif
#ifdef USE_ANISOTROPYMAP
	varying vec2 vAnisotropyMapUv;
#endif
#ifdef USE_CLEARCOATMAP
	varying vec2 vClearcoatMapUv;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	varying vec2 vClearcoatNormalMapUv;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	varying vec2 vClearcoatRoughnessMapUv;
#endif
#ifdef USE_IRIDESCENCEMAP
	varying vec2 vIridescenceMapUv;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	varying vec2 vIridescenceThicknessMapUv;
#endif
#ifdef USE_SHEEN_COLORMAP
	varying vec2 vSheenColorMapUv;
#endif
#ifdef USE_SHEEN_ROUGHNESSMAP
	varying vec2 vSheenRoughnessMapUv;
#endif
#ifdef USE_SPECULARMAP
	varying vec2 vSpecularMapUv;
#endif
#ifdef USE_SPECULAR_COLORMAP
	varying vec2 vSpecularColorMapUv;
#endif
#ifdef USE_SPECULAR_INTENSITYMAP
	varying vec2 vSpecularIntensityMapUv;
#endif
#ifdef USE_TRANSMISSIONMAP
	uniform mat3 transmissionMapTransform;
	varying vec2 vTransmissionMapUv;
#endif
#ifdef USE_THICKNESSMAP
	uniform mat3 thicknessMapTransform;
	varying vec2 vThicknessMapUv;
#endif`,ay=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
	varying vec2 vUv;
#endif
#ifdef USE_MAP
	uniform mat3 mapTransform;
	varying vec2 vMapUv;
#endif
#ifdef USE_ALPHAMAP
	uniform mat3 alphaMapTransform;
	varying vec2 vAlphaMapUv;
#endif
#ifdef USE_LIGHTMAP
	uniform mat3 lightMapTransform;
	varying vec2 vLightMapUv;
#endif
#ifdef USE_AOMAP
	uniform mat3 aoMapTransform;
	varying vec2 vAoMapUv;
#endif
#ifdef USE_BUMPMAP
	uniform mat3 bumpMapTransform;
	varying vec2 vBumpMapUv;
#endif
#ifdef USE_NORMALMAP
	uniform mat3 normalMapTransform;
	varying vec2 vNormalMapUv;
#endif
#ifdef USE_DISPLACEMENTMAP
	uniform mat3 displacementMapTransform;
	varying vec2 vDisplacementMapUv;
#endif
#ifdef USE_EMISSIVEMAP
	uniform mat3 emissiveMapTransform;
	varying vec2 vEmissiveMapUv;
#endif
#ifdef USE_METALNESSMAP
	uniform mat3 metalnessMapTransform;
	varying vec2 vMetalnessMapUv;
#endif
#ifdef USE_ROUGHNESSMAP
	uniform mat3 roughnessMapTransform;
	varying vec2 vRoughnessMapUv;
#endif
#ifdef USE_ANISOTROPYMAP
	uniform mat3 anisotropyMapTransform;
	varying vec2 vAnisotropyMapUv;
#endif
#ifdef USE_CLEARCOATMAP
	uniform mat3 clearcoatMapTransform;
	varying vec2 vClearcoatMapUv;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	uniform mat3 clearcoatNormalMapTransform;
	varying vec2 vClearcoatNormalMapUv;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	uniform mat3 clearcoatRoughnessMapTransform;
	varying vec2 vClearcoatRoughnessMapUv;
#endif
#ifdef USE_SHEEN_COLORMAP
	uniform mat3 sheenColorMapTransform;
	varying vec2 vSheenColorMapUv;
#endif
#ifdef USE_SHEEN_ROUGHNESSMAP
	uniform mat3 sheenRoughnessMapTransform;
	varying vec2 vSheenRoughnessMapUv;
#endif
#ifdef USE_IRIDESCENCEMAP
	uniform mat3 iridescenceMapTransform;
	varying vec2 vIridescenceMapUv;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	uniform mat3 iridescenceThicknessMapTransform;
	varying vec2 vIridescenceThicknessMapUv;
#endif
#ifdef USE_SPECULARMAP
	uniform mat3 specularMapTransform;
	varying vec2 vSpecularMapUv;
#endif
#ifdef USE_SPECULAR_COLORMAP
	uniform mat3 specularColorMapTransform;
	varying vec2 vSpecularColorMapUv;
#endif
#ifdef USE_SPECULAR_INTENSITYMAP
	uniform mat3 specularIntensityMapTransform;
	varying vec2 vSpecularIntensityMapUv;
#endif
#ifdef USE_TRANSMISSIONMAP
	uniform mat3 transmissionMapTransform;
	varying vec2 vTransmissionMapUv;
#endif
#ifdef USE_THICKNESSMAP
	uniform mat3 thicknessMapTransform;
	varying vec2 vThicknessMapUv;
#endif`,ly=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
	vUv = vec3( uv, 1 ).xy;
#endif
#ifdef USE_MAP
	vMapUv = ( mapTransform * vec3( MAP_UV, 1 ) ).xy;
#endif
#ifdef USE_ALPHAMAP
	vAlphaMapUv = ( alphaMapTransform * vec3( ALPHAMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_LIGHTMAP
	vLightMapUv = ( lightMapTransform * vec3( LIGHTMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_AOMAP
	vAoMapUv = ( aoMapTransform * vec3( AOMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_BUMPMAP
	vBumpMapUv = ( bumpMapTransform * vec3( BUMPMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_NORMALMAP
	vNormalMapUv = ( normalMapTransform * vec3( NORMALMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_DISPLACEMENTMAP
	vDisplacementMapUv = ( displacementMapTransform * vec3( DISPLACEMENTMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_EMISSIVEMAP
	vEmissiveMapUv = ( emissiveMapTransform * vec3( EMISSIVEMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_METALNESSMAP
	vMetalnessMapUv = ( metalnessMapTransform * vec3( METALNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_ROUGHNESSMAP
	vRoughnessMapUv = ( roughnessMapTransform * vec3( ROUGHNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_ANISOTROPYMAP
	vAnisotropyMapUv = ( anisotropyMapTransform * vec3( ANISOTROPYMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_CLEARCOATMAP
	vClearcoatMapUv = ( clearcoatMapTransform * vec3( CLEARCOATMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	vClearcoatNormalMapUv = ( clearcoatNormalMapTransform * vec3( CLEARCOAT_NORMALMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	vClearcoatRoughnessMapUv = ( clearcoatRoughnessMapTransform * vec3( CLEARCOAT_ROUGHNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_IRIDESCENCEMAP
	vIridescenceMapUv = ( iridescenceMapTransform * vec3( IRIDESCENCEMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	vIridescenceThicknessMapUv = ( iridescenceThicknessMapTransform * vec3( IRIDESCENCE_THICKNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SHEEN_COLORMAP
	vSheenColorMapUv = ( sheenColorMapTransform * vec3( SHEEN_COLORMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SHEEN_ROUGHNESSMAP
	vSheenRoughnessMapUv = ( sheenRoughnessMapTransform * vec3( SHEEN_ROUGHNESSMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SPECULARMAP
	vSpecularMapUv = ( specularMapTransform * vec3( SPECULARMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SPECULAR_COLORMAP
	vSpecularColorMapUv = ( specularColorMapTransform * vec3( SPECULAR_COLORMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_SPECULAR_INTENSITYMAP
	vSpecularIntensityMapUv = ( specularIntensityMapTransform * vec3( SPECULAR_INTENSITYMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_TRANSMISSIONMAP
	vTransmissionMapUv = ( transmissionMapTransform * vec3( TRANSMISSIONMAP_UV, 1 ) ).xy;
#endif
#ifdef USE_THICKNESSMAP
	vThicknessMapUv = ( thicknessMapTransform * vec3( THICKNESSMAP_UV, 1 ) ).xy;
#endif`,cy=`#if defined( USE_ENVMAP ) || defined( DISTANCE ) || defined ( USE_SHADOWMAP ) || defined ( USE_TRANSMISSION ) || NUM_SPOT_LIGHT_COORDS > 0
	vec4 worldPosition = vec4( transformed, 1.0 );
	#ifdef USE_BATCHING
		worldPosition = batchingMatrix * worldPosition;
	#endif
	#ifdef USE_INSTANCING
		worldPosition = instanceMatrix * worldPosition;
	#endif
	worldPosition = modelMatrix * worldPosition;
#endif`,hy=`varying vec2 vUv;
uniform mat3 uvTransform;
void main() {
	vUv = ( uvTransform * vec3( uv, 1 ) ).xy;
	gl_Position = vec4( position.xy, 1.0, 1.0 );
}`,uy=`uniform sampler2D t2D;
uniform float backgroundIntensity;
varying vec2 vUv;
void main() {
	vec4 texColor = texture2D( t2D, vUv );
	#ifdef DECODE_VIDEO_TEXTURE
		texColor = vec4( mix( pow( texColor.rgb * 0.9478672986 + vec3( 0.0521327014 ), vec3( 2.4 ) ), texColor.rgb * 0.0773993808, vec3( lessThanEqual( texColor.rgb, vec3( 0.04045 ) ) ) ), texColor.w );
	#endif
	texColor.rgb *= backgroundIntensity;
	gl_FragColor = texColor;
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,fy=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
	gl_Position.z = gl_Position.w;
}`,dy=`#ifdef ENVMAP_TYPE_CUBE
	uniform samplerCube envMap;
#elif defined( ENVMAP_TYPE_CUBE_UV )
	uniform sampler2D envMap;
#endif
uniform float flipEnvMap;
uniform float backgroundBlurriness;
uniform float backgroundIntensity;
uniform mat3 backgroundRotation;
varying vec3 vWorldDirection;
#include <cube_uv_reflection_fragment>
void main() {
	#ifdef ENVMAP_TYPE_CUBE
		vec4 texColor = textureCube( envMap, backgroundRotation * vec3( flipEnvMap * vWorldDirection.x, vWorldDirection.yz ) );
	#elif defined( ENVMAP_TYPE_CUBE_UV )
		vec4 texColor = textureCubeUV( envMap, backgroundRotation * vWorldDirection, backgroundBlurriness );
	#else
		vec4 texColor = vec4( 0.0, 0.0, 0.0, 1.0 );
	#endif
	texColor.rgb *= backgroundIntensity;
	gl_FragColor = texColor;
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,py=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
	gl_Position.z = gl_Position.w;
}`,my=`uniform samplerCube tCube;
uniform float tFlip;
uniform float opacity;
varying vec3 vWorldDirection;
void main() {
	vec4 texColor = textureCube( tCube, vec3( tFlip * vWorldDirection.x, vWorldDirection.yz ) );
	gl_FragColor = texColor;
	gl_FragColor.a *= opacity;
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,gy=`#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
varying vec2 vHighPrecisionZW;
void main() {
	#include <uv_vertex>
	#include <batching_vertex>
	#include <skinbase_vertex>
	#include <morphinstance_vertex>
	#ifdef USE_DISPLACEMENTMAP
		#include <beginnormal_vertex>
		#include <morphnormal_vertex>
		#include <skinnormal_vertex>
	#endif
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vHighPrecisionZW = gl_Position.zw;
}`,yy=`#if DEPTH_PACKING == 3200
	uniform float opacity;
#endif
#include <common>
#include <packing>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
varying vec2 vHighPrecisionZW;
void main() {
	vec4 diffuseColor = vec4( 1.0 );
	#include <clipping_planes_fragment>
	#if DEPTH_PACKING == 3200
		diffuseColor.a = opacity;
	#endif
	#include <map_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <logdepthbuf_fragment>
	float fragCoordZ = 0.5 * vHighPrecisionZW[0] / vHighPrecisionZW[1] + 0.5;
	#if DEPTH_PACKING == 3200
		gl_FragColor = vec4( vec3( 1.0 - fragCoordZ ), opacity );
	#elif DEPTH_PACKING == 3201
		gl_FragColor = packDepthToRGBA( fragCoordZ );
	#elif DEPTH_PACKING == 3202
		gl_FragColor = vec4( packDepthToRGB( fragCoordZ ), 1.0 );
	#elif DEPTH_PACKING == 3203
		gl_FragColor = vec4( packDepthToRG( fragCoordZ ), 0.0, 1.0 );
	#endif
}`,vy=`#define DISTANCE
varying vec3 vWorldPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <batching_vertex>
	#include <skinbase_vertex>
	#include <morphinstance_vertex>
	#ifdef USE_DISPLACEMENTMAP
		#include <beginnormal_vertex>
		#include <morphnormal_vertex>
		#include <skinnormal_vertex>
	#endif
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <worldpos_vertex>
	#include <clipping_planes_vertex>
	vWorldPosition = worldPosition.xyz;
}`,_y=`#define DISTANCE
uniform vec3 referencePosition;
uniform float nearDistance;
uniform float farDistance;
varying vec3 vWorldPosition;
#include <common>
#include <packing>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <clipping_planes_pars_fragment>
void main () {
	vec4 diffuseColor = vec4( 1.0 );
	#include <clipping_planes_fragment>
	#include <map_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	float dist = length( vWorldPosition - referencePosition );
	dist = ( dist - nearDistance ) / ( farDistance - nearDistance );
	dist = saturate( dist );
	gl_FragColor = packDepthToRGBA( dist );
}`,xy=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
}`,My=`uniform sampler2D tEquirect;
varying vec3 vWorldDirection;
#include <common>
void main() {
	vec3 direction = normalize( vWorldDirection );
	vec2 sampleUV = equirectUv( direction );
	gl_FragColor = texture2D( tEquirect, sampleUV );
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,by=`uniform float scale;
attribute float lineDistance;
varying float vLineDistance;
#include <common>
#include <uv_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	vLineDistance = scale * lineDistance;
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <fog_vertex>
}`,Sy=`uniform vec3 diffuse;
uniform float opacity;
uniform float dashSize;
uniform float totalSize;
varying float vLineDistance;
#include <common>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <fog_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	if ( mod( vLineDistance, totalSize ) > dashSize ) {
		discard;
	}
	vec3 outgoingLight = vec3( 0.0 );
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	outgoingLight = diffuseColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
}`,Ey=`#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <envmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#if defined ( USE_ENVMAP ) || defined ( USE_SKINNING )
		#include <beginnormal_vertex>
		#include <morphnormal_vertex>
		#include <skinbase_vertex>
		#include <skinnormal_vertex>
		#include <defaultnormal_vertex>
	#endif
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <worldpos_vertex>
	#include <envmap_vertex>
	#include <fog_vertex>
}`,wy=`uniform vec3 diffuse;
uniform float opacity;
#ifndef FLAT_SHADED
	varying vec3 vNormal;
#endif
#include <common>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_pars_fragment>
#include <fog_pars_fragment>
#include <specularmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <specularmap_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	#ifdef USE_LIGHTMAP
		vec4 lightMapTexel = texture2D( lightMap, vLightMapUv );
		reflectedLight.indirectDiffuse += lightMapTexel.rgb * lightMapIntensity * RECIPROCAL_PI;
	#else
		reflectedLight.indirectDiffuse += vec3( 1.0 );
	#endif
	#include <aomap_fragment>
	reflectedLight.indirectDiffuse *= diffuseColor.rgb;
	vec3 outgoingLight = reflectedLight.indirectDiffuse;
	#include <envmap_fragment>
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,Ty=`#define LAMBERT
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <envmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <envmap_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,Ay=`#define LAMBERT
uniform vec3 diffuse;
uniform vec3 emissive;
uniform float opacity;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_pars_fragment>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_lambert_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <specularmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <specularmap_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_lambert_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 outgoingLight = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse + totalEmissiveRadiance;
	#include <envmap_fragment>
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,Ry=`#define MATCAP
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <color_pars_vertex>
#include <displacementmap_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <fog_vertex>
	vViewPosition = - mvPosition.xyz;
}`,Cy=`#define MATCAP
uniform vec3 diffuse;
uniform float opacity;
uniform sampler2D matcap;
varying vec3 vViewPosition;
#include <common>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <fog_pars_fragment>
#include <normal_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	vec3 viewDir = normalize( vViewPosition );
	vec3 x = normalize( vec3( viewDir.z, 0.0, - viewDir.x ) );
	vec3 y = cross( viewDir, x );
	vec2 uv = vec2( dot( x, normal ), dot( y, normal ) ) * 0.495 + 0.5;
	#ifdef USE_MATCAP
		vec4 matcapColor = texture2D( matcap, uv );
	#else
		vec4 matcapColor = vec4( vec3( mix( 0.2, 0.8, uv.y ) ), 1.0 );
	#endif
	vec3 outgoingLight = diffuseColor.rgb * matcapColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,Py=`#define NORMAL
#if defined( FLAT_SHADED ) || defined( USE_BUMPMAP ) || defined( USE_NORMALMAP_TANGENTSPACE )
	varying vec3 vViewPosition;
#endif
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphinstance_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
#if defined( FLAT_SHADED ) || defined( USE_BUMPMAP ) || defined( USE_NORMALMAP_TANGENTSPACE )
	vViewPosition = - mvPosition.xyz;
#endif
}`,Iy=`#define NORMAL
uniform float opacity;
#if defined( FLAT_SHADED ) || defined( USE_BUMPMAP ) || defined( USE_NORMALMAP_TANGENTSPACE )
	varying vec3 vViewPosition;
#endif
#include <packing>
#include <uv_pars_fragment>
#include <normal_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( 0.0, 0.0, 0.0, opacity );
	#include <clipping_planes_fragment>
	#include <logdepthbuf_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	gl_FragColor = vec4( packNormalToRGB( normal ), diffuseColor.a );
	#ifdef OPAQUE
		gl_FragColor.a = 1.0;
	#endif
}`,Ly=`#define PHONG
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <envmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphinstance_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <envmap_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,Dy=`#define PHONG
uniform vec3 diffuse;
uniform vec3 emissive;
uniform vec3 specular;
uniform float shininess;
uniform float opacity;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_pars_fragment>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_phong_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <specularmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <specularmap_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_phong_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 outgoingLight = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse + reflectedLight.directSpecular + reflectedLight.indirectSpecular + totalEmissiveRadiance;
	#include <envmap_fragment>
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,Ny=`#define STANDARD
varying vec3 vViewPosition;
#ifdef USE_TRANSMISSION
	varying vec3 vWorldPosition;
#endif
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
#ifdef USE_TRANSMISSION
	vWorldPosition = worldPosition.xyz;
#endif
}`,Uy=`#define STANDARD
#ifdef PHYSICAL
	#define IOR
	#define USE_SPECULAR
#endif
uniform vec3 diffuse;
uniform vec3 emissive;
uniform float roughness;
uniform float metalness;
uniform float opacity;
#ifdef IOR
	uniform float ior;
#endif
#ifdef USE_SPECULAR
	uniform float specularIntensity;
	uniform vec3 specularColor;
	#ifdef USE_SPECULAR_COLORMAP
		uniform sampler2D specularColorMap;
	#endif
	#ifdef USE_SPECULAR_INTENSITYMAP
		uniform sampler2D specularIntensityMap;
	#endif
#endif
#ifdef USE_CLEARCOAT
	uniform float clearcoat;
	uniform float clearcoatRoughness;
#endif
#ifdef USE_DISPERSION
	uniform float dispersion;
#endif
#ifdef USE_IRIDESCENCE
	uniform float iridescence;
	uniform float iridescenceIOR;
	uniform float iridescenceThicknessMinimum;
	uniform float iridescenceThicknessMaximum;
#endif
#ifdef USE_SHEEN
	uniform vec3 sheenColor;
	uniform float sheenRoughness;
	#ifdef USE_SHEEN_COLORMAP
		uniform sampler2D sheenColorMap;
	#endif
	#ifdef USE_SHEEN_ROUGHNESSMAP
		uniform sampler2D sheenRoughnessMap;
	#endif
#endif
#ifdef USE_ANISOTROPY
	uniform vec2 anisotropyVector;
	#ifdef USE_ANISOTROPYMAP
		uniform sampler2D anisotropyMap;
	#endif
#endif
varying vec3 vViewPosition;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <iridescence_fragment>
#include <cube_uv_reflection_fragment>
#include <envmap_common_pars_fragment>
#include <envmap_physical_pars_fragment>
#include <fog_pars_fragment>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_physical_pars_fragment>
#include <transmission_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <clearcoat_pars_fragment>
#include <iridescence_pars_fragment>
#include <roughnessmap_pars_fragment>
#include <metalnessmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <roughnessmap_fragment>
	#include <metalnessmap_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <clearcoat_normal_fragment_begin>
	#include <clearcoat_normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_physical_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 totalDiffuse = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse;
	vec3 totalSpecular = reflectedLight.directSpecular + reflectedLight.indirectSpecular;
	#include <transmission_fragment>
	vec3 outgoingLight = totalDiffuse + totalSpecular + totalEmissiveRadiance;
	#ifdef USE_SHEEN
		float sheenEnergyComp = 1.0 - 0.157 * max3( material.sheenColor );
		outgoingLight = outgoingLight * sheenEnergyComp + sheenSpecularDirect + sheenSpecularIndirect;
	#endif
	#ifdef USE_CLEARCOAT
		float dotNVcc = saturate( dot( geometryClearcoatNormal, geometryViewDir ) );
		vec3 Fcc = F_Schlick( material.clearcoatF0, material.clearcoatF90, dotNVcc );
		outgoingLight = outgoingLight * ( 1.0 - material.clearcoat * Fcc ) + ( clearcoatSpecularDirect + clearcoatSpecularIndirect ) * material.clearcoat;
	#endif
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,Fy=`#define TOON
varying vec3 vViewPosition;
#include <common>
#include <batching_pars_vertex>
#include <uv_pars_vertex>
#include <displacementmap_pars_vertex>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <normal_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <shadowmap_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <normal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <displacementmap_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	vViewPosition = - mvPosition.xyz;
	#include <worldpos_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,Oy=`#define TOON
uniform vec3 diffuse;
uniform vec3 emissive;
uniform float opacity;
#include <common>
#include <packing>
#include <dithering_pars_fragment>
#include <color_pars_fragment>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <aomap_pars_fragment>
#include <lightmap_pars_fragment>
#include <emissivemap_pars_fragment>
#include <gradientmap_pars_fragment>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <normal_pars_fragment>
#include <lights_toon_pars_fragment>
#include <shadowmap_pars_fragment>
#include <bumpmap_pars_fragment>
#include <normalmap_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	ReflectedLight reflectedLight = ReflectedLight( vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ), vec3( 0.0 ) );
	vec3 totalEmissiveRadiance = emissive;
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <color_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	#include <normal_fragment_begin>
	#include <normal_fragment_maps>
	#include <emissivemap_fragment>
	#include <lights_toon_fragment>
	#include <lights_fragment_begin>
	#include <lights_fragment_maps>
	#include <lights_fragment_end>
	#include <aomap_fragment>
	vec3 outgoingLight = reflectedLight.directDiffuse + reflectedLight.indirectDiffuse + totalEmissiveRadiance;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
	#include <dithering_fragment>
}`,By=`uniform float size;
uniform float scale;
#include <common>
#include <color_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
#ifdef USE_POINTS_UV
	varying vec2 vUv;
	uniform mat3 uvTransform;
#endif
void main() {
	#ifdef USE_POINTS_UV
		vUv = ( uvTransform * vec3( uv, 1 ) ).xy;
	#endif
	#include <color_vertex>
	#include <morphinstance_vertex>
	#include <morphcolor_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <project_vertex>
	gl_PointSize = size;
	#ifdef USE_SIZEATTENUATION
		bool isPerspective = isPerspectiveMatrix( projectionMatrix );
		if ( isPerspective ) gl_PointSize *= ( scale / - mvPosition.z );
	#endif
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <worldpos_vertex>
	#include <fog_vertex>
}`,ky=`uniform vec3 diffuse;
uniform float opacity;
#include <common>
#include <color_pars_fragment>
#include <map_particle_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <fog_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	vec3 outgoingLight = vec3( 0.0 );
	#include <logdepthbuf_fragment>
	#include <map_particle_fragment>
	#include <color_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	outgoingLight = diffuseColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
	#include <premultiplied_alpha_fragment>
}`,Hy=`#include <common>
#include <batching_pars_vertex>
#include <fog_pars_vertex>
#include <morphtarget_pars_vertex>
#include <skinning_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <shadowmap_pars_vertex>
void main() {
	#include <batching_vertex>
	#include <beginnormal_vertex>
	#include <morphinstance_vertex>
	#include <morphnormal_vertex>
	#include <skinbase_vertex>
	#include <skinnormal_vertex>
	#include <defaultnormal_vertex>
	#include <begin_vertex>
	#include <morphtarget_vertex>
	#include <skinning_vertex>
	#include <project_vertex>
	#include <logdepthbuf_vertex>
	#include <worldpos_vertex>
	#include <shadowmap_vertex>
	#include <fog_vertex>
}`,zy=`uniform vec3 color;
uniform float opacity;
#include <common>
#include <packing>
#include <fog_pars_fragment>
#include <bsdfs>
#include <lights_pars_begin>
#include <logdepthbuf_pars_fragment>
#include <shadowmap_pars_fragment>
#include <shadowmask_pars_fragment>
void main() {
	#include <logdepthbuf_fragment>
	gl_FragColor = vec4( color, opacity * ( 1.0 - getShadowMask() ) );
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
}`,Vy=`uniform float rotation;
uniform vec2 center;
#include <common>
#include <uv_pars_vertex>
#include <fog_pars_vertex>
#include <logdepthbuf_pars_vertex>
#include <clipping_planes_pars_vertex>
void main() {
	#include <uv_vertex>
	vec4 mvPosition = modelViewMatrix[ 3 ];
	vec2 scale = vec2( length( modelMatrix[ 0 ].xyz ), length( modelMatrix[ 1 ].xyz ) );
	#ifndef USE_SIZEATTENUATION
		bool isPerspective = isPerspectiveMatrix( projectionMatrix );
		if ( isPerspective ) scale *= - mvPosition.z;
	#endif
	vec2 alignedPosition = ( position.xy - ( center - vec2( 0.5 ) ) ) * scale;
	vec2 rotatedPosition;
	rotatedPosition.x = cos( rotation ) * alignedPosition.x - sin( rotation ) * alignedPosition.y;
	rotatedPosition.y = sin( rotation ) * alignedPosition.x + cos( rotation ) * alignedPosition.y;
	mvPosition.xy += rotatedPosition;
	gl_Position = projectionMatrix * mvPosition;
	#include <logdepthbuf_vertex>
	#include <clipping_planes_vertex>
	#include <fog_vertex>
}`,Qy=`uniform vec3 diffuse;
uniform float opacity;
#include <common>
#include <uv_pars_fragment>
#include <map_pars_fragment>
#include <alphamap_pars_fragment>
#include <alphatest_pars_fragment>
#include <alphahash_pars_fragment>
#include <fog_pars_fragment>
#include <logdepthbuf_pars_fragment>
#include <clipping_planes_pars_fragment>
void main() {
	vec4 diffuseColor = vec4( diffuse, opacity );
	#include <clipping_planes_fragment>
	vec3 outgoingLight = vec3( 0.0 );
	#include <logdepthbuf_fragment>
	#include <map_fragment>
	#include <alphamap_fragment>
	#include <alphatest_fragment>
	#include <alphahash_fragment>
	outgoingLight = diffuseColor.rgb;
	#include <opaque_fragment>
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
	#include <fog_fragment>
}`,ye={alphahash_fragment:ug,alphahash_pars_fragment:fg,alphamap_fragment:dg,alphamap_pars_fragment:pg,alphatest_fragment:mg,alphatest_pars_fragment:gg,aomap_fragment:yg,aomap_pars_fragment:vg,batching_pars_vertex:_g,batching_vertex:xg,begin_vertex:Mg,beginnormal_vertex:bg,bsdfs:Sg,iridescence_fragment:Eg,bumpmap_pars_fragment:wg,clipping_planes_fragment:Tg,clipping_planes_pars_fragment:Ag,clipping_planes_pars_vertex:Rg,clipping_planes_vertex:Cg,color_fragment:Pg,color_pars_fragment:Ig,color_pars_vertex:Lg,color_vertex:Dg,common:Ng,cube_uv_reflection_fragment:Ug,defaultnormal_vertex:Fg,displacementmap_pars_vertex:Og,displacementmap_vertex:Bg,emissivemap_fragment:kg,emissivemap_pars_fragment:Hg,colorspace_fragment:zg,colorspace_pars_fragment:Vg,envmap_fragment:Qg,envmap_common_pars_fragment:Gg,envmap_pars_fragment:Wg,envmap_pars_vertex:Xg,envmap_physical_pars_fragment:i2,envmap_vertex:qg,fog_vertex:Yg,fog_pars_vertex:Zg,fog_fragment:$g,fog_pars_fragment:Kg,gradientmap_pars_fragment:Jg,lightmap_pars_fragment:jg,lights_lambert_fragment:t2,lights_lambert_pars_fragment:e2,lights_pars_begin:n2,lights_toon_fragment:s2,lights_toon_pars_fragment:r2,lights_phong_fragment:o2,lights_phong_pars_fragment:a2,lights_physical_fragment:l2,lights_physical_pars_fragment:c2,lights_fragment_begin:h2,lights_fragment_maps:u2,lights_fragment_end:f2,logdepthbuf_fragment:d2,logdepthbuf_pars_fragment:p2,logdepthbuf_pars_vertex:m2,logdepthbuf_vertex:g2,map_fragment:y2,map_pars_fragment:v2,map_particle_fragment:_2,map_particle_pars_fragment:x2,metalnessmap_fragment:M2,metalnessmap_pars_fragment:b2,morphinstance_vertex:S2,morphcolor_vertex:E2,morphnormal_vertex:w2,morphtarget_pars_vertex:T2,morphtarget_vertex:A2,normal_fragment_begin:R2,normal_fragment_maps:C2,normal_pars_fragment:P2,normal_pars_vertex:I2,normal_vertex:L2,normalmap_pars_fragment:D2,clearcoat_normal_fragment_begin:N2,clearcoat_normal_fragment_maps:U2,clearcoat_pars_fragment:F2,iridescence_pars_fragment:O2,opaque_fragment:B2,packing:k2,premultiplied_alpha_fragment:H2,project_vertex:z2,dithering_fragment:V2,dithering_pars_fragment:Q2,roughnessmap_fragment:G2,roughnessmap_pars_fragment:W2,shadowmap_pars_fragment:X2,shadowmap_pars_vertex:q2,shadowmap_vertex:Y2,shadowmask_pars_fragment:Z2,skinbase_vertex:$2,skinning_pars_vertex:K2,skinning_vertex:J2,skinnormal_vertex:j2,specularmap_fragment:ty,specularmap_pars_fragment:ey,tonemapping_fragment:ny,tonemapping_pars_fragment:iy,transmission_fragment:sy,transmission_pars_fragment:ry,uv_pars_fragment:oy,uv_pars_vertex:ay,uv_vertex:ly,worldpos_vertex:cy,background_vert:hy,background_frag:uy,backgroundCube_vert:fy,backgroundCube_frag:dy,cube_vert:py,cube_frag:my,depth_vert:gy,depth_frag:yy,distanceRGBA_vert:vy,distanceRGBA_frag:_y,equirect_vert:xy,equirect_frag:My,linedashed_vert:by,linedashed_frag:Sy,meshbasic_vert:Ey,meshbasic_frag:wy,meshlambert_vert:Ty,meshlambert_frag:Ay,meshmatcap_vert:Ry,meshmatcap_frag:Cy,meshnormal_vert:Py,meshnormal_frag:Iy,meshphong_vert:Ly,meshphong_frag:Dy,meshphysical_vert:Ny,meshphysical_frag:Uy,meshtoon_vert:Fy,meshtoon_frag:Oy,points_vert:By,points_frag:ky,shadow_vert:Hy,shadow_frag:zy,sprite_vert:Vy,sprite_frag:Qy},Ht={common:{diffuse:{value:new ce(16777215)},opacity:{value:1},map:{value:null},mapTransform:{value:new ae},alphaMap:{value:null},alphaMapTransform:{value:new ae},alphaTest:{value:0}},specularmap:{specularMap:{value:null},specularMapTransform:{value:new ae}},envmap:{envMap:{value:null},envMapRotation:{value:new ae},flipEnvMap:{value:-1},reflectivity:{value:1},ior:{value:1.5},refractionRatio:{value:.98}},aomap:{aoMap:{value:null},aoMapIntensity:{value:1},aoMapTransform:{value:new ae}},lightmap:{lightMap:{value:null},lightMapIntensity:{value:1},lightMapTransform:{value:new ae}},bumpmap:{bumpMap:{value:null},bumpMapTransform:{value:new ae},bumpScale:{value:1}},normalmap:{normalMap:{value:null},normalMapTransform:{value:new ae},normalScale:{value:new gt(1,1)}},displacementmap:{displacementMap:{value:null},displacementMapTransform:{value:new ae},displacementScale:{value:1},displacementBias:{value:0}},emissivemap:{emissiveMap:{value:null},emissiveMapTransform:{value:new ae}},metalnessmap:{metalnessMap:{value:null},metalnessMapTransform:{value:new ae}},roughnessmap:{roughnessMap:{value:null},roughnessMapTransform:{value:new ae}},gradientmap:{gradientMap:{value:null}},fog:{fogDensity:{value:25e-5},fogNear:{value:1},fogFar:{value:2e3},fogColor:{value:new ce(16777215)}},lights:{ambientLightColor:{value:[]},lightProbe:{value:[]},directionalLights:{value:[],properties:{direction:{},color:{}}},directionalLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{}}},directionalShadowMap:{value:[]},directionalShadowMatrix:{value:[]},spotLights:{value:[],properties:{color:{},position:{},direction:{},distance:{},coneCos:{},penumbraCos:{},decay:{}}},spotLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{}}},spotLightMap:{value:[]},spotShadowMap:{value:[]},spotLightMatrix:{value:[]},pointLights:{value:[],properties:{color:{},position:{},decay:{},distance:{}}},pointLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{},shadowCameraNear:{},shadowCameraFar:{}}},pointShadowMap:{value:[]},pointShadowMatrix:{value:[]},hemisphereLights:{value:[],properties:{direction:{},skyColor:{},groundColor:{}}},rectAreaLights:{value:[],properties:{color:{},position:{},width:{},height:{}}},ltc_1:{value:null},ltc_2:{value:null}},points:{diffuse:{value:new ce(16777215)},opacity:{value:1},size:{value:1},scale:{value:1},map:{value:null},alphaMap:{value:null},alphaMapTransform:{value:new ae},alphaTest:{value:0},uvTransform:{value:new ae}},sprite:{diffuse:{value:new ce(16777215)},opacity:{value:1},center:{value:new gt(.5,.5)},rotation:{value:0},map:{value:null},mapTransform:{value:new ae},alphaMap:{value:null},alphaMapTransform:{value:new ae},alphaTest:{value:0}}},ls={basic:{uniforms:Qn([Ht.common,Ht.specularmap,Ht.envmap,Ht.aomap,Ht.lightmap,Ht.fog]),vertexShader:ye.meshbasic_vert,fragmentShader:ye.meshbasic_frag},lambert:{uniforms:Qn([Ht.common,Ht.specularmap,Ht.envmap,Ht.aomap,Ht.lightmap,Ht.emissivemap,Ht.bumpmap,Ht.normalmap,Ht.displacementmap,Ht.fog,Ht.lights,{emissive:{value:new ce(0)}}]),vertexShader:ye.meshlambert_vert,fragmentShader:ye.meshlambert_frag},phong:{uniforms:Qn([Ht.common,Ht.specularmap,Ht.envmap,Ht.aomap,Ht.lightmap,Ht.emissivemap,Ht.bumpmap,Ht.normalmap,Ht.displacementmap,Ht.fog,Ht.lights,{emissive:{value:new ce(0)},specular:{value:new ce(1118481)},shininess:{value:30}}]),vertexShader:ye.meshphong_vert,fragmentShader:ye.meshphong_frag},standard:{uniforms:Qn([Ht.common,Ht.envmap,Ht.aomap,Ht.lightmap,Ht.emissivemap,Ht.bumpmap,Ht.normalmap,Ht.displacementmap,Ht.roughnessmap,Ht.metalnessmap,Ht.fog,Ht.lights,{emissive:{value:new ce(0)},roughness:{value:1},metalness:{value:0},envMapIntensity:{value:1}}]),vertexShader:ye.meshphysical_vert,fragmentShader:ye.meshphysical_frag},toon:{uniforms:Qn([Ht.common,Ht.aomap,Ht.lightmap,Ht.emissivemap,Ht.bumpmap,Ht.normalmap,Ht.displacementmap,Ht.gradientmap,Ht.fog,Ht.lights,{emissive:{value:new ce(0)}}]),vertexShader:ye.meshtoon_vert,fragmentShader:ye.meshtoon_frag},matcap:{uniforms:Qn([Ht.common,Ht.bumpmap,Ht.normalmap,Ht.displacementmap,Ht.fog,{matcap:{value:null}}]),vertexShader:ye.meshmatcap_vert,fragmentShader:ye.meshmatcap_frag},points:{uniforms:Qn([Ht.points,Ht.fog]),vertexShader:ye.points_vert,fragmentShader:ye.points_frag},dashed:{uniforms:Qn([Ht.common,Ht.fog,{scale:{value:1},dashSize:{value:1},totalSize:{value:2}}]),vertexShader:ye.linedashed_vert,fragmentShader:ye.linedashed_frag},depth:{uniforms:Qn([Ht.common,Ht.displacementmap]),vertexShader:ye.depth_vert,fragmentShader:ye.depth_frag},normal:{uniforms:Qn([Ht.common,Ht.bumpmap,Ht.normalmap,Ht.displacementmap,{opacity:{value:1}}]),vertexShader:ye.meshnormal_vert,fragmentShader:ye.meshnormal_frag},sprite:{uniforms:Qn([Ht.sprite,Ht.fog]),vertexShader:ye.sprite_vert,fragmentShader:ye.sprite_frag},background:{uniforms:{uvTransform:{value:new ae},t2D:{value:null},backgroundIntensity:{value:1}},vertexShader:ye.background_vert,fragmentShader:ye.background_frag},backgroundCube:{uniforms:{envMap:{value:null},flipEnvMap:{value:-1},backgroundBlurriness:{value:0},backgroundIntensity:{value:1},backgroundRotation:{value:new ae}},vertexShader:ye.backgroundCube_vert,fragmentShader:ye.backgroundCube_frag},cube:{uniforms:{tCube:{value:null},tFlip:{value:-1},opacity:{value:1}},vertexShader:ye.cube_vert,fragmentShader:ye.cube_frag},equirect:{uniforms:{tEquirect:{value:null}},vertexShader:ye.equirect_vert,fragmentShader:ye.equirect_frag},distanceRGBA:{uniforms:Qn([Ht.common,Ht.displacementmap,{referencePosition:{value:new Q},nearDistance:{value:1},farDistance:{value:1e3}}]),vertexShader:ye.distanceRGBA_vert,fragmentShader:ye.distanceRGBA_frag},shadow:{uniforms:Qn([Ht.lights,Ht.fog,{color:{value:new ce(0)},opacity:{value:1}}]),vertexShader:ye.shadow_vert,fragmentShader:ye.shadow_frag}};ls.physical={uniforms:Qn([ls.standard.uniforms,{clearcoat:{value:0},clearcoatMap:{value:null},clearcoatMapTransform:{value:new ae},clearcoatNormalMap:{value:null},clearcoatNormalMapTransform:{value:new ae},clearcoatNormalScale:{value:new gt(1,1)},clearcoatRoughness:{value:0},clearcoatRoughnessMap:{value:null},clearcoatRoughnessMapTransform:{value:new ae},dispersion:{value:0},iridescence:{value:0},iridescenceMap:{value:null},iridescenceMapTransform:{value:new ae},iridescenceIOR:{value:1.3},iridescenceThicknessMinimum:{value:100},iridescenceThicknessMaximum:{value:400},iridescenceThicknessMap:{value:null},iridescenceThicknessMapTransform:{value:new ae},sheen:{value:0},sheenColor:{value:new ce(0)},sheenColorMap:{value:null},sheenColorMapTransform:{value:new ae},sheenRoughness:{value:1},sheenRoughnessMap:{value:null},sheenRoughnessMapTransform:{value:new ae},transmission:{value:0},transmissionMap:{value:null},transmissionMapTransform:{value:new ae},transmissionSamplerSize:{value:new gt},transmissionSamplerMap:{value:null},thickness:{value:0},thicknessMap:{value:null},thicknessMapTransform:{value:new ae},attenuationDistance:{value:0},attenuationColor:{value:new ce(0)},specularColor:{value:new ce(1,1,1)},specularColorMap:{value:null},specularColorMapTransform:{value:new ae},specularIntensity:{value:1},specularIntensityMap:{value:null},specularIntensityMapTransform:{value:new ae},anisotropyVector:{value:new gt},anisotropyMap:{value:null},anisotropyMapTransform:{value:new ae}}]),vertexShader:ye.meshphysical_vert,fragmentShader:ye.meshphysical_frag};var T0={r:0,b:0,g:0},Zr=new oi,Gy=new Ge;function Wy(i,t,e,n,s,r,o){let a=new ce(0),l=r===!0?0:1,c,h,u=null,f=0,p=null;function g(_){let M=_.isScene===!0?_.background:null;return M&&M.isTexture&&(M=(_.backgroundBlurriness>0?e:t).get(M)),M}function y(_){let M=!1,C=g(_);C===null?d(a,l):C&&C.isColor&&(d(C,1),M=!0);let A=i.xr.getEnvironmentBlendMode();A==="additive"?n.buffers.color.setClear(0,0,0,1,o):A==="alpha-blend"&&n.buffers.color.setClear(0,0,0,0,o),(i.autoClear||M)&&(n.buffers.depth.setTest(!0),n.buffers.depth.setMask(!0),n.buffers.color.setMask(!0),i.clear(i.autoClearColor,i.autoClearDepth,i.autoClearStencil))}function m(_,M){let C=g(M);C&&(C.isCubeTexture||C.mapping===el)?(h===void 0&&(h=new Yt(new ss(1,1,1),new Rn({name:"BackgroundCubeMaterial",uniforms:Yr(ls.backgroundCube.uniforms),vertexShader:ls.backgroundCube.vertexShader,fragmentShader:ls.backgroundCube.fragmentShader,side:On,depthTest:!1,depthWrite:!1,fog:!1})),h.geometry.deleteAttribute("normal"),h.geometry.deleteAttribute("uv"),h.onBeforeRender=function(A,w,L){this.matrixWorld.copyPosition(L.matrixWorld)},Object.defineProperty(h.material,"envMap",{get:function(){return this.uniforms.envMap.value}}),s.update(h)),Zr.copy(M.backgroundRotation),Zr.x*=-1,Zr.y*=-1,Zr.z*=-1,C.isCubeTexture&&C.isRenderTargetTexture===!1&&(Zr.y*=-1,Zr.z*=-1),h.material.uniforms.envMap.value=C,h.material.uniforms.flipEnvMap.value=C.isCubeTexture&&C.isRenderTargetTexture===!1?-1:1,h.material.uniforms.backgroundBlurriness.value=M.backgroundBlurriness,h.material.uniforms.backgroundIntensity.value=M.backgroundIntensity,h.material.uniforms.backgroundRotation.value.setFromMatrix4(Gy.makeRotationFromEuler(Zr)),h.material.toneMapped=De.getTransfer(C.colorSpace)!==Ve,(u!==C||f!==C.version||p!==i.toneMapping)&&(h.material.needsUpdate=!0,u=C,f=C.version,p=i.toneMapping),h.layers.enableAll(),_.unshift(h,h.geometry,h.material,0,0,null)):C&&C.isTexture&&(c===void 0&&(c=new Yt(new ai(2,2),new Rn({name:"BackgroundMaterial",uniforms:Yr(ls.background.uniforms),vertexShader:ls.background.vertexShader,fragmentShader:ls.background.fragmentShader,side:As,depthTest:!1,depthWrite:!1,fog:!1})),c.geometry.deleteAttribute("normal"),Object.defineProperty(c.material,"map",{get:function(){return this.uniforms.t2D.value}}),s.update(c)),c.material.uniforms.t2D.value=C,c.material.uniforms.backgroundIntensity.value=M.backgroundIntensity,c.material.toneMapped=De.getTransfer(C.colorSpace)!==Ve,C.matrixAutoUpdate===!0&&C.updateMatrix(),c.material.uniforms.uvTransform.value.copy(C.matrix),(u!==C||f!==C.version||p!==i.toneMapping)&&(c.material.needsUpdate=!0,u=C,f=C.version,p=i.toneMapping),c.layers.enableAll(),_.unshift(c,c.geometry,c.material,0,0,null))}function d(_,M){_.getRGB(T0,Tu(i)),n.buffers.color.setClear(T0.r,T0.g,T0.b,M,o)}function R(){h!==void 0&&(h.geometry.dispose(),h.material.dispose(),h=void 0),c!==void 0&&(c.geometry.dispose(),c.material.dispose(),c=void 0)}return{getClearColor:function(){return a},setClearColor:function(_,M=1){a.set(_),l=M,d(a,l)},getClearAlpha:function(){return l},setClearAlpha:function(_){l=_,d(a,l)},render:y,addToRenderList:m,dispose:R}}function Xy(i,t){let e=i.getParameter(i.MAX_VERTEX_ATTRIBS),n={},s=f(null),r=s,o=!1;function a(x,U,z,Z,$){let at=!1,J=u(Z,z,U);r!==J&&(r=J,c(r.object)),at=p(x,Z,z,$),at&&g(x,Z,z,$),$!==null&&t.update($,i.ELEMENT_ARRAY_BUFFER),(at||o)&&(o=!1,M(x,U,z,Z),$!==null&&i.bindBuffer(i.ELEMENT_ARRAY_BUFFER,t.get($).buffer))}function l(){return i.createVertexArray()}function c(x){return i.bindVertexArray(x)}function h(x){return i.deleteVertexArray(x)}function u(x,U,z){let Z=z.wireframe===!0,$=n[x.id];$===void 0&&($={},n[x.id]=$);let at=$[U.id];at===void 0&&(at={},$[U.id]=at);let J=at[Z];return J===void 0&&(J=f(l()),at[Z]=J),J}function f(x){let U=[],z=[],Z=[];for(let $=0;$<e;$++)U[$]=0,z[$]=0,Z[$]=0;return{geometry:null,program:null,wireframe:!1,newAttributes:U,enabledAttributes:z,attributeDivisors:Z,object:x,attributes:{},index:null}}function p(x,U,z,Z){let $=r.attributes,at=U.attributes,J=0,dt=z.getAttributes();for(let G in dt)if(dt[G].location>=0){let Tt=$[G],Rt=at[G];if(Rt===void 0&&(G==="instanceMatrix"&&x.instanceMatrix&&(Rt=x.instanceMatrix),G==="instanceColor"&&x.instanceColor&&(Rt=x.instanceColor)),Tt===void 0||Tt.attribute!==Rt||Rt&&Tt.data!==Rt.data)return!0;J++}return r.attributesNum!==J||r.index!==Z}function g(x,U,z,Z){let $={},at=U.attributes,J=0,dt=z.getAttributes();for(let G in dt)if(dt[G].location>=0){let Tt=at[G];Tt===void 0&&(G==="instanceMatrix"&&x.instanceMatrix&&(Tt=x.instanceMatrix),G==="instanceColor"&&x.instanceColor&&(Tt=x.instanceColor));let Rt={};Rt.attribute=Tt,Tt&&Tt.data&&(Rt.data=Tt.data),$[G]=Rt,J++}r.attributes=$,r.attributesNum=J,r.index=Z}function y(){let x=r.newAttributes;for(let U=0,z=x.length;U<z;U++)x[U]=0}function m(x){d(x,0)}function d(x,U){let z=r.newAttributes,Z=r.enabledAttributes,$=r.attributeDivisors;z[x]=1,Z[x]===0&&(i.enableVertexAttribArray(x),Z[x]=1),$[x]!==U&&(i.vertexAttribDivisor(x,U),$[x]=U)}function R(){let x=r.newAttributes,U=r.enabledAttributes;for(let z=0,Z=U.length;z<Z;z++)U[z]!==x[z]&&(i.disableVertexAttribArray(z),U[z]=0)}function _(x,U,z,Z,$,at,J){J===!0?i.vertexAttribIPointer(x,U,z,$,at):i.vertexAttribPointer(x,U,z,Z,$,at)}function M(x,U,z,Z){y();let $=Z.attributes,at=z.getAttributes(),J=U.defaultAttributeValues;for(let dt in at){let G=at[dt];if(G.location>=0){let _t=$[dt];if(_t===void 0&&(dt==="instanceMatrix"&&x.instanceMatrix&&(_t=x.instanceMatrix),dt==="instanceColor"&&x.instanceColor&&(_t=x.instanceColor)),_t!==void 0){let Tt=_t.normalized,Rt=_t.itemSize,Zt=t.get(_t);if(Zt===void 0)continue;let se=Zt.buffer,k=Zt.type,B=Zt.bytesPerElement,N=k===i.INT||k===i.UNSIGNED_INT||_t.gpuType===Xc;if(_t.isInterleavedBufferAttribute){let T=_t.data,lt=T.stride,tt=_t.offset;if(T.isInstancedInterleavedBuffer){for(let H=0;H<G.locationSize;H++)d(G.location+H,T.meshPerAttribute);x.isInstancedMesh!==!0&&Z._maxInstanceCount===void 0&&(Z._maxInstanceCount=T.meshPerAttribute*T.count)}else for(let H=0;H<G.locationSize;H++)m(G.location+H);i.bindBuffer(i.ARRAY_BUFFER,se);for(let H=0;H<G.locationSize;H++)_(G.location+H,Rt/G.locationSize,k,Tt,lt*B,(tt+Rt/G.locationSize*H)*B,N)}else{if(_t.isInstancedBufferAttribute){for(let T=0;T<G.locationSize;T++)d(G.location+T,_t.meshPerAttribute);x.isInstancedMesh!==!0&&Z._maxInstanceCount===void 0&&(Z._maxInstanceCount=_t.meshPerAttribute*_t.count)}else for(let T=0;T<G.locationSize;T++)m(G.location+T);i.bindBuffer(i.ARRAY_BUFFER,se);for(let T=0;T<G.locationSize;T++)_(G.location+T,Rt/G.locationSize,k,Tt,Rt*B,Rt/G.locationSize*T*B,N)}}else if(J!==void 0){let Tt=J[dt];if(Tt!==void 0)switch(Tt.length){case 2:i.vertexAttrib2fv(G.location,Tt);break;case 3:i.vertexAttrib3fv(G.location,Tt);break;case 4:i.vertexAttrib4fv(G.location,Tt);break;default:i.vertexAttrib1fv(G.location,Tt)}}}}R()}function C(){L();for(let x in n){let U=n[x];for(let z in U){let Z=U[z];for(let $ in Z)h(Z[$].object),delete Z[$];delete U[z]}delete n[x]}}function A(x){if(n[x.id]===void 0)return;let U=n[x.id];for(let z in U){let Z=U[z];for(let $ in Z)h(Z[$].object),delete Z[$];delete U[z]}delete n[x.id]}function w(x){for(let U in n){let z=n[U];if(z[x.id]===void 0)continue;let Z=z[x.id];for(let $ in Z)h(Z[$].object),delete Z[$];delete z[x.id]}}function L(){v(),o=!0,r!==s&&(r=s,c(r.object))}function v(){s.geometry=null,s.program=null,s.wireframe=!1}return{setup:a,reset:L,resetDefaultState:v,dispose:C,releaseStatesOfGeometry:A,releaseStatesOfProgram:w,initAttributes:y,enableAttribute:m,disableUnusedAttributes:R}}function qy(i,t,e){let n;function s(c){n=c}function r(c,h){i.drawArrays(n,c,h),e.update(h,n,1)}function o(c,h,u){u!==0&&(i.drawArraysInstanced(n,c,h,u),e.update(h,n,u))}function a(c,h,u){if(u===0)return;t.get("WEBGL_multi_draw").multiDrawArraysWEBGL(n,c,0,h,0,u);let p=0;for(let g=0;g<u;g++)p+=h[g];e.update(p,n,1)}function l(c,h,u,f){if(u===0)return;let p=t.get("WEBGL_multi_draw");if(p===null)for(let g=0;g<c.length;g++)o(c[g],h[g],f[g]);else{p.multiDrawArraysInstancedWEBGL(n,c,0,h,0,f,0,u);let g=0;for(let y=0;y<u;y++)g+=h[y]*f[y];e.update(g,n,1)}}this.setMode=s,this.render=r,this.renderInstances=o,this.renderMultiDraw=a,this.renderMultiDrawInstances=l}function Yy(i,t,e,n){let s;function r(){if(s!==void 0)return s;if(t.has("EXT_texture_filter_anisotropic")===!0){let w=t.get("EXT_texture_filter_anisotropic");s=i.getParameter(w.MAX_TEXTURE_MAX_ANISOTROPY_EXT)}else s=0;return s}function o(w){return!(w!==Ai&&n.convert(w)!==i.getParameter(i.IMPLEMENTATION_COLOR_READ_FORMAT))}function a(w){let L=w===lr&&(t.has("EXT_color_buffer_half_float")||t.has("EXT_color_buffer_float"));return!(w!==as&&n.convert(w)!==i.getParameter(i.IMPLEMENTATION_COLOR_READ_TYPE)&&w!==Gi&&!L)}function l(w){if(w==="highp"){if(i.getShaderPrecisionFormat(i.VERTEX_SHADER,i.HIGH_FLOAT).precision>0&&i.getShaderPrecisionFormat(i.FRAGMENT_SHADER,i.HIGH_FLOAT).precision>0)return"highp";w="mediump"}return w==="mediump"&&i.getShaderPrecisionFormat(i.VERTEX_SHADER,i.MEDIUM_FLOAT).precision>0&&i.getShaderPrecisionFormat(i.FRAGMENT_SHADER,i.MEDIUM_FLOAT).precision>0?"mediump":"lowp"}let c=e.precision!==void 0?e.precision:"highp",h=l(c);h!==c&&(console.warn("THREE.WebGLRenderer:",c,"not supported, using",h,"instead."),c=h);let u=e.logarithmicDepthBuffer===!0,f=e.reverseDepthBuffer===!0&&t.has("EXT_clip_control"),p=i.getParameter(i.MAX_TEXTURE_IMAGE_UNITS),g=i.getParameter(i.MAX_VERTEX_TEXTURE_IMAGE_UNITS),y=i.getParameter(i.MAX_TEXTURE_SIZE),m=i.getParameter(i.MAX_CUBE_MAP_TEXTURE_SIZE),d=i.getParameter(i.MAX_VERTEX_ATTRIBS),R=i.getParameter(i.MAX_VERTEX_UNIFORM_VECTORS),_=i.getParameter(i.MAX_VARYING_VECTORS),M=i.getParameter(i.MAX_FRAGMENT_UNIFORM_VECTORS),C=g>0,A=i.getParameter(i.MAX_SAMPLES);return{isWebGL2:!0,getMaxAnisotropy:r,getMaxPrecision:l,textureFormatReadable:o,textureTypeReadable:a,precision:c,logarithmicDepthBuffer:u,reverseDepthBuffer:f,maxTextures:p,maxVertexTextures:g,maxTextureSize:y,maxCubemapSize:m,maxAttributes:d,maxVertexUniforms:R,maxVaryings:_,maxFragmentUniforms:M,vertexTextures:C,maxSamples:A}}function Zy(i){let t=this,e=null,n=0,s=!1,r=!1,o=new es,a=new ae,l={value:null,needsUpdate:!1};this.uniform=l,this.numPlanes=0,this.numIntersection=0,this.init=function(u,f){let p=u.length!==0||f||n!==0||s;return s=f,n=u.length,p},this.beginShadows=function(){r=!0,h(null)},this.endShadows=function(){r=!1},this.setGlobalState=function(u,f){e=h(u,f,0)},this.setState=function(u,f,p){let g=u.clippingPlanes,y=u.clipIntersection,m=u.clipShadows,d=i.get(u);if(!s||g===null||g.length===0||r&&!m)r?h(null):c();else{let R=r?0:n,_=R*4,M=d.clippingState||null;l.value=M,M=h(g,f,_,p);for(let C=0;C!==_;++C)M[C]=e[C];d.clippingState=M,this.numIntersection=y?this.numPlanes:0,this.numPlanes+=R}};function c(){l.value!==e&&(l.value=e,l.needsUpdate=n>0),t.numPlanes=n,t.numIntersection=0}function h(u,f,p,g){let y=u!==null?u.length:0,m=null;if(y!==0){if(m=l.value,g!==!0||m===null){let d=p+y*4,R=f.matrixWorldInverse;a.getNormalMatrix(R),(m===null||m.length<d)&&(m=new Float32Array(d));for(let _=0,M=p;_!==y;++_,M+=4)o.copy(u[_]).applyMatrix4(R,a),o.normal.toArray(m,M),m[M+3]=o.constant}l.value=m,l.needsUpdate=!0}return t.numPlanes=y,t.numIntersection=0,m}}function $y(i){let t=new WeakMap;function e(o,a){return a===Qc?o.mapping=Gr:a===Gc&&(o.mapping=Wr),o}function n(o){if(o&&o.isTexture){let a=o.mapping;if(a===Qc||a===Gc)if(t.has(o)){let l=t.get(o).texture;return e(l,o.mapping)}else{let l=o.image;if(l&&l.height>0){let c=new yc(l.height);return c.fromEquirectangularTexture(i,o),t.set(o,c),o.addEventListener("dispose",s),e(c.texture,o.mapping)}else return null}}return o}function s(o){let a=o.target;a.removeEventListener("dispose",s);let l=t.get(a);l!==void 0&&(t.delete(a),l.dispose())}function r(){t=new WeakMap}return{get:n,dispose:r}}var Xo=4,ap=[.125,.215,.35,.446,.526,.582],Jr=20,Iu=new Ja,lp=new ce,Lu=null,Du=0,Nu=0,Uu=!1,Kr=(1+Math.sqrt(5))/2,Wo=1/Kr,cp=[new Q(-Kr,Wo,0),new Q(Kr,Wo,0),new Q(-Wo,0,Kr),new Q(Wo,0,Kr),new Q(0,Kr,-Wo),new Q(0,Kr,Wo),new Q(-1,1,-1),new Q(1,1,-1),new Q(-1,1,1),new Q(1,1,1)],Ky=new Q,Yo=class{constructor(t){this._renderer=t,this._pingPongRenderTarget=null,this._lodMax=0,this._cubeSize=0,this._lodPlanes=[],this._sizeLods=[],this._sigmas=[],this._blurMaterial=null,this._cubemapMaterial=null,this._equirectMaterial=null,this._compileMaterial(this._blurMaterial)}fromScene(t,e=0,n=.1,s=100,r={}){let{size:o=256,position:a=Ky}=r;Lu=this._renderer.getRenderTarget(),Du=this._renderer.getActiveCubeFace(),Nu=this._renderer.getActiveMipmapLevel(),Uu=this._renderer.xr.enabled,this._renderer.xr.enabled=!1,this._setSize(o);let l=this._allocateTargets();return l.depthBuffer=!0,this._sceneToCubeUV(t,n,s,l,a),e>0&&this._blur(l,0,0,e),this._applyPMREM(l),this._cleanup(l),l}fromEquirectangular(t,e=null){return this._fromTexture(t,e)}fromCubemap(t,e=null){return this._fromTexture(t,e)}compileCubemapShader(){this._cubemapMaterial===null&&(this._cubemapMaterial=fp(),this._compileMaterial(this._cubemapMaterial))}compileEquirectangularShader(){this._equirectMaterial===null&&(this._equirectMaterial=up(),this._compileMaterial(this._equirectMaterial))}dispose(){this._dispose(),this._cubemapMaterial!==null&&this._cubemapMaterial.dispose(),this._equirectMaterial!==null&&this._equirectMaterial.dispose()}_setSize(t){this._lodMax=Math.floor(Math.log2(t)),this._cubeSize=Math.pow(2,this._lodMax)}_dispose(){this._blurMaterial!==null&&this._blurMaterial.dispose(),this._pingPongRenderTarget!==null&&this._pingPongRenderTarget.dispose();for(let t=0;t<this._lodPlanes.length;t++)this._lodPlanes[t].dispose()}_cleanup(t){this._renderer.setRenderTarget(Lu,Du,Nu),this._renderer.xr.enabled=Uu,t.scissorTest=!1,A0(t,0,0,t.width,t.height)}_fromTexture(t,e){t.mapping===Gr||t.mapping===Wr?this._setSize(t.image.length===0?16:t.image[0].width||t.image[0].image.width):this._setSize(t.image.width/4),Lu=this._renderer.getRenderTarget(),Du=this._renderer.getActiveCubeFace(),Nu=this._renderer.getActiveMipmapLevel(),Uu=this._renderer.xr.enabled,this._renderer.xr.enabled=!1;let n=e||this._allocateTargets();return this._textureToCubeUV(t,n),this._applyPMREM(n),this._cleanup(n),n}_allocateTargets(){let t=3*Math.max(this._cubeSize,112),e=4*this._cubeSize,n={magFilter:zi,minFilter:zi,generateMipmaps:!1,type:lr,format:Ai,colorSpace:Fr,depthBuffer:!1},s=hp(t,e,n);if(this._pingPongRenderTarget===null||this._pingPongRenderTarget.width!==t||this._pingPongRenderTarget.height!==e){this._pingPongRenderTarget!==null&&this._dispose(),this._pingPongRenderTarget=hp(t,e,n);let{_lodMax:r}=this;({sizeLods:this._sizeLods,lodPlanes:this._lodPlanes,sigmas:this._sigmas}=Jy(r)),this._blurMaterial=jy(r,t,e)}return s}_compileMaterial(t){let e=new Yt(this._lodPlanes[0],t);this._renderer.compile(e,Iu)}_sceneToCubeUV(t,e,n,s,r){let l=new Fn(90,1,e,n),c=[1,-1,1,1,1,1],h=[1,1,1,-1,-1,-1],u=this._renderer,f=u.autoClear,p=u.toneMapping;u.getClearColor(lp),u.toneMapping=Qi,u.autoClear=!1;let g=new ln({name:"PMREM.Background",side:On,depthWrite:!1,depthTest:!1}),y=new Yt(new ss,g),m=!1,d=t.background;d?d.isColor&&(g.color.copy(d),t.background=null,m=!0):(g.color.copy(lp),m=!0);for(let R=0;R<6;R++){let _=R%3;_===0?(l.up.set(0,c[R],0),l.position.set(r.x,r.y,r.z),l.lookAt(r.x+h[R],r.y,r.z)):_===1?(l.up.set(0,0,c[R]),l.position.set(r.x,r.y,r.z),l.lookAt(r.x,r.y+h[R],r.z)):(l.up.set(0,c[R],0),l.position.set(r.x,r.y,r.z),l.lookAt(r.x,r.y,r.z+h[R]));let M=this._cubeSize;A0(s,_*M,R>2?M:0,M,M),u.setRenderTarget(s),m&&u.render(y,l),u.render(t,l)}y.geometry.dispose(),y.material.dispose(),u.toneMapping=p,u.autoClear=f,t.background=d}_textureToCubeUV(t,e){let n=this._renderer,s=t.mapping===Gr||t.mapping===Wr;s?(this._cubemapMaterial===null&&(this._cubemapMaterial=fp()),this._cubemapMaterial.uniforms.flipEnvMap.value=t.isRenderTargetTexture===!1?-1:1):this._equirectMaterial===null&&(this._equirectMaterial=up());let r=s?this._cubemapMaterial:this._equirectMaterial,o=new Yt(this._lodPlanes[0],r),a=r.uniforms;a.envMap.value=t;let l=this._cubeSize;A0(e,0,0,3*l,2*l),n.setRenderTarget(e),n.render(o,Iu)}_applyPMREM(t){let e=this._renderer,n=e.autoClear;e.autoClear=!1;let s=this._lodPlanes.length;for(let r=1;r<s;r++){let o=Math.sqrt(this._sigmas[r]*this._sigmas[r]-this._sigmas[r-1]*this._sigmas[r-1]),a=cp[(s-r-1)%cp.length];this._blur(t,r-1,r,o,a)}e.autoClear=n}_blur(t,e,n,s,r){let o=this._pingPongRenderTarget;this._halfBlur(t,o,e,n,s,"latitudinal",r),this._halfBlur(o,t,n,n,s,"longitudinal",r)}_halfBlur(t,e,n,s,r,o,a){let l=this._renderer,c=this._blurMaterial;o!=="latitudinal"&&o!=="longitudinal"&&console.error("blur direction must be either latitudinal or longitudinal!");let h=3,u=new Yt(this._lodPlanes[s],c),f=c.uniforms,p=this._sizeLods[n]-1,g=isFinite(r)?Math.PI/(2*p):2*Math.PI/(2*Jr-1),y=r/g,m=isFinite(r)?1+Math.floor(h*y):Jr;m>Jr&&console.warn(`sigmaRadians, ${r}, is too large and will clip, as it requested ${m} samples when the maximum is set to ${Jr}`);let d=[],R=0;for(let w=0;w<Jr;++w){let L=w/y,v=Math.exp(-L*L/2);d.push(v),w===0?R+=v:w<m&&(R+=2*v)}for(let w=0;w<d.length;w++)d[w]=d[w]/R;f.envMap.value=t.texture,f.samples.value=m,f.weights.value=d,f.latitudinal.value=o==="latitudinal",a&&(f.poleAxis.value=a);let{_lodMax:_}=this;f.dTheta.value=g,f.mipInt.value=_-n;let M=this._sizeLods[s],C=3*M*(s>_-Xo?s-_+Xo:0),A=4*(this._cubeSize-M);A0(e,C,A,3*M,2*M),l.setRenderTarget(e),l.render(u,Iu)}};function Jy(i){let t=[],e=[],n=[],s=i,r=i-Xo+1+ap.length;for(let o=0;o<r;o++){let a=Math.pow(2,s);e.push(a);let l=1/a;o>i-Xo?l=ap[o-i+Xo-1]:o===0&&(l=0),n.push(l);let c=1/(a-2),h=-c,u=1+c,f=[h,h,u,h,u,u,h,h,u,u,h,u],p=6,g=6,y=3,m=2,d=1,R=new Float32Array(y*g*p),_=new Float32Array(m*g*p),M=new Float32Array(d*g*p);for(let A=0;A<p;A++){let w=A%3*2/3-1,L=A>2?0:-1,v=[w,L,0,w+2/3,L,0,w+2/3,L+1,0,w,L,0,w+2/3,L+1,0,w,L+1,0];R.set(v,y*g*A),_.set(f,m*g*A);let x=[A,A,A,A,A,A];M.set(x,d*g*A)}let C=new nn;C.setAttribute("position",new an(R,y)),C.setAttribute("uv",new an(_,m)),C.setAttribute("faceIndex",new an(M,d)),t.push(C),s>Xo&&s--}return{lodPlanes:t,sizeLods:e,sigmas:n}}function hp(i,t,e){let n=new wi(i,t,e);return n.texture.mapping=el,n.texture.name="PMREM.cubeUv",n.scissorTest=!0,n}function A0(i,t,e,n,s){i.viewport.set(t,e,n,s),i.scissor.set(t,e,n,s)}function jy(i,t,e){let n=new Float32Array(Jr),s=new Q(0,1,0);return new Rn({name:"SphericalGaussianBlur",defines:{n:Jr,CUBEUV_TEXEL_WIDTH:1/t,CUBEUV_TEXEL_HEIGHT:1/e,CUBEUV_MAX_MIP:`${i}.0`},uniforms:{envMap:{value:null},samples:{value:1},weights:{value:n},latitudinal:{value:!1},dTheta:{value:0},mipInt:{value:0},poleAxis:{value:s}},vertexShader:Wu(),fragmentShader:`

			precision mediump float;
			precision mediump int;

			varying vec3 vOutputDirection;

			uniform sampler2D envMap;
			uniform int samples;
			uniform float weights[ n ];
			uniform bool latitudinal;
			uniform float dTheta;
			uniform float mipInt;
			uniform vec3 poleAxis;

			#define ENVMAP_TYPE_CUBE_UV
			#include <cube_uv_reflection_fragment>

			vec3 getSample( float theta, vec3 axis ) {

				float cosTheta = cos( theta );
				// Rodrigues' axis-angle rotation
				vec3 sampleDirection = vOutputDirection * cosTheta
					+ cross( axis, vOutputDirection ) * sin( theta )
					+ axis * dot( axis, vOutputDirection ) * ( 1.0 - cosTheta );

				return bilinearCubeUV( envMap, sampleDirection, mipInt );

			}

			void main() {

				vec3 axis = latitudinal ? poleAxis : cross( poleAxis, vOutputDirection );

				if ( all( equal( axis, vec3( 0.0 ) ) ) ) {

					axis = vec3( vOutputDirection.z, 0.0, - vOutputDirection.x );

				}

				axis = normalize( axis );

				gl_FragColor = vec4( 0.0, 0.0, 0.0, 1.0 );
				gl_FragColor.rgb += weights[ 0 ] * getSample( 0.0, axis );

				for ( int i = 1; i < n; i++ ) {

					if ( i >= samples ) {

						break;

					}

					float theta = dTheta * float( i );
					gl_FragColor.rgb += weights[ i ] * getSample( -1.0 * theta, axis );
					gl_FragColor.rgb += weights[ i ] * getSample( theta, axis );

				}

			}
		`,blending:Is,depthTest:!1,depthWrite:!1})}function up(){return new Rn({name:"EquirectangularToCubeUV",uniforms:{envMap:{value:null}},vertexShader:Wu(),fragmentShader:`

			precision mediump float;
			precision mediump int;

			varying vec3 vOutputDirection;

			uniform sampler2D envMap;

			#include <common>

			void main() {

				vec3 outputDirection = normalize( vOutputDirection );
				vec2 uv = equirectUv( outputDirection );

				gl_FragColor = vec4( texture2D ( envMap, uv ).rgb, 1.0 );

			}
		`,blending:Is,depthTest:!1,depthWrite:!1})}function fp(){return new Rn({name:"CubemapToCubeUV",uniforms:{envMap:{value:null},flipEnvMap:{value:-1}},vertexShader:Wu(),fragmentShader:`

			precision mediump float;
			precision mediump int;

			uniform float flipEnvMap;

			varying vec3 vOutputDirection;

			uniform samplerCube envMap;

			void main() {

				gl_FragColor = textureCube( envMap, vec3( flipEnvMap * vOutputDirection.x, vOutputDirection.yz ) );

			}
		`,blending:Is,depthTest:!1,depthWrite:!1})}function Wu(){return`

		precision mediump float;
		precision mediump int;

		attribute float faceIndex;

		varying vec3 vOutputDirection;

		// RH coordinate system; PMREM face-indexing convention
		vec3 getDirection( vec2 uv, float face ) {

			uv = 2.0 * uv - 1.0;

			vec3 direction = vec3( uv, 1.0 );

			if ( face == 0.0 ) {

				direction = direction.zyx; // ( 1, v, u ) pos x

			} else if ( face == 1.0 ) {

				direction = direction.xzy;
				direction.xz *= -1.0; // ( -u, 1, -v ) pos y

			} else if ( face == 2.0 ) {

				direction.x *= -1.0; // ( -u, v, 1 ) pos z

			} else if ( face == 3.0 ) {

				direction = direction.zyx;
				direction.xz *= -1.0; // ( -1, v, -u ) neg x

			} else if ( face == 4.0 ) {

				direction = direction.xzy;
				direction.xy *= -1.0; // ( -u, -1, v ) neg y

			} else if ( face == 5.0 ) {

				direction.z *= -1.0; // ( u, v, -1 ) neg z

			}

			return direction;

		}

		void main() {

			vOutputDirection = getDirection( uv, faceIndex );
			gl_Position = vec4( position, 1.0 );

		}
	`}function tv(i){let t=new WeakMap,e=null;function n(a){if(a&&a.isTexture){let l=a.mapping,c=l===Qc||l===Gc,h=l===Gr||l===Wr;if(c||h){let u=t.get(a),f=u!==void 0?u.texture.pmremVersion:0;if(a.isRenderTargetTexture&&a.pmremVersion!==f)return e===null&&(e=new Yo(i)),u=c?e.fromEquirectangular(a,u):e.fromCubemap(a,u),u.texture.pmremVersion=a.pmremVersion,t.set(a,u),u.texture;if(u!==void 0)return u.texture;{let p=a.image;return c&&p&&p.height>0||h&&p&&s(p)?(e===null&&(e=new Yo(i)),u=c?e.fromEquirectangular(a):e.fromCubemap(a),u.texture.pmremVersion=a.pmremVersion,t.set(a,u),a.addEventListener("dispose",r),u.texture):null}}}return a}function s(a){let l=0,c=6;for(let h=0;h<c;h++)a[h]!==void 0&&l++;return l===c}function r(a){let l=a.target;l.removeEventListener("dispose",r);let c=t.get(l);c!==void 0&&(t.delete(l),c.dispose())}function o(){t=new WeakMap,e!==null&&(e.dispose(),e=null)}return{get:n,dispose:o}}function ev(i){let t={};function e(n){if(t[n]!==void 0)return t[n];let s;switch(n){case"WEBGL_depth_texture":s=i.getExtension("WEBGL_depth_texture")||i.getExtension("MOZ_WEBGL_depth_texture")||i.getExtension("WEBKIT_WEBGL_depth_texture");break;case"EXT_texture_filter_anisotropic":s=i.getExtension("EXT_texture_filter_anisotropic")||i.getExtension("MOZ_EXT_texture_filter_anisotropic")||i.getExtension("WEBKIT_EXT_texture_filter_anisotropic");break;case"WEBGL_compressed_texture_s3tc":s=i.getExtension("WEBGL_compressed_texture_s3tc")||i.getExtension("MOZ_WEBGL_compressed_texture_s3tc")||i.getExtension("WEBKIT_WEBGL_compressed_texture_s3tc");break;case"WEBGL_compressed_texture_pvrtc":s=i.getExtension("WEBGL_compressed_texture_pvrtc")||i.getExtension("WEBKIT_WEBGL_compressed_texture_pvrtc");break;default:s=i.getExtension(n)}return t[n]=s,s}return{has:function(n){return e(n)!==null},init:function(){e("EXT_color_buffer_float"),e("WEBGL_clip_cull_distance"),e("OES_texture_float_linear"),e("EXT_color_buffer_half_float"),e("WEBGL_multisampled_render_to_texture"),e("WEBGL_render_shared_exponent")},get:function(n){let s=e(n);return s===null&&cr("THREE.WebGLRenderer: "+n+" extension not supported."),s}}}function nv(i,t,e,n){let s={},r=new WeakMap;function o(u){let f=u.target;f.index!==null&&t.remove(f.index);for(let g in f.attributes)t.remove(f.attributes[g]);f.removeEventListener("dispose",o),delete s[f.id];let p=r.get(f);p&&(t.remove(p),r.delete(f)),n.releaseStatesOfGeometry(f),f.isInstancedBufferGeometry===!0&&delete f._maxInstanceCount,e.memory.geometries--}function a(u,f){return s[f.id]===!0||(f.addEventListener("dispose",o),s[f.id]=!0,e.memory.geometries++),f}function l(u){let f=u.attributes;for(let p in f)t.update(f[p],i.ARRAY_BUFFER)}function c(u){let f=[],p=u.index,g=u.attributes.position,y=0;if(p!==null){let R=p.array;y=p.version;for(let _=0,M=R.length;_<M;_+=3){let C=R[_+0],A=R[_+1],w=R[_+2];f.push(C,A,A,w,w,C)}}else if(g!==void 0){let R=g.array;y=g.version;for(let _=0,M=R.length/3-1;_<M;_+=3){let C=_+0,A=_+1,w=_+2;f.push(C,A,A,w,w,C)}}else return;let m=new(wu(f)?Ua:Na)(f,1);m.version=y;let d=r.get(u);d&&t.remove(d),r.set(u,m)}function h(u){let f=r.get(u);if(f){let p=u.index;p!==null&&f.version<p.version&&c(u)}else c(u);return r.get(u)}return{get:a,update:l,getWireframeAttribute:h}}function iv(i,t,e){let n;function s(f){n=f}let r,o;function a(f){r=f.type,o=f.bytesPerElement}function l(f,p){i.drawElements(n,p,r,f*o),e.update(p,n,1)}function c(f,p,g){g!==0&&(i.drawElementsInstanced(n,p,r,f*o,g),e.update(p,n,g))}function h(f,p,g){if(g===0)return;t.get("WEBGL_multi_draw").multiDrawElementsWEBGL(n,p,0,r,f,0,g);let m=0;for(let d=0;d<g;d++)m+=p[d];e.update(m,n,1)}function u(f,p,g,y){if(g===0)return;let m=t.get("WEBGL_multi_draw");if(m===null)for(let d=0;d<f.length;d++)c(f[d]/o,p[d],y[d]);else{m.multiDrawElementsInstancedWEBGL(n,p,0,r,f,0,y,0,g);let d=0;for(let R=0;R<g;R++)d+=p[R]*y[R];e.update(d,n,1)}}this.setMode=s,this.setIndex=a,this.render=l,this.renderInstances=c,this.renderMultiDraw=h,this.renderMultiDrawInstances=u}function sv(i){let t={geometries:0,textures:0},e={frame:0,calls:0,triangles:0,points:0,lines:0};function n(r,o,a){switch(e.calls++,o){case i.TRIANGLES:e.triangles+=a*(r/3);break;case i.LINES:e.lines+=a*(r/2);break;case i.LINE_STRIP:e.lines+=a*(r-1);break;case i.LINE_LOOP:e.lines+=a*r;break;case i.POINTS:e.points+=a*r;break;default:console.error("THREE.WebGLInfo: Unknown draw mode:",o);break}}function s(){e.calls=0,e.triangles=0,e.points=0,e.lines=0}return{memory:t,render:e,programs:null,autoReset:!0,reset:s,update:n}}function rv(i,t,e){let n=new WeakMap,s=new Ne;function r(o,a,l){let c=o.morphTargetInfluences,h=a.morphAttributes.position||a.morphAttributes.normal||a.morphAttributes.color,u=h!==void 0?h.length:0,f=n.get(a);if(f===void 0||f.count!==u){let v=function(){w.dispose(),n.delete(a),a.removeEventListener("dispose",v)};f!==void 0&&f.texture.dispose();let p=a.morphAttributes.position!==void 0,g=a.morphAttributes.normal!==void 0,y=a.morphAttributes.color!==void 0,m=a.morphAttributes.position||[],d=a.morphAttributes.normal||[],R=a.morphAttributes.color||[],_=0;p===!0&&(_=1),g===!0&&(_=2),y===!0&&(_=3);let M=a.attributes.position.count*_,C=1;M>t.maxTextureSize&&(C=Math.ceil(M/t.maxTextureSize),M=t.maxTextureSize);let A=new Float32Array(M*C*4*u),w=new La(A,M,C,u);w.type=Gi,w.needsUpdate=!0;let L=_*4;for(let x=0;x<u;x++){let U=m[x],z=d[x],Z=R[x],$=M*C*4*x;for(let at=0;at<U.count;at++){let J=at*L;p===!0&&(s.fromBufferAttribute(U,at),A[$+J+0]=s.x,A[$+J+1]=s.y,A[$+J+2]=s.z,A[$+J+3]=0),g===!0&&(s.fromBufferAttribute(z,at),A[$+J+4]=s.x,A[$+J+5]=s.y,A[$+J+6]=s.z,A[$+J+7]=0),y===!0&&(s.fromBufferAttribute(Z,at),A[$+J+8]=s.x,A[$+J+9]=s.y,A[$+J+10]=s.z,A[$+J+11]=Z.itemSize===4?s.w:1)}}f={count:u,texture:w,size:new gt(M,C)},n.set(a,f),a.addEventListener("dispose",v)}if(o.isInstancedMesh===!0&&o.morphTexture!==null)l.getUniforms().setValue(i,"morphTexture",o.morphTexture,e);else{let p=0;for(let y=0;y<c.length;y++)p+=c[y];let g=a.morphTargetsRelative?1:1-p;l.getUniforms().setValue(i,"morphTargetBaseInfluence",g),l.getUniforms().setValue(i,"morphTargetInfluences",c)}l.getUniforms().setValue(i,"morphTargetsTexture",f.texture,e),l.getUniforms().setValue(i,"morphTargetsTextureSize",f.size)}return{update:r}}function ov(i,t,e,n){let s=new WeakMap;function r(l){let c=n.render.frame,h=l.geometry,u=t.get(l,h);if(s.get(u)!==c&&(t.update(u),s.set(u,c)),l.isInstancedMesh&&(l.hasEventListener("dispose",a)===!1&&l.addEventListener("dispose",a),s.get(l)!==c&&(e.update(l.instanceMatrix,i.ARRAY_BUFFER),l.instanceColor!==null&&e.update(l.instanceColor,i.ARRAY_BUFFER),s.set(l,c))),l.isSkinnedMesh){let f=l.skeleton;s.get(f)!==c&&(f.update(),s.set(f,c))}return u}function o(){s=new WeakMap}function a(l){let c=l.target;c.removeEventListener("dispose",a),e.remove(c.instanceMatrix),c.instanceColor!==null&&e.remove(c.instanceColor)}return{update:r,dispose:o}}var Ip=new $n,dp=new Ba(1,1),Lp=new La,Dp=new mc,Np=new Fa,pp=[],mp=[],gp=new Float32Array(16),yp=new Float32Array(9),vp=new Float32Array(4);function Zo(i,t,e){let n=i[0];if(n<=0||n>0)return i;let s=t*e,r=pp[s];if(r===void 0&&(r=new Float32Array(s),pp[s]=r),t!==0){n.toArray(r,0);for(let o=1,a=0;o!==t;++o)a+=e,i[o].toArray(r,a)}return r}function xn(i,t){if(i.length!==t.length)return!1;for(let e=0,n=i.length;e<n;e++)if(i[e]!==t[e])return!1;return!0}function Mn(i,t){for(let e=0,n=t.length;e<n;e++)i[e]=t[e]}function P0(i,t){let e=mp[t];e===void 0&&(e=new Int32Array(t),mp[t]=e);for(let n=0;n!==t;++n)e[n]=i.allocateTextureUnit();return e}function av(i,t){let e=this.cache;e[0]!==t&&(i.uniform1f(this.addr,t),e[0]=t)}function lv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2f(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(xn(e,t))return;i.uniform2fv(this.addr,t),Mn(e,t)}}function cv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3f(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else if(t.r!==void 0)(e[0]!==t.r||e[1]!==t.g||e[2]!==t.b)&&(i.uniform3f(this.addr,t.r,t.g,t.b),e[0]=t.r,e[1]=t.g,e[2]=t.b);else{if(xn(e,t))return;i.uniform3fv(this.addr,t),Mn(e,t)}}function hv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4f(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(xn(e,t))return;i.uniform4fv(this.addr,t),Mn(e,t)}}function uv(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(xn(e,t))return;i.uniformMatrix2fv(this.addr,!1,t),Mn(e,t)}else{if(xn(e,n))return;vp.set(n),i.uniformMatrix2fv(this.addr,!1,vp),Mn(e,n)}}function fv(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(xn(e,t))return;i.uniformMatrix3fv(this.addr,!1,t),Mn(e,t)}else{if(xn(e,n))return;yp.set(n),i.uniformMatrix3fv(this.addr,!1,yp),Mn(e,n)}}function dv(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(xn(e,t))return;i.uniformMatrix4fv(this.addr,!1,t),Mn(e,t)}else{if(xn(e,n))return;gp.set(n),i.uniformMatrix4fv(this.addr,!1,gp),Mn(e,n)}}function pv(i,t){let e=this.cache;e[0]!==t&&(i.uniform1i(this.addr,t),e[0]=t)}function mv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2i(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(xn(e,t))return;i.uniform2iv(this.addr,t),Mn(e,t)}}function gv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3i(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else{if(xn(e,t))return;i.uniform3iv(this.addr,t),Mn(e,t)}}function yv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4i(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(xn(e,t))return;i.uniform4iv(this.addr,t),Mn(e,t)}}function vv(i,t){let e=this.cache;e[0]!==t&&(i.uniform1ui(this.addr,t),e[0]=t)}function _v(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2ui(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(xn(e,t))return;i.uniform2uiv(this.addr,t),Mn(e,t)}}function xv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3ui(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else{if(xn(e,t))return;i.uniform3uiv(this.addr,t),Mn(e,t)}}function Mv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4ui(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(xn(e,t))return;i.uniform4uiv(this.addr,t),Mn(e,t)}}function bv(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s);let r;this.type===i.SAMPLER_2D_SHADOW?(dp.compareFunction=Mu,r=dp):r=Ip,e.setTexture2D(t||r,s)}function Sv(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTexture3D(t||Dp,s)}function Ev(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTextureCube(t||Np,s)}function wv(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTexture2DArray(t||Lp,s)}function Tv(i){switch(i){case 5126:return av;case 35664:return lv;case 35665:return cv;case 35666:return hv;case 35674:return uv;case 35675:return fv;case 35676:return dv;case 5124:case 35670:return pv;case 35667:case 35671:return mv;case 35668:case 35672:return gv;case 35669:case 35673:return yv;case 5125:return vv;case 36294:return _v;case 36295:return xv;case 36296:return Mv;case 35678:case 36198:case 36298:case 36306:case 35682:return bv;case 35679:case 36299:case 36307:return Sv;case 35680:case 36300:case 36308:case 36293:return Ev;case 36289:case 36303:case 36311:case 36292:return wv}}function Av(i,t){i.uniform1fv(this.addr,t)}function Rv(i,t){let e=Zo(t,this.size,2);i.uniform2fv(this.addr,e)}function Cv(i,t){let e=Zo(t,this.size,3);i.uniform3fv(this.addr,e)}function Pv(i,t){let e=Zo(t,this.size,4);i.uniform4fv(this.addr,e)}function Iv(i,t){let e=Zo(t,this.size,4);i.uniformMatrix2fv(this.addr,!1,e)}function Lv(i,t){let e=Zo(t,this.size,9);i.uniformMatrix3fv(this.addr,!1,e)}function Dv(i,t){let e=Zo(t,this.size,16);i.uniformMatrix4fv(this.addr,!1,e)}function Nv(i,t){i.uniform1iv(this.addr,t)}function Uv(i,t){i.uniform2iv(this.addr,t)}function Fv(i,t){i.uniform3iv(this.addr,t)}function Ov(i,t){i.uniform4iv(this.addr,t)}function Bv(i,t){i.uniform1uiv(this.addr,t)}function kv(i,t){i.uniform2uiv(this.addr,t)}function Hv(i,t){i.uniform3uiv(this.addr,t)}function zv(i,t){i.uniform4uiv(this.addr,t)}function Vv(i,t,e){let n=this.cache,s=t.length,r=P0(e,s);xn(n,r)||(i.uniform1iv(this.addr,r),Mn(n,r));for(let o=0;o!==s;++o)e.setTexture2D(t[o]||Ip,r[o])}function Qv(i,t,e){let n=this.cache,s=t.length,r=P0(e,s);xn(n,r)||(i.uniform1iv(this.addr,r),Mn(n,r));for(let o=0;o!==s;++o)e.setTexture3D(t[o]||Dp,r[o])}function Gv(i,t,e){let n=this.cache,s=t.length,r=P0(e,s);xn(n,r)||(i.uniform1iv(this.addr,r),Mn(n,r));for(let o=0;o!==s;++o)e.setTextureCube(t[o]||Np,r[o])}function Wv(i,t,e){let n=this.cache,s=t.length,r=P0(e,s);xn(n,r)||(i.uniform1iv(this.addr,r),Mn(n,r));for(let o=0;o!==s;++o)e.setTexture2DArray(t[o]||Lp,r[o])}function Xv(i){switch(i){case 5126:return Av;case 35664:return Rv;case 35665:return Cv;case 35666:return Pv;case 35674:return Iv;case 35675:return Lv;case 35676:return Dv;case 5124:case 35670:return Nv;case 35667:case 35671:return Uv;case 35668:case 35672:return Fv;case 35669:case 35673:return Ov;case 5125:return Bv;case 36294:return kv;case 36295:return Hv;case 36296:return zv;case 35678:case 36198:case 36298:case 36306:case 35682:return Vv;case 35679:case 36299:case 36307:return Qv;case 35680:case 36300:case 36308:case 36293:return Gv;case 36289:case 36303:case 36311:case 36292:return Wv}}var Ou=class{constructor(t,e,n){this.id=t,this.addr=n,this.cache=[],this.type=e.type,this.setValue=Tv(e.type)}},Bu=class{constructor(t,e,n){this.id=t,this.addr=n,this.cache=[],this.type=e.type,this.size=e.size,this.setValue=Xv(e.type)}},ku=class{constructor(t){this.id=t,this.seq=[],this.map={}}setValue(t,e,n){let s=this.seq;for(let r=0,o=s.length;r!==o;++r){let a=s[r];a.setValue(t,e[a.id],n)}}},Fu=/(\w+)(\])?(\[|\.)?/g;function _p(i,t){i.seq.push(t),i.map[t.id]=t}function qv(i,t,e){let n=i.name,s=n.length;for(Fu.lastIndex=0;;){let r=Fu.exec(n),o=Fu.lastIndex,a=r[1],l=r[2]==="]",c=r[3];if(l&&(a=a|0),c===void 0||c==="["&&o+2===s){_p(e,c===void 0?new Ou(a,i,t):new Bu(a,i,t));break}else{let u=e.map[a];u===void 0&&(u=new ku(a),_p(e,u)),e=u}}}var qo=class{constructor(t,e){this.seq=[],this.map={};let n=t.getProgramParameter(e,t.ACTIVE_UNIFORMS);for(let s=0;s<n;++s){let r=t.getActiveUniform(e,s),o=t.getUniformLocation(e,r.name);qv(r,o,this)}}setValue(t,e,n,s){let r=this.map[e];r!==void 0&&r.setValue(t,n,s)}setOptional(t,e,n){let s=e[n];s!==void 0&&this.setValue(t,n,s)}static upload(t,e,n,s){for(let r=0,o=e.length;r!==o;++r){let a=e[r],l=n[a.id];l.needsUpdate!==!1&&a.setValue(t,l.value,s)}}static seqWithValue(t,e){let n=[];for(let s=0,r=t.length;s!==r;++s){let o=t[s];o.id in e&&n.push(o)}return n}};function xp(i,t,e){let n=i.createShader(t);return i.shaderSource(n,e),i.compileShader(n),n}var Yv=37297,Zv=0;function $v(i,t){let e=i.split(`
`),n=[],s=Math.max(t-6,0),r=Math.min(t+6,e.length);for(let o=s;o<r;o++){let a=o+1;n.push(`${a===t?">":" "} ${a}: ${e[o]}`)}return n.join(`
`)}var Mp=new ae;function Kv(i){De._getMatrix(Mp,De.workingColorSpace,i);let t=`mat3( ${Mp.elements.map(e=>e.toFixed(4))} )`;switch(De.getTransfer(i)){case Ca:return[t,"LinearTransferOETF"];case Ve:return[t,"sRGBTransferOETF"];default:return console.warn("THREE.WebGLProgram: Unsupported color space: ",i),[t,"LinearTransferOETF"]}}function bp(i,t,e){let n=i.getShaderParameter(t,i.COMPILE_STATUS),s=i.getShaderInfoLog(t).trim();if(n&&s==="")return"";let r=/ERROR: 0:(\d+)/.exec(s);if(r){let o=parseInt(r[1]);return e.toUpperCase()+`

`+s+`

`+$v(i.getShaderSource(t),o)}else return s}function Jv(i,t){let e=Kv(t);return[`vec4 ${i}( vec4 value ) {`,`	return ${e[1]}( vec4( value.rgb * ${e[0]}, value.a ) );`,"}"].join(`
`)}function jv(i,t){let e;switch(t){case Dd:e="Linear";break;case Nd:e="Reinhard";break;case Ud:e="Cineon";break;case Fd:e="ACESFilmic";break;case Bd:e="AgX";break;case kd:e="Neutral";break;case Od:e="Custom";break;default:console.warn("THREE.WebGLProgram: Unsupported toneMapping:",t),e="Linear"}return"vec3 "+i+"( vec3 color ) { return "+e+"ToneMapping( color ); }"}var R0=new Q;function t3(){De.getLuminanceCoefficients(R0);let i=R0.x.toFixed(4),t=R0.y.toFixed(4),e=R0.z.toFixed(4);return["float luminance( const in vec3 rgb ) {",`	const vec3 weights = vec3( ${i}, ${t}, ${e} );`,"	return dot( weights, rgb );","}"].join(`
`)}function e3(i){return[i.extensionClipCullDistance?"#extension GL_ANGLE_clip_cull_distance : require":"",i.extensionMultiDraw?"#extension GL_ANGLE_multi_draw : require":""].filter(ll).join(`
`)}function n3(i){let t=[];for(let e in i){let n=i[e];n!==!1&&t.push("#define "+e+" "+n)}return t.join(`
`)}function i3(i,t){let e={},n=i.getProgramParameter(t,i.ACTIVE_ATTRIBUTES);for(let s=0;s<n;s++){let r=i.getActiveAttrib(t,s),o=r.name,a=1;r.type===i.FLOAT_MAT2&&(a=2),r.type===i.FLOAT_MAT3&&(a=3),r.type===i.FLOAT_MAT4&&(a=4),e[o]={type:r.type,location:i.getAttribLocation(t,o),locationSize:a}}return e}function ll(i){return i!==""}function Sp(i,t){let e=t.numSpotLightShadows+t.numSpotLightMaps-t.numSpotLightShadowsWithMaps;return i.replace(/NUM_DIR_LIGHTS/g,t.numDirLights).replace(/NUM_SPOT_LIGHTS/g,t.numSpotLights).replace(/NUM_SPOT_LIGHT_MAPS/g,t.numSpotLightMaps).replace(/NUM_SPOT_LIGHT_COORDS/g,e).replace(/NUM_RECT_AREA_LIGHTS/g,t.numRectAreaLights).replace(/NUM_POINT_LIGHTS/g,t.numPointLights).replace(/NUM_HEMI_LIGHTS/g,t.numHemiLights).replace(/NUM_DIR_LIGHT_SHADOWS/g,t.numDirLightShadows).replace(/NUM_SPOT_LIGHT_SHADOWS_WITH_MAPS/g,t.numSpotLightShadowsWithMaps).replace(/NUM_SPOT_LIGHT_SHADOWS/g,t.numSpotLightShadows).replace(/NUM_POINT_LIGHT_SHADOWS/g,t.numPointLightShadows)}function Ep(i,t){return i.replace(/NUM_CLIPPING_PLANES/g,t.numClippingPlanes).replace(/UNION_CLIPPING_PLANES/g,t.numClippingPlanes-t.numClipIntersection)}var s3=/^[ \t]*#include +<([\w\d./]+)>/gm;function Hu(i){return i.replace(s3,o3)}var r3=new Map;function o3(i,t){let e=ye[t];if(e===void 0){let n=r3.get(t);if(n!==void 0)e=ye[n],console.warn('THREE.WebGLRenderer: Shader chunk "%s" has been deprecated. Use "%s" instead.',t,n);else throw new Error("Can not resolve #include <"+t+">")}return Hu(e)}var a3=/#pragma unroll_loop_start\s+for\s*\(\s*int\s+i\s*=\s*(\d+)\s*;\s*i\s*<\s*(\d+)\s*;\s*i\s*\+\+\s*\)\s*{([\s\S]+?)}\s+#pragma unroll_loop_end/g;function wp(i){return i.replace(a3,l3)}function l3(i,t,e,n){let s="";for(let r=parseInt(t);r<parseInt(e);r++)s+=n.replace(/\[\s*i\s*\]/g,"[ "+r+" ]").replace(/UNROLLED_LOOP_INDEX/g,r);return s}function Tp(i){let t=`precision ${i.precision} float;
	precision ${i.precision} int;
	precision ${i.precision} sampler2D;
	precision ${i.precision} samplerCube;
	precision ${i.precision} sampler3D;
	precision ${i.precision} sampler2DArray;
	precision ${i.precision} sampler2DShadow;
	precision ${i.precision} samplerCubeShadow;
	precision ${i.precision} sampler2DArrayShadow;
	precision ${i.precision} isampler2D;
	precision ${i.precision} isampler3D;
	precision ${i.precision} isamplerCube;
	precision ${i.precision} isampler2DArray;
	precision ${i.precision} usampler2D;
	precision ${i.precision} usampler3D;
	precision ${i.precision} usamplerCube;
	precision ${i.precision} usampler2DArray;
	`;return i.precision==="highp"?t+=`
#define HIGH_PRECISION`:i.precision==="mediump"?t+=`
#define MEDIUM_PRECISION`:i.precision==="lowp"&&(t+=`
#define LOW_PRECISION`),t}function c3(i){let t="SHADOWMAP_TYPE_BASIC";return i.shadowMapType===ou?t="SHADOWMAP_TYPE_PCF":i.shadowMapType===fd?t="SHADOWMAP_TYPE_PCF_SOFT":i.shadowMapType===rs&&(t="SHADOWMAP_TYPE_VSM"),t}function h3(i){let t="ENVMAP_TYPE_CUBE";if(i.envMap)switch(i.envMapMode){case Gr:case Wr:t="ENVMAP_TYPE_CUBE";break;case el:t="ENVMAP_TYPE_CUBE_UV";break}return t}function u3(i){let t="ENVMAP_MODE_REFLECTION";return i.envMap&&i.envMapMode===Wr&&(t="ENVMAP_MODE_REFRACTION"),t}function f3(i){let t="ENVMAP_BLENDING_NONE";if(i.envMap)switch(i.combine){case cu:t="ENVMAP_BLENDING_MULTIPLY";break;case Id:t="ENVMAP_BLENDING_MIX";break;case Ld:t="ENVMAP_BLENDING_ADD";break}return t}function d3(i){let t=i.envMapCubeUVHeight;if(t===null)return null;let e=Math.log2(t)-2,n=1/t;return{texelWidth:1/(3*Math.max(Math.pow(2,e),112)),texelHeight:n,maxMip:e}}function p3(i,t,e,n){let s=i.getContext(),r=e.defines,o=e.vertexShader,a=e.fragmentShader,l=c3(e),c=h3(e),h=u3(e),u=f3(e),f=d3(e),p=e3(e),g=n3(r),y=s.createProgram(),m,d,R=e.glslVersion?"#version "+e.glslVersion+`
`:"";e.isRawShaderMaterial?(m=["#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g].filter(ll).join(`
`),m.length>0&&(m+=`
`),d=["#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g].filter(ll).join(`
`),d.length>0&&(d+=`
`)):(m=[Tp(e),"#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g,e.extensionClipCullDistance?"#define USE_CLIP_DISTANCE":"",e.batching?"#define USE_BATCHING":"",e.batchingColor?"#define USE_BATCHING_COLOR":"",e.instancing?"#define USE_INSTANCING":"",e.instancingColor?"#define USE_INSTANCING_COLOR":"",e.instancingMorph?"#define USE_INSTANCING_MORPH":"",e.useFog&&e.fog?"#define USE_FOG":"",e.useFog&&e.fogExp2?"#define FOG_EXP2":"",e.map?"#define USE_MAP":"",e.envMap?"#define USE_ENVMAP":"",e.envMap?"#define "+h:"",e.lightMap?"#define USE_LIGHTMAP":"",e.aoMap?"#define USE_AOMAP":"",e.bumpMap?"#define USE_BUMPMAP":"",e.normalMap?"#define USE_NORMALMAP":"",e.normalMapObjectSpace?"#define USE_NORMALMAP_OBJECTSPACE":"",e.normalMapTangentSpace?"#define USE_NORMALMAP_TANGENTSPACE":"",e.displacementMap?"#define USE_DISPLACEMENTMAP":"",e.emissiveMap?"#define USE_EMISSIVEMAP":"",e.anisotropy?"#define USE_ANISOTROPY":"",e.anisotropyMap?"#define USE_ANISOTROPYMAP":"",e.clearcoatMap?"#define USE_CLEARCOATMAP":"",e.clearcoatRoughnessMap?"#define USE_CLEARCOAT_ROUGHNESSMAP":"",e.clearcoatNormalMap?"#define USE_CLEARCOAT_NORMALMAP":"",e.iridescenceMap?"#define USE_IRIDESCENCEMAP":"",e.iridescenceThicknessMap?"#define USE_IRIDESCENCE_THICKNESSMAP":"",e.specularMap?"#define USE_SPECULARMAP":"",e.specularColorMap?"#define USE_SPECULAR_COLORMAP":"",e.specularIntensityMap?"#define USE_SPECULAR_INTENSITYMAP":"",e.roughnessMap?"#define USE_ROUGHNESSMAP":"",e.metalnessMap?"#define USE_METALNESSMAP":"",e.alphaMap?"#define USE_ALPHAMAP":"",e.alphaHash?"#define USE_ALPHAHASH":"",e.transmission?"#define USE_TRANSMISSION":"",e.transmissionMap?"#define USE_TRANSMISSIONMAP":"",e.thicknessMap?"#define USE_THICKNESSMAP":"",e.sheenColorMap?"#define USE_SHEEN_COLORMAP":"",e.sheenRoughnessMap?"#define USE_SHEEN_ROUGHNESSMAP":"",e.mapUv?"#define MAP_UV "+e.mapUv:"",e.alphaMapUv?"#define ALPHAMAP_UV "+e.alphaMapUv:"",e.lightMapUv?"#define LIGHTMAP_UV "+e.lightMapUv:"",e.aoMapUv?"#define AOMAP_UV "+e.aoMapUv:"",e.emissiveMapUv?"#define EMISSIVEMAP_UV "+e.emissiveMapUv:"",e.bumpMapUv?"#define BUMPMAP_UV "+e.bumpMapUv:"",e.normalMapUv?"#define NORMALMAP_UV "+e.normalMapUv:"",e.displacementMapUv?"#define DISPLACEMENTMAP_UV "+e.displacementMapUv:"",e.metalnessMapUv?"#define METALNESSMAP_UV "+e.metalnessMapUv:"",e.roughnessMapUv?"#define ROUGHNESSMAP_UV "+e.roughnessMapUv:"",e.anisotropyMapUv?"#define ANISOTROPYMAP_UV "+e.anisotropyMapUv:"",e.clearcoatMapUv?"#define CLEARCOATMAP_UV "+e.clearcoatMapUv:"",e.clearcoatNormalMapUv?"#define CLEARCOAT_NORMALMAP_UV "+e.clearcoatNormalMapUv:"",e.clearcoatRoughnessMapUv?"#define CLEARCOAT_ROUGHNESSMAP_UV "+e.clearcoatRoughnessMapUv:"",e.iridescenceMapUv?"#define IRIDESCENCEMAP_UV "+e.iridescenceMapUv:"",e.iridescenceThicknessMapUv?"#define IRIDESCENCE_THICKNESSMAP_UV "+e.iridescenceThicknessMapUv:"",e.sheenColorMapUv?"#define SHEEN_COLORMAP_UV "+e.sheenColorMapUv:"",e.sheenRoughnessMapUv?"#define SHEEN_ROUGHNESSMAP_UV "+e.sheenRoughnessMapUv:"",e.specularMapUv?"#define SPECULARMAP_UV "+e.specularMapUv:"",e.specularColorMapUv?"#define SPECULAR_COLORMAP_UV "+e.specularColorMapUv:"",e.specularIntensityMapUv?"#define SPECULAR_INTENSITYMAP_UV "+e.specularIntensityMapUv:"",e.transmissionMapUv?"#define TRANSMISSIONMAP_UV "+e.transmissionMapUv:"",e.thicknessMapUv?"#define THICKNESSMAP_UV "+e.thicknessMapUv:"",e.vertexTangents&&e.flatShading===!1?"#define USE_TANGENT":"",e.vertexColors?"#define USE_COLOR":"",e.vertexAlphas?"#define USE_COLOR_ALPHA":"",e.vertexUv1s?"#define USE_UV1":"",e.vertexUv2s?"#define USE_UV2":"",e.vertexUv3s?"#define USE_UV3":"",e.pointsUvs?"#define USE_POINTS_UV":"",e.flatShading?"#define FLAT_SHADED":"",e.skinning?"#define USE_SKINNING":"",e.morphTargets?"#define USE_MORPHTARGETS":"",e.morphNormals&&e.flatShading===!1?"#define USE_MORPHNORMALS":"",e.morphColors?"#define USE_MORPHCOLORS":"",e.morphTargetsCount>0?"#define MORPHTARGETS_TEXTURE_STRIDE "+e.morphTextureStride:"",e.morphTargetsCount>0?"#define MORPHTARGETS_COUNT "+e.morphTargetsCount:"",e.doubleSided?"#define DOUBLE_SIDED":"",e.flipSided?"#define FLIP_SIDED":"",e.shadowMapEnabled?"#define USE_SHADOWMAP":"",e.shadowMapEnabled?"#define "+l:"",e.sizeAttenuation?"#define USE_SIZEATTENUATION":"",e.numLightProbes>0?"#define USE_LIGHT_PROBES":"",e.logarithmicDepthBuffer?"#define USE_LOGDEPTHBUF":"",e.reverseDepthBuffer?"#define USE_REVERSEDEPTHBUF":"","uniform mat4 modelMatrix;","uniform mat4 modelViewMatrix;","uniform mat4 projectionMatrix;","uniform mat4 viewMatrix;","uniform mat3 normalMatrix;","uniform vec3 cameraPosition;","uniform bool isOrthographic;","#ifdef USE_INSTANCING","	attribute mat4 instanceMatrix;","#endif","#ifdef USE_INSTANCING_COLOR","	attribute vec3 instanceColor;","#endif","#ifdef USE_INSTANCING_MORPH","	uniform sampler2D morphTexture;","#endif","attribute vec3 position;","attribute vec3 normal;","attribute vec2 uv;","#ifdef USE_UV1","	attribute vec2 uv1;","#endif","#ifdef USE_UV2","	attribute vec2 uv2;","#endif","#ifdef USE_UV3","	attribute vec2 uv3;","#endif","#ifdef USE_TANGENT","	attribute vec4 tangent;","#endif","#if defined( USE_COLOR_ALPHA )","	attribute vec4 color;","#elif defined( USE_COLOR )","	attribute vec3 color;","#endif","#ifdef USE_SKINNING","	attribute vec4 skinIndex;","	attribute vec4 skinWeight;","#endif",`
`].filter(ll).join(`
`),d=[Tp(e),"#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g,e.useFog&&e.fog?"#define USE_FOG":"",e.useFog&&e.fogExp2?"#define FOG_EXP2":"",e.alphaToCoverage?"#define ALPHA_TO_COVERAGE":"",e.map?"#define USE_MAP":"",e.matcap?"#define USE_MATCAP":"",e.envMap?"#define USE_ENVMAP":"",e.envMap?"#define "+c:"",e.envMap?"#define "+h:"",e.envMap?"#define "+u:"",f?"#define CUBEUV_TEXEL_WIDTH "+f.texelWidth:"",f?"#define CUBEUV_TEXEL_HEIGHT "+f.texelHeight:"",f?"#define CUBEUV_MAX_MIP "+f.maxMip+".0":"",e.lightMap?"#define USE_LIGHTMAP":"",e.aoMap?"#define USE_AOMAP":"",e.bumpMap?"#define USE_BUMPMAP":"",e.normalMap?"#define USE_NORMALMAP":"",e.normalMapObjectSpace?"#define USE_NORMALMAP_OBJECTSPACE":"",e.normalMapTangentSpace?"#define USE_NORMALMAP_TANGENTSPACE":"",e.emissiveMap?"#define USE_EMISSIVEMAP":"",e.anisotropy?"#define USE_ANISOTROPY":"",e.anisotropyMap?"#define USE_ANISOTROPYMAP":"",e.clearcoat?"#define USE_CLEARCOAT":"",e.clearcoatMap?"#define USE_CLEARCOATMAP":"",e.clearcoatRoughnessMap?"#define USE_CLEARCOAT_ROUGHNESSMAP":"",e.clearcoatNormalMap?"#define USE_CLEARCOAT_NORMALMAP":"",e.dispersion?"#define USE_DISPERSION":"",e.iridescence?"#define USE_IRIDESCENCE":"",e.iridescenceMap?"#define USE_IRIDESCENCEMAP":"",e.iridescenceThicknessMap?"#define USE_IRIDESCENCE_THICKNESSMAP":"",e.specularMap?"#define USE_SPECULARMAP":"",e.specularColorMap?"#define USE_SPECULAR_COLORMAP":"",e.specularIntensityMap?"#define USE_SPECULAR_INTENSITYMAP":"",e.roughnessMap?"#define USE_ROUGHNESSMAP":"",e.metalnessMap?"#define USE_METALNESSMAP":"",e.alphaMap?"#define USE_ALPHAMAP":"",e.alphaTest?"#define USE_ALPHATEST":"",e.alphaHash?"#define USE_ALPHAHASH":"",e.sheen?"#define USE_SHEEN":"",e.sheenColorMap?"#define USE_SHEEN_COLORMAP":"",e.sheenRoughnessMap?"#define USE_SHEEN_ROUGHNESSMAP":"",e.transmission?"#define USE_TRANSMISSION":"",e.transmissionMap?"#define USE_TRANSMISSIONMAP":"",e.thicknessMap?"#define USE_THICKNESSMAP":"",e.vertexTangents&&e.flatShading===!1?"#define USE_TANGENT":"",e.vertexColors||e.instancingColor||e.batchingColor?"#define USE_COLOR":"",e.vertexAlphas?"#define USE_COLOR_ALPHA":"",e.vertexUv1s?"#define USE_UV1":"",e.vertexUv2s?"#define USE_UV2":"",e.vertexUv3s?"#define USE_UV3":"",e.pointsUvs?"#define USE_POINTS_UV":"",e.gradientMap?"#define USE_GRADIENTMAP":"",e.flatShading?"#define FLAT_SHADED":"",e.doubleSided?"#define DOUBLE_SIDED":"",e.flipSided?"#define FLIP_SIDED":"",e.shadowMapEnabled?"#define USE_SHADOWMAP":"",e.shadowMapEnabled?"#define "+l:"",e.premultipliedAlpha?"#define PREMULTIPLIED_ALPHA":"",e.numLightProbes>0?"#define USE_LIGHT_PROBES":"",e.decodeVideoTexture?"#define DECODE_VIDEO_TEXTURE":"",e.decodeVideoTextureEmissive?"#define DECODE_VIDEO_TEXTURE_EMISSIVE":"",e.logarithmicDepthBuffer?"#define USE_LOGDEPTHBUF":"",e.reverseDepthBuffer?"#define USE_REVERSEDEPTHBUF":"","uniform mat4 viewMatrix;","uniform vec3 cameraPosition;","uniform bool isOrthographic;",e.toneMapping!==Qi?"#define TONE_MAPPING":"",e.toneMapping!==Qi?ye.tonemapping_pars_fragment:"",e.toneMapping!==Qi?jv("toneMapping",e.toneMapping):"",e.dithering?"#define DITHERING":"",e.opaque?"#define OPAQUE":"",ye.colorspace_pars_fragment,Jv("linearToOutputTexel",e.outputColorSpace),t3(),e.useDepthPacking?"#define DEPTH_PACKING "+e.depthPacking:"",`
`].filter(ll).join(`
`)),o=Hu(o),o=Sp(o,e),o=Ep(o,e),a=Hu(a),a=Sp(a,e),a=Ep(a,e),o=wp(o),a=wp(a),e.isRawShaderMaterial!==!0&&(R=`#version 300 es
`,m=[p,"#define attribute in","#define varying out","#define texture2D texture"].join(`
`)+`
`+m,d=["#define varying in",e.glslVersion===bu?"":"layout(location = 0) out highp vec4 pc_fragColor;",e.glslVersion===bu?"":"#define gl_FragColor pc_fragColor","#define gl_FragDepthEXT gl_FragDepth","#define texture2D texture","#define textureCube texture","#define texture2DProj textureProj","#define texture2DLodEXT textureLod","#define texture2DProjLodEXT textureProjLod","#define textureCubeLodEXT textureLod","#define texture2DGradEXT textureGrad","#define texture2DProjGradEXT textureProjGrad","#define textureCubeGradEXT textureGrad"].join(`
`)+`
`+d);let _=R+m+o,M=R+d+a,C=xp(s,s.VERTEX_SHADER,_),A=xp(s,s.FRAGMENT_SHADER,M);s.attachShader(y,C),s.attachShader(y,A),e.index0AttributeName!==void 0?s.bindAttribLocation(y,0,e.index0AttributeName):e.morphTargets===!0&&s.bindAttribLocation(y,0,"position"),s.linkProgram(y);function w(U){if(i.debug.checkShaderErrors){let z=s.getProgramInfoLog(y).trim(),Z=s.getShaderInfoLog(C).trim(),$=s.getShaderInfoLog(A).trim(),at=!0,J=!0;if(s.getProgramParameter(y,s.LINK_STATUS)===!1)if(at=!1,typeof i.debug.onShaderError=="function")i.debug.onShaderError(s,y,C,A);else{let dt=bp(s,C,"vertex"),G=bp(s,A,"fragment");console.error("THREE.WebGLProgram: Shader Error "+s.getError()+" - VALIDATE_STATUS "+s.getProgramParameter(y,s.VALIDATE_STATUS)+`

Material Name: `+U.name+`
Material Type: `+U.type+`

Program Info Log: `+z+`
`+dt+`
`+G)}else z!==""?console.warn("THREE.WebGLProgram: Program Info Log:",z):(Z===""||$==="")&&(J=!1);J&&(U.diagnostics={runnable:at,programLog:z,vertexShader:{log:Z,prefix:m},fragmentShader:{log:$,prefix:d}})}s.deleteShader(C),s.deleteShader(A),L=new qo(s,y),v=i3(s,y)}let L;this.getUniforms=function(){return L===void 0&&w(this),L};let v;this.getAttributes=function(){return v===void 0&&w(this),v};let x=e.rendererExtensionParallelShaderCompile===!1;return this.isReady=function(){return x===!1&&(x=s.getProgramParameter(y,Yv)),x},this.destroy=function(){n.releaseStatesOfProgram(this),s.deleteProgram(y),this.program=void 0},this.type=e.shaderType,this.name=e.shaderName,this.id=Zv++,this.cacheKey=t,this.usedTimes=1,this.program=y,this.vertexShader=C,this.fragmentShader=A,this}var m3=0,zu=class{constructor(){this.shaderCache=new Map,this.materialCache=new Map}update(t){let e=t.vertexShader,n=t.fragmentShader,s=this._getShaderStage(e),r=this._getShaderStage(n),o=this._getShaderCacheForMaterial(t);return o.has(s)===!1&&(o.add(s),s.usedTimes++),o.has(r)===!1&&(o.add(r),r.usedTimes++),this}remove(t){let e=this.materialCache.get(t);for(let n of e)n.usedTimes--,n.usedTimes===0&&this.shaderCache.delete(n.code);return this.materialCache.delete(t),this}getVertexShaderID(t){return this._getShaderStage(t.vertexShader).id}getFragmentShaderID(t){return this._getShaderStage(t.fragmentShader).id}dispose(){this.shaderCache.clear(),this.materialCache.clear()}_getShaderCacheForMaterial(t){let e=this.materialCache,n=e.get(t);return n===void 0&&(n=new Set,e.set(t,n)),n}_getShaderStage(t){let e=this.shaderCache,n=e.get(t);return n===void 0&&(n=new Vu(t),e.set(t,n)),n}},Vu=class{constructor(t){this.id=m3++,this.code=t,this.usedTimes=0}};function g3(i,t,e,n,s,r,o){let a=new Fo,l=new zu,c=new Set,h=[],u=s.logarithmicDepthBuffer,f=s.vertexTextures,p=s.precision,g={MeshDepthMaterial:"depth",MeshDistanceMaterial:"distanceRGBA",MeshNormalMaterial:"normal",MeshBasicMaterial:"basic",MeshLambertMaterial:"lambert",MeshPhongMaterial:"phong",MeshToonMaterial:"toon",MeshStandardMaterial:"physical",MeshPhysicalMaterial:"physical",MeshMatcapMaterial:"matcap",LineBasicMaterial:"basic",LineDashedMaterial:"dashed",PointsMaterial:"points",ShadowMaterial:"shadow",SpriteMaterial:"sprite"};function y(v){return c.add(v),v===0?"uv":`uv${v}`}function m(v,x,U,z,Z){let $=z.fog,at=Z.geometry,J=v.isMeshStandardMaterial?z.environment:null,dt=(v.isMeshStandardMaterial?e:t).get(v.envMap||J),G=dt&&dt.mapping===el?dt.image.height:null,_t=g[v.type];v.precision!==null&&(p=s.getMaxPrecision(v.precision),p!==v.precision&&console.warn("THREE.WebGLProgram.getParameters:",v.precision,"not supported, using",p,"instead."));let Tt=at.morphAttributes.position||at.morphAttributes.normal||at.morphAttributes.color,Rt=Tt!==void 0?Tt.length:0,Zt=0;at.morphAttributes.position!==void 0&&(Zt=1),at.morphAttributes.normal!==void 0&&(Zt=2),at.morphAttributes.color!==void 0&&(Zt=3);let se,k,B,N;if(_t){let Ie=ls[_t];se=Ie.vertexShader,k=Ie.fragmentShader}else se=v.vertexShader,k=v.fragmentShader,l.update(v),B=l.getVertexShaderID(v),N=l.getFragmentShaderID(v);let T=i.getRenderTarget(),lt=i.state.buffers.depth.getReversed(),tt=Z.isInstancedMesh===!0,H=Z.isBatchedMesh===!0,st=!!v.map,W=!!v.matcap,V=!!dt,b=!!v.aoMap,et=!!v.lightMap,q=!!v.bumpMap,nt=!!v.normalMap,F=!!v.displacementMap,O=!!v.emissiveMap,ht=!!v.metalnessMap,P=!!v.roughnessMap,E=v.anisotropy>0,ot=v.clearcoat>0,pt=v.dispersion>0,vt=v.iridescence>0,mt=v.sheen>0,Bt=v.transmission>0,Pt=E&&!!v.anisotropyMap,Xt=ot&&!!v.clearcoatMap,le=ot&&!!v.clearcoatNormalMap,Ct=ot&&!!v.clearcoatRoughnessMap,Vt=vt&&!!v.iridescenceMap,ee=vt&&!!v.iridescenceThicknessMap,kt=mt&&!!v.sheenColorMap,Lt=mt&&!!v.sheenRoughnessMap,Kt=!!v.specularMap,me=!!v.specularColorMap,ke=!!v.specularIntensityMap,j=Bt&&!!v.transmissionMap,Ft=Bt&&!!v.thicknessMap,K=!!v.gradientMap,bt=!!v.alphaMap,Dt=v.alphaTest>0,Nt=!!v.alphaHash,de=!!v.extensions,We=Qi;v.toneMapped&&(T===null||T.isXRRenderTarget===!0)&&(We=i.toneMapping);let hn={shaderID:_t,shaderType:v.type,shaderName:v.name,vertexShader:se,fragmentShader:k,defines:v.defines,customVertexShaderID:B,customFragmentShaderID:N,isRawShaderMaterial:v.isRawShaderMaterial===!0,glslVersion:v.glslVersion,precision:p,batching:H,batchingColor:H&&Z._colorsTexture!==null,instancing:tt,instancingColor:tt&&Z.instanceColor!==null,instancingMorph:tt&&Z.morphTexture!==null,supportsVertexTextures:f,outputColorSpace:T===null?i.outputColorSpace:T.isXRRenderTarget===!0?T.texture.colorSpace:Fr,alphaToCoverage:!!v.alphaToCoverage,map:st,matcap:W,envMap:V,envMapMode:V&&dt.mapping,envMapCubeUVHeight:G,aoMap:b,lightMap:et,bumpMap:q,normalMap:nt,displacementMap:f&&F,emissiveMap:O,normalMapObjectSpace:nt&&v.normalMapType===Qd,normalMapTangentSpace:nt&&v.normalMapType===xu,metalnessMap:ht,roughnessMap:P,anisotropy:E,anisotropyMap:Pt,clearcoat:ot,clearcoatMap:Xt,clearcoatNormalMap:le,clearcoatRoughnessMap:Ct,dispersion:pt,iridescence:vt,iridescenceMap:Vt,iridescenceThicknessMap:ee,sheen:mt,sheenColorMap:kt,sheenRoughnessMap:Lt,specularMap:Kt,specularColorMap:me,specularIntensityMap:ke,transmission:Bt,transmissionMap:j,thicknessMap:Ft,gradientMap:K,opaque:v.transparent===!1&&v.blending===Rs&&v.alphaToCoverage===!1,alphaMap:bt,alphaTest:Dt,alphaHash:Nt,combine:v.combine,mapUv:st&&y(v.map.channel),aoMapUv:b&&y(v.aoMap.channel),lightMapUv:et&&y(v.lightMap.channel),bumpMapUv:q&&y(v.bumpMap.channel),normalMapUv:nt&&y(v.normalMap.channel),displacementMapUv:F&&y(v.displacementMap.channel),emissiveMapUv:O&&y(v.emissiveMap.channel),metalnessMapUv:ht&&y(v.metalnessMap.channel),roughnessMapUv:P&&y(v.roughnessMap.channel),anisotropyMapUv:Pt&&y(v.anisotropyMap.channel),clearcoatMapUv:Xt&&y(v.clearcoatMap.channel),clearcoatNormalMapUv:le&&y(v.clearcoatNormalMap.channel),clearcoatRoughnessMapUv:Ct&&y(v.clearcoatRoughnessMap.channel),iridescenceMapUv:Vt&&y(v.iridescenceMap.channel),iridescenceThicknessMapUv:ee&&y(v.iridescenceThicknessMap.channel),sheenColorMapUv:kt&&y(v.sheenColorMap.channel),sheenRoughnessMapUv:Lt&&y(v.sheenRoughnessMap.channel),specularMapUv:Kt&&y(v.specularMap.channel),specularColorMapUv:me&&y(v.specularColorMap.channel),specularIntensityMapUv:ke&&y(v.specularIntensityMap.channel),transmissionMapUv:j&&y(v.transmissionMap.channel),thicknessMapUv:Ft&&y(v.thicknessMap.channel),alphaMapUv:bt&&y(v.alphaMap.channel),vertexTangents:!!at.attributes.tangent&&(nt||E),vertexColors:v.vertexColors,vertexAlphas:v.vertexColors===!0&&!!at.attributes.color&&at.attributes.color.itemSize===4,pointsUvs:Z.isPoints===!0&&!!at.attributes.uv&&(st||bt),fog:!!$,useFog:v.fog===!0,fogExp2:!!$&&$.isFogExp2,flatShading:v.flatShading===!0,sizeAttenuation:v.sizeAttenuation===!0,logarithmicDepthBuffer:u,reverseDepthBuffer:lt,skinning:Z.isSkinnedMesh===!0,morphTargets:at.morphAttributes.position!==void 0,morphNormals:at.morphAttributes.normal!==void 0,morphColors:at.morphAttributes.color!==void 0,morphTargetsCount:Rt,morphTextureStride:Zt,numDirLights:x.directional.length,numPointLights:x.point.length,numSpotLights:x.spot.length,numSpotLightMaps:x.spotLightMap.length,numRectAreaLights:x.rectArea.length,numHemiLights:x.hemi.length,numDirLightShadows:x.directionalShadowMap.length,numPointLightShadows:x.pointShadowMap.length,numSpotLightShadows:x.spotShadowMap.length,numSpotLightShadowsWithMaps:x.numSpotLightShadowsWithMaps,numLightProbes:x.numLightProbes,numClippingPlanes:o.numPlanes,numClipIntersection:o.numIntersection,dithering:v.dithering,shadowMapEnabled:i.shadowMap.enabled&&U.length>0,shadowMapType:i.shadowMap.type,toneMapping:We,decodeVideoTexture:st&&v.map.isVideoTexture===!0&&De.getTransfer(v.map.colorSpace)===Ve,decodeVideoTextureEmissive:O&&v.emissiveMap.isVideoTexture===!0&&De.getTransfer(v.emissiveMap.colorSpace)===Ve,premultipliedAlpha:v.premultipliedAlpha,doubleSided:v.side===li,flipSided:v.side===On,useDepthPacking:v.depthPacking>=0,depthPacking:v.depthPacking||0,index0AttributeName:v.index0AttributeName,extensionClipCullDistance:de&&v.extensions.clipCullDistance===!0&&n.has("WEBGL_clip_cull_distance"),extensionMultiDraw:(de&&v.extensions.multiDraw===!0||H)&&n.has("WEBGL_multi_draw"),rendererExtensionParallelShaderCompile:n.has("KHR_parallel_shader_compile"),customProgramCacheKey:v.customProgramCacheKey()};return hn.vertexUv1s=c.has(1),hn.vertexUv2s=c.has(2),hn.vertexUv3s=c.has(3),c.clear(),hn}function d(v){let x=[];if(v.shaderID?x.push(v.shaderID):(x.push(v.customVertexShaderID),x.push(v.customFragmentShaderID)),v.defines!==void 0)for(let U in v.defines)x.push(U),x.push(v.defines[U]);return v.isRawShaderMaterial===!1&&(R(x,v),_(x,v),x.push(i.outputColorSpace)),x.push(v.customProgramCacheKey),x.join()}function R(v,x){v.push(x.precision),v.push(x.outputColorSpace),v.push(x.envMapMode),v.push(x.envMapCubeUVHeight),v.push(x.mapUv),v.push(x.alphaMapUv),v.push(x.lightMapUv),v.push(x.aoMapUv),v.push(x.bumpMapUv),v.push(x.normalMapUv),v.push(x.displacementMapUv),v.push(x.emissiveMapUv),v.push(x.metalnessMapUv),v.push(x.roughnessMapUv),v.push(x.anisotropyMapUv),v.push(x.clearcoatMapUv),v.push(x.clearcoatNormalMapUv),v.push(x.clearcoatRoughnessMapUv),v.push(x.iridescenceMapUv),v.push(x.iridescenceThicknessMapUv),v.push(x.sheenColorMapUv),v.push(x.sheenRoughnessMapUv),v.push(x.specularMapUv),v.push(x.specularColorMapUv),v.push(x.specularIntensityMapUv),v.push(x.transmissionMapUv),v.push(x.thicknessMapUv),v.push(x.combine),v.push(x.fogExp2),v.push(x.sizeAttenuation),v.push(x.morphTargetsCount),v.push(x.morphAttributeCount),v.push(x.numDirLights),v.push(x.numPointLights),v.push(x.numSpotLights),v.push(x.numSpotLightMaps),v.push(x.numHemiLights),v.push(x.numRectAreaLights),v.push(x.numDirLightShadows),v.push(x.numPointLightShadows),v.push(x.numSpotLightShadows),v.push(x.numSpotLightShadowsWithMaps),v.push(x.numLightProbes),v.push(x.shadowMapType),v.push(x.toneMapping),v.push(x.numClippingPlanes),v.push(x.numClipIntersection),v.push(x.depthPacking)}function _(v,x){a.disableAll(),x.supportsVertexTextures&&a.enable(0),x.instancing&&a.enable(1),x.instancingColor&&a.enable(2),x.instancingMorph&&a.enable(3),x.matcap&&a.enable(4),x.envMap&&a.enable(5),x.normalMapObjectSpace&&a.enable(6),x.normalMapTangentSpace&&a.enable(7),x.clearcoat&&a.enable(8),x.iridescence&&a.enable(9),x.alphaTest&&a.enable(10),x.vertexColors&&a.enable(11),x.vertexAlphas&&a.enable(12),x.vertexUv1s&&a.enable(13),x.vertexUv2s&&a.enable(14),x.vertexUv3s&&a.enable(15),x.vertexTangents&&a.enable(16),x.anisotropy&&a.enable(17),x.alphaHash&&a.enable(18),x.batching&&a.enable(19),x.dispersion&&a.enable(20),x.batchingColor&&a.enable(21),v.push(a.mask),a.disableAll(),x.fog&&a.enable(0),x.useFog&&a.enable(1),x.flatShading&&a.enable(2),x.logarithmicDepthBuffer&&a.enable(3),x.reverseDepthBuffer&&a.enable(4),x.skinning&&a.enable(5),x.morphTargets&&a.enable(6),x.morphNormals&&a.enable(7),x.morphColors&&a.enable(8),x.premultipliedAlpha&&a.enable(9),x.shadowMapEnabled&&a.enable(10),x.doubleSided&&a.enable(11),x.flipSided&&a.enable(12),x.useDepthPacking&&a.enable(13),x.dithering&&a.enable(14),x.transmission&&a.enable(15),x.sheen&&a.enable(16),x.opaque&&a.enable(17),x.pointsUvs&&a.enable(18),x.decodeVideoTexture&&a.enable(19),x.decodeVideoTextureEmissive&&a.enable(20),x.alphaToCoverage&&a.enable(21),v.push(a.mask)}function M(v){let x=g[v.type],U;if(x){let z=ls[x];U=np.clone(z.uniforms)}else U=v.uniforms;return U}function C(v,x){let U;for(let z=0,Z=h.length;z<Z;z++){let $=h[z];if($.cacheKey===x){U=$,++U.usedTimes;break}}return U===void 0&&(U=new p3(i,x,v,r),h.push(U)),U}function A(v){if(--v.usedTimes===0){let x=h.indexOf(v);h[x]=h[h.length-1],h.pop(),v.destroy()}}function w(v){l.remove(v)}function L(){l.dispose()}return{getParameters:m,getProgramCacheKey:d,getUniforms:M,acquireProgram:C,releaseProgram:A,releaseShaderCache:w,programs:h,dispose:L}}function y3(){let i=new WeakMap;function t(o){return i.has(o)}function e(o){let a=i.get(o);return a===void 0&&(a={},i.set(o,a)),a}function n(o){i.delete(o)}function s(o,a,l){i.get(o)[a]=l}function r(){i=new WeakMap}return{has:t,get:e,remove:n,update:s,dispose:r}}function v3(i,t){return i.groupOrder!==t.groupOrder?i.groupOrder-t.groupOrder:i.renderOrder!==t.renderOrder?i.renderOrder-t.renderOrder:i.material.id!==t.material.id?i.material.id-t.material.id:i.z!==t.z?i.z-t.z:i.id-t.id}function Ap(i,t){return i.groupOrder!==t.groupOrder?i.groupOrder-t.groupOrder:i.renderOrder!==t.renderOrder?i.renderOrder-t.renderOrder:i.z!==t.z?t.z-i.z:i.id-t.id}function Rp(){let i=[],t=0,e=[],n=[],s=[];function r(){t=0,e.length=0,n.length=0,s.length=0}function o(u,f,p,g,y,m){let d=i[t];return d===void 0?(d={id:u.id,object:u,geometry:f,material:p,groupOrder:g,renderOrder:u.renderOrder,z:y,group:m},i[t]=d):(d.id=u.id,d.object=u,d.geometry=f,d.material=p,d.groupOrder=g,d.renderOrder=u.renderOrder,d.z=y,d.group=m),t++,d}function a(u,f,p,g,y,m){let d=o(u,f,p,g,y,m);p.transmission>0?n.push(d):p.transparent===!0?s.push(d):e.push(d)}function l(u,f,p,g,y,m){let d=o(u,f,p,g,y,m);p.transmission>0?n.unshift(d):p.transparent===!0?s.unshift(d):e.unshift(d)}function c(u,f){e.length>1&&e.sort(u||v3),n.length>1&&n.sort(f||Ap),s.length>1&&s.sort(f||Ap)}function h(){for(let u=t,f=i.length;u<f;u++){let p=i[u];if(p.id===null)break;p.id=null,p.object=null,p.geometry=null,p.material=null,p.group=null}}return{opaque:e,transmissive:n,transparent:s,init:r,push:a,unshift:l,finish:h,sort:c}}function _3(){let i=new WeakMap;function t(n,s){let r=i.get(n),o;return r===void 0?(o=new Rp,i.set(n,[o])):s>=r.length?(o=new Rp,r.push(o)):o=r[s],o}function e(){i=new WeakMap}return{get:t,dispose:e}}function x3(){let i={};return{get:function(t){if(i[t.id]!==void 0)return i[t.id];let e;switch(t.type){case"DirectionalLight":e={direction:new Q,color:new ce};break;case"SpotLight":e={position:new Q,direction:new Q,color:new ce,distance:0,coneCos:0,penumbraCos:0,decay:0};break;case"PointLight":e={position:new Q,color:new ce,distance:0,decay:0};break;case"HemisphereLight":e={direction:new Q,skyColor:new ce,groundColor:new ce};break;case"RectAreaLight":e={color:new ce,position:new Q,halfWidth:new Q,halfHeight:new Q};break}return i[t.id]=e,e}}}function M3(){let i={};return{get:function(t){if(i[t.id]!==void 0)return i[t.id];let e;switch(t.type){case"DirectionalLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new gt};break;case"SpotLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new gt};break;case"PointLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new gt,shadowCameraNear:1,shadowCameraFar:1e3};break}return i[t.id]=e,e}}}var b3=0;function S3(i,t){return(t.castShadow?2:0)-(i.castShadow?2:0)+(t.map?1:0)-(i.map?1:0)}function E3(i){let t=new x3,e=M3(),n={version:0,hash:{directionalLength:-1,pointLength:-1,spotLength:-1,rectAreaLength:-1,hemiLength:-1,numDirectionalShadows:-1,numPointShadows:-1,numSpotShadows:-1,numSpotMaps:-1,numLightProbes:-1},ambient:[0,0,0],probe:[],directional:[],directionalShadow:[],directionalShadowMap:[],directionalShadowMatrix:[],spot:[],spotLightMap:[],spotShadow:[],spotShadowMap:[],spotLightMatrix:[],rectArea:[],rectAreaLTC1:null,rectAreaLTC2:null,point:[],pointShadow:[],pointShadowMap:[],pointShadowMatrix:[],hemi:[],numSpotLightShadowsWithMaps:0,numLightProbes:0};for(let c=0;c<9;c++)n.probe.push(new Q);let s=new Q,r=new Ge,o=new Ge;function a(c){let h=0,u=0,f=0;for(let v=0;v<9;v++)n.probe[v].set(0,0,0);let p=0,g=0,y=0,m=0,d=0,R=0,_=0,M=0,C=0,A=0,w=0;c.sort(S3);for(let v=0,x=c.length;v<x;v++){let U=c[v],z=U.color,Z=U.intensity,$=U.distance,at=U.shadow&&U.shadow.map?U.shadow.map.texture:null;if(U.isAmbientLight)h+=z.r*Z,u+=z.g*Z,f+=z.b*Z;else if(U.isLightProbe){for(let J=0;J<9;J++)n.probe[J].addScaledVector(U.sh.coefficients[J],Z);w++}else if(U.isDirectionalLight){let J=t.get(U);if(J.color.copy(U.color).multiplyScalar(U.intensity),U.castShadow){let dt=U.shadow,G=e.get(U);G.shadowIntensity=dt.intensity,G.shadowBias=dt.bias,G.shadowNormalBias=dt.normalBias,G.shadowRadius=dt.radius,G.shadowMapSize=dt.mapSize,n.directionalShadow[p]=G,n.directionalShadowMap[p]=at,n.directionalShadowMatrix[p]=U.shadow.matrix,R++}n.directional[p]=J,p++}else if(U.isSpotLight){let J=t.get(U);J.position.setFromMatrixPosition(U.matrixWorld),J.color.copy(z).multiplyScalar(Z),J.distance=$,J.coneCos=Math.cos(U.angle),J.penumbraCos=Math.cos(U.angle*(1-U.penumbra)),J.decay=U.decay,n.spot[y]=J;let dt=U.shadow;if(U.map&&(n.spotLightMap[C]=U.map,C++,dt.updateMatrices(U),U.castShadow&&A++),n.spotLightMatrix[y]=dt.matrix,U.castShadow){let G=e.get(U);G.shadowIntensity=dt.intensity,G.shadowBias=dt.bias,G.shadowNormalBias=dt.normalBias,G.shadowRadius=dt.radius,G.shadowMapSize=dt.mapSize,n.spotShadow[y]=G,n.spotShadowMap[y]=at,M++}y++}else if(U.isRectAreaLight){let J=t.get(U);J.color.copy(z).multiplyScalar(Z),J.halfWidth.set(U.width*.5,0,0),J.halfHeight.set(0,U.height*.5,0),n.rectArea[m]=J,m++}else if(U.isPointLight){let J=t.get(U);if(J.color.copy(U.color).multiplyScalar(U.intensity),J.distance=U.distance,J.decay=U.decay,U.castShadow){let dt=U.shadow,G=e.get(U);G.shadowIntensity=dt.intensity,G.shadowBias=dt.bias,G.shadowNormalBias=dt.normalBias,G.shadowRadius=dt.radius,G.shadowMapSize=dt.mapSize,G.shadowCameraNear=dt.camera.near,G.shadowCameraFar=dt.camera.far,n.pointShadow[g]=G,n.pointShadowMap[g]=at,n.pointShadowMatrix[g]=U.shadow.matrix,_++}n.point[g]=J,g++}else if(U.isHemisphereLight){let J=t.get(U);J.skyColor.copy(U.color).multiplyScalar(Z),J.groundColor.copy(U.groundColor).multiplyScalar(Z),n.hemi[d]=J,d++}}m>0&&(i.has("OES_texture_float_linear")===!0?(n.rectAreaLTC1=Ht.LTC_FLOAT_1,n.rectAreaLTC2=Ht.LTC_FLOAT_2):(n.rectAreaLTC1=Ht.LTC_HALF_1,n.rectAreaLTC2=Ht.LTC_HALF_2)),n.ambient[0]=h,n.ambient[1]=u,n.ambient[2]=f;let L=n.hash;(L.directionalLength!==p||L.pointLength!==g||L.spotLength!==y||L.rectAreaLength!==m||L.hemiLength!==d||L.numDirectionalShadows!==R||L.numPointShadows!==_||L.numSpotShadows!==M||L.numSpotMaps!==C||L.numLightProbes!==w)&&(n.directional.length=p,n.spot.length=y,n.rectArea.length=m,n.point.length=g,n.hemi.length=d,n.directionalShadow.length=R,n.directionalShadowMap.length=R,n.pointShadow.length=_,n.pointShadowMap.length=_,n.spotShadow.length=M,n.spotShadowMap.length=M,n.directionalShadowMatrix.length=R,n.pointShadowMatrix.length=_,n.spotLightMatrix.length=M+C-A,n.spotLightMap.length=C,n.numSpotLightShadowsWithMaps=A,n.numLightProbes=w,L.directionalLength=p,L.pointLength=g,L.spotLength=y,L.rectAreaLength=m,L.hemiLength=d,L.numDirectionalShadows=R,L.numPointShadows=_,L.numSpotShadows=M,L.numSpotMaps=C,L.numLightProbes=w,n.version=b3++)}function l(c,h){let u=0,f=0,p=0,g=0,y=0,m=h.matrixWorldInverse;for(let d=0,R=c.length;d<R;d++){let _=c[d];if(_.isDirectionalLight){let M=n.directional[u];M.direction.setFromMatrixPosition(_.matrixWorld),s.setFromMatrixPosition(_.target.matrixWorld),M.direction.sub(s),M.direction.transformDirection(m),u++}else if(_.isSpotLight){let M=n.spot[p];M.position.setFromMatrixPosition(_.matrixWorld),M.position.applyMatrix4(m),M.direction.setFromMatrixPosition(_.matrixWorld),s.setFromMatrixPosition(_.target.matrixWorld),M.direction.sub(s),M.direction.transformDirection(m),p++}else if(_.isRectAreaLight){let M=n.rectArea[g];M.position.setFromMatrixPosition(_.matrixWorld),M.position.applyMatrix4(m),o.identity(),r.copy(_.matrixWorld),r.premultiply(m),o.extractRotation(r),M.halfWidth.set(_.width*.5,0,0),M.halfHeight.set(0,_.height*.5,0),M.halfWidth.applyMatrix4(o),M.halfHeight.applyMatrix4(o),g++}else if(_.isPointLight){let M=n.point[f];M.position.setFromMatrixPosition(_.matrixWorld),M.position.applyMatrix4(m),f++}else if(_.isHemisphereLight){let M=n.hemi[y];M.direction.setFromMatrixPosition(_.matrixWorld),M.direction.transformDirection(m),y++}}}return{setup:a,setupView:l,state:n}}function Cp(i){let t=new E3(i),e=[],n=[];function s(h){c.camera=h,e.length=0,n.length=0}function r(h){e.push(h)}function o(h){n.push(h)}function a(){t.setup(e)}function l(h){t.setupView(e,h)}let c={lightsArray:e,shadowsArray:n,camera:null,lights:t,transmissionRenderTarget:{}};return{init:s,state:c,setupLights:a,setupLightsView:l,pushLight:r,pushShadow:o}}function w3(i){let t=new WeakMap;function e(s,r=0){let o=t.get(s),a;return o===void 0?(a=new Cp(i),t.set(s,[a])):r>=o.length?(a=new Cp(i),o.push(a)):a=o[r],a}function n(){t=new WeakMap}return{get:e,dispose:n}}var T3=`void main() {
	gl_Position = vec4( position, 1.0 );
}`,A3=`uniform sampler2D shadow_pass;
uniform vec2 resolution;
uniform float radius;
#include <packing>
void main() {
	const float samples = float( VSM_SAMPLES );
	float mean = 0.0;
	float squared_mean = 0.0;
	float uvStride = samples <= 1.0 ? 0.0 : 2.0 / ( samples - 1.0 );
	float uvStart = samples <= 1.0 ? 0.0 : - 1.0;
	for ( float i = 0.0; i < samples; i ++ ) {
		float uvOffset = uvStart + i * uvStride;
		#ifdef HORIZONTAL_PASS
			vec2 distribution = unpackRGBATo2Half( texture2D( shadow_pass, ( gl_FragCoord.xy + vec2( uvOffset, 0.0 ) * radius ) / resolution ) );
			mean += distribution.x;
			squared_mean += distribution.y * distribution.y + distribution.x * distribution.x;
		#else
			float depth = unpackRGBAToDepth( texture2D( shadow_pass, ( gl_FragCoord.xy + vec2( 0.0, uvOffset ) * radius ) / resolution ) );
			mean += depth;
			squared_mean += depth * depth;
		#endif
	}
	mean = mean / samples;
	squared_mean = squared_mean / samples;
	float std_dev = sqrt( squared_mean - mean * mean );
	gl_FragColor = pack2HalfToRGBA( vec2( mean, std_dev ) );
}`;function R3(i,t,e){let n=new ko,s=new gt,r=new gt,o=new Ne,a=new Ec({depthPacking:Vd}),l=new wc,c={},h=e.maxTextureSize,u={[As]:On,[On]:As,[li]:li},f=new Rn({defines:{VSM_SAMPLES:8},uniforms:{shadow_pass:{value:null},resolution:{value:new gt},radius:{value:4}},vertexShader:T3,fragmentShader:A3}),p=f.clone();p.defines.HORIZONTAL_PASS=1;let g=new nn;g.setAttribute("position",new an(new Float32Array([-1,-1,.5,3,-1,.5,-1,3,.5]),3));let y=new Yt(g,f),m=this;this.enabled=!1,this.autoUpdate=!0,this.needsUpdate=!1,this.type=ou;let d=this.type;this.render=function(A,w,L){if(m.enabled===!1||m.autoUpdate===!1&&m.needsUpdate===!1||A.length===0)return;let v=i.getRenderTarget(),x=i.getActiveCubeFace(),U=i.getActiveMipmapLevel(),z=i.state;z.setBlending(Is),z.buffers.color.setClear(1,1,1,1),z.buffers.depth.setTest(!0),z.setScissorTest(!1);let Z=d!==rs&&this.type===rs,$=d===rs&&this.type!==rs;for(let at=0,J=A.length;at<J;at++){let dt=A[at],G=dt.shadow;if(G===void 0){console.warn("THREE.WebGLShadowMap:",dt,"has no shadow.");continue}if(G.autoUpdate===!1&&G.needsUpdate===!1)continue;s.copy(G.mapSize);let _t=G.getFrameExtents();if(s.multiply(_t),r.copy(G.mapSize),(s.x>h||s.y>h)&&(s.x>h&&(r.x=Math.floor(h/_t.x),s.x=r.x*_t.x,G.mapSize.x=r.x),s.y>h&&(r.y=Math.floor(h/_t.y),s.y=r.y*_t.y,G.mapSize.y=r.y)),G.map===null||Z===!0||$===!0){let Rt=this.type!==rs?{minFilter:si,magFilter:si}:{};G.map!==null&&G.map.dispose(),G.map=new wi(s.x,s.y,Rt),G.map.texture.name=dt.name+".shadowMap",G.camera.updateProjectionMatrix()}i.setRenderTarget(G.map),i.clear();let Tt=G.getViewportCount();for(let Rt=0;Rt<Tt;Rt++){let Zt=G.getViewport(Rt);o.set(r.x*Zt.x,r.y*Zt.y,r.x*Zt.z,r.y*Zt.w),z.viewport(o),G.updateMatrices(dt,Rt),n=G.getFrustum(),M(w,L,G.camera,dt,this.type)}G.isPointLightShadow!==!0&&this.type===rs&&R(G,L),G.needsUpdate=!1}d=this.type,m.needsUpdate=!1,i.setRenderTarget(v,x,U)};function R(A,w){let L=t.update(y);f.defines.VSM_SAMPLES!==A.blurSamples&&(f.defines.VSM_SAMPLES=A.blurSamples,p.defines.VSM_SAMPLES=A.blurSamples,f.needsUpdate=!0,p.needsUpdate=!0),A.mapPass===null&&(A.mapPass=new wi(s.x,s.y)),f.uniforms.shadow_pass.value=A.map.texture,f.uniforms.resolution.value=A.mapSize,f.uniforms.radius.value=A.radius,i.setRenderTarget(A.mapPass),i.clear(),i.renderBufferDirect(w,null,L,f,y,null),p.uniforms.shadow_pass.value=A.mapPass.texture,p.uniforms.resolution.value=A.mapSize,p.uniforms.radius.value=A.radius,i.setRenderTarget(A.map),i.clear(),i.renderBufferDirect(w,null,L,p,y,null)}function _(A,w,L,v){let x=null,U=L.isPointLight===!0?A.customDistanceMaterial:A.customDepthMaterial;if(U!==void 0)x=U;else if(x=L.isPointLight===!0?l:a,i.localClippingEnabled&&w.clipShadows===!0&&Array.isArray(w.clippingPlanes)&&w.clippingPlanes.length!==0||w.displacementMap&&w.displacementScale!==0||w.alphaMap&&w.alphaTest>0||w.map&&w.alphaTest>0){let z=x.uuid,Z=w.uuid,$=c[z];$===void 0&&($={},c[z]=$);let at=$[Z];at===void 0&&(at=x.clone(),$[Z]=at,w.addEventListener("dispose",C)),x=at}if(x.visible=w.visible,x.wireframe=w.wireframe,v===rs?x.side=w.shadowSide!==null?w.shadowSide:w.side:x.side=w.shadowSide!==null?w.shadowSide:u[w.side],x.alphaMap=w.alphaMap,x.alphaTest=w.alphaTest,x.map=w.map,x.clipShadows=w.clipShadows,x.clippingPlanes=w.clippingPlanes,x.clipIntersection=w.clipIntersection,x.displacementMap=w.displacementMap,x.displacementScale=w.displacementScale,x.displacementBias=w.displacementBias,x.wireframeLinewidth=w.wireframeLinewidth,x.linewidth=w.linewidth,L.isPointLight===!0&&x.isMeshDistanceMaterial===!0){let z=i.properties.get(x);z.light=L}return x}function M(A,w,L,v,x){if(A.visible===!1)return;if(A.layers.test(w.layers)&&(A.isMesh||A.isLine||A.isPoints)&&(A.castShadow||A.receiveShadow&&x===rs)&&(!A.frustumCulled||n.intersectsObject(A))){A.modelViewMatrix.multiplyMatrices(L.matrixWorldInverse,A.matrixWorld);let Z=t.update(A),$=A.material;if(Array.isArray($)){let at=Z.groups;for(let J=0,dt=at.length;J<dt;J++){let G=at[J],_t=$[G.materialIndex];if(_t&&_t.visible){let Tt=_(A,_t,v,x);A.onBeforeShadow(i,A,w,L,Z,Tt,G),i.renderBufferDirect(L,null,Z,Tt,A,G),A.onAfterShadow(i,A,w,L,Z,Tt,G)}}}else if($.visible){let at=_(A,$,v,x);A.onBeforeShadow(i,A,w,L,Z,at,null),i.renderBufferDirect(L,null,Z,at,A,null),A.onAfterShadow(i,A,w,L,Z,at,null)}}let z=A.children;for(let Z=0,$=z.length;Z<$;Z++)M(z[Z],w,L,v,x)}function C(A){A.target.removeEventListener("dispose",C);for(let L in c){let v=c[L],x=A.target.uuid;x in v&&(v[x].dispose(),delete v[x])}}}var C3={[Fc]:Oc,[Bc]:zc,[kc]:Vc,[Nr]:Hc,[Oc]:Fc,[zc]:Bc,[Vc]:kc,[Hc]:Nr};function P3(i,t){function e(){let j=!1,Ft=new Ne,K=null,bt=new Ne(0,0,0,0);return{setMask:function(Dt){K!==Dt&&!j&&(i.colorMask(Dt,Dt,Dt,Dt),K=Dt)},setLocked:function(Dt){j=Dt},setClear:function(Dt,Nt,de,We,hn){hn===!0&&(Dt*=We,Nt*=We,de*=We),Ft.set(Dt,Nt,de,We),bt.equals(Ft)===!1&&(i.clearColor(Dt,Nt,de,We),bt.copy(Ft))},reset:function(){j=!1,K=null,bt.set(-1,0,0,0)}}}function n(){let j=!1,Ft=!1,K=null,bt=null,Dt=null;return{setReversed:function(Nt){if(Ft!==Nt){let de=t.get("EXT_clip_control");Ft?de.clipControlEXT(de.LOWER_LEFT_EXT,de.ZERO_TO_ONE_EXT):de.clipControlEXT(de.LOWER_LEFT_EXT,de.NEGATIVE_ONE_TO_ONE_EXT);let We=Dt;Dt=null,this.setClear(We)}Ft=Nt},getReversed:function(){return Ft},setTest:function(Nt){Nt?T(i.DEPTH_TEST):lt(i.DEPTH_TEST)},setMask:function(Nt){K!==Nt&&!j&&(i.depthMask(Nt),K=Nt)},setFunc:function(Nt){if(Ft&&(Nt=C3[Nt]),bt!==Nt){switch(Nt){case Fc:i.depthFunc(i.NEVER);break;case Oc:i.depthFunc(i.ALWAYS);break;case Bc:i.depthFunc(i.LESS);break;case Nr:i.depthFunc(i.LEQUAL);break;case kc:i.depthFunc(i.EQUAL);break;case Hc:i.depthFunc(i.GEQUAL);break;case zc:i.depthFunc(i.GREATER);break;case Vc:i.depthFunc(i.NOTEQUAL);break;default:i.depthFunc(i.LEQUAL)}bt=Nt}},setLocked:function(Nt){j=Nt},setClear:function(Nt){Dt!==Nt&&(Ft&&(Nt=1-Nt),i.clearDepth(Nt),Dt=Nt)},reset:function(){j=!1,K=null,bt=null,Dt=null,Ft=!1}}}function s(){let j=!1,Ft=null,K=null,bt=null,Dt=null,Nt=null,de=null,We=null,hn=null;return{setTest:function(Ie){j||(Ie?T(i.STENCIL_TEST):lt(i.STENCIL_TEST))},setMask:function(Ie){Ft!==Ie&&!j&&(i.stencilMask(Ie),Ft=Ie)},setFunc:function(Ie,Wn,ni){(K!==Ie||bt!==Wn||Dt!==ni)&&(i.stencilFunc(Ie,Wn,ni),K=Ie,bt=Wn,Dt=ni)},setOp:function(Ie,Wn,ni){(Nt!==Ie||de!==Wn||We!==ni)&&(i.stencilOp(Ie,Wn,ni),Nt=Ie,de=Wn,We=ni)},setLocked:function(Ie){j=Ie},setClear:function(Ie){hn!==Ie&&(i.clearStencil(Ie),hn=Ie)},reset:function(){j=!1,Ft=null,K=null,bt=null,Dt=null,Nt=null,de=null,We=null,hn=null}}}let r=new e,o=new n,a=new s,l=new WeakMap,c=new WeakMap,h={},u={},f=new WeakMap,p=[],g=null,y=!1,m=null,d=null,R=null,_=null,M=null,C=null,A=null,w=new ce(0,0,0),L=0,v=!1,x=null,U=null,z=null,Z=null,$=null,at=i.getParameter(i.MAX_COMBINED_TEXTURE_IMAGE_UNITS),J=!1,dt=0,G=i.getParameter(i.VERSION);G.indexOf("WebGL")!==-1?(dt=parseFloat(/^WebGL (\d)/.exec(G)[1]),J=dt>=1):G.indexOf("OpenGL ES")!==-1&&(dt=parseFloat(/^OpenGL ES (\d)/.exec(G)[1]),J=dt>=2);let _t=null,Tt={},Rt=i.getParameter(i.SCISSOR_BOX),Zt=i.getParameter(i.VIEWPORT),se=new Ne().fromArray(Rt),k=new Ne().fromArray(Zt);function B(j,Ft,K,bt){let Dt=new Uint8Array(4),Nt=i.createTexture();i.bindTexture(j,Nt),i.texParameteri(j,i.TEXTURE_MIN_FILTER,i.NEAREST),i.texParameteri(j,i.TEXTURE_MAG_FILTER,i.NEAREST);for(let de=0;de<K;de++)j===i.TEXTURE_3D||j===i.TEXTURE_2D_ARRAY?i.texImage3D(Ft,0,i.RGBA,1,1,bt,0,i.RGBA,i.UNSIGNED_BYTE,Dt):i.texImage2D(Ft+de,0,i.RGBA,1,1,0,i.RGBA,i.UNSIGNED_BYTE,Dt);return Nt}let N={};N[i.TEXTURE_2D]=B(i.TEXTURE_2D,i.TEXTURE_2D,1),N[i.TEXTURE_CUBE_MAP]=B(i.TEXTURE_CUBE_MAP,i.TEXTURE_CUBE_MAP_POSITIVE_X,6),N[i.TEXTURE_2D_ARRAY]=B(i.TEXTURE_2D_ARRAY,i.TEXTURE_2D_ARRAY,1,1),N[i.TEXTURE_3D]=B(i.TEXTURE_3D,i.TEXTURE_3D,1,1),r.setClear(0,0,0,1),o.setClear(1),a.setClear(0),T(i.DEPTH_TEST),o.setFunc(Nr),q(!1),nt(ru),T(i.CULL_FACE),b(Is);function T(j){h[j]!==!0&&(i.enable(j),h[j]=!0)}function lt(j){h[j]!==!1&&(i.disable(j),h[j]=!1)}function tt(j,Ft){return u[j]!==Ft?(i.bindFramebuffer(j,Ft),u[j]=Ft,j===i.DRAW_FRAMEBUFFER&&(u[i.FRAMEBUFFER]=Ft),j===i.FRAMEBUFFER&&(u[i.DRAW_FRAMEBUFFER]=Ft),!0):!1}function H(j,Ft){let K=p,bt=!1;if(j){K=f.get(Ft),K===void 0&&(K=[],f.set(Ft,K));let Dt=j.textures;if(K.length!==Dt.length||K[0]!==i.COLOR_ATTACHMENT0){for(let Nt=0,de=Dt.length;Nt<de;Nt++)K[Nt]=i.COLOR_ATTACHMENT0+Nt;K.length=Dt.length,bt=!0}}else K[0]!==i.BACK&&(K[0]=i.BACK,bt=!0);bt&&i.drawBuffers(K)}function st(j){return g!==j?(i.useProgram(j),g=j,!0):!1}let W={[er]:i.FUNC_ADD,[pd]:i.FUNC_SUBTRACT,[md]:i.FUNC_REVERSE_SUBTRACT};W[gd]=i.MIN,W[yd]=i.MAX;let V={[vd]:i.ZERO,[_d]:i.ONE,[xd]:i.SRC_COLOR,[cc]:i.SRC_ALPHA,[Td]:i.SRC_ALPHA_SATURATE,[Ed]:i.DST_COLOR,[bd]:i.DST_ALPHA,[Md]:i.ONE_MINUS_SRC_COLOR,[hc]:i.ONE_MINUS_SRC_ALPHA,[wd]:i.ONE_MINUS_DST_COLOR,[Sd]:i.ONE_MINUS_DST_ALPHA,[Ad]:i.CONSTANT_COLOR,[Rd]:i.ONE_MINUS_CONSTANT_COLOR,[Cd]:i.CONSTANT_ALPHA,[Pd]:i.ONE_MINUS_CONSTANT_ALPHA};function b(j,Ft,K,bt,Dt,Nt,de,We,hn,Ie){if(j===Is){y===!0&&(lt(i.BLEND),y=!1);return}if(y===!1&&(T(i.BLEND),y=!0),j!==dd){if(j!==m||Ie!==v){if((d!==er||M!==er)&&(i.blendEquation(i.FUNC_ADD),d=er,M=er),Ie)switch(j){case Rs:i.blendFuncSeparate(i.ONE,i.ONE_MINUS_SRC_ALPHA,i.ONE,i.ONE_MINUS_SRC_ALPHA);break;case Qr:i.blendFunc(i.ONE,i.ONE);break;case au:i.blendFuncSeparate(i.ZERO,i.ONE_MINUS_SRC_COLOR,i.ZERO,i.ONE);break;case lu:i.blendFuncSeparate(i.ZERO,i.SRC_COLOR,i.ZERO,i.SRC_ALPHA);break;default:console.error("THREE.WebGLState: Invalid blending: ",j);break}else switch(j){case Rs:i.blendFuncSeparate(i.SRC_ALPHA,i.ONE_MINUS_SRC_ALPHA,i.ONE,i.ONE_MINUS_SRC_ALPHA);break;case Qr:i.blendFunc(i.SRC_ALPHA,i.ONE);break;case au:i.blendFuncSeparate(i.ZERO,i.ONE_MINUS_SRC_COLOR,i.ZERO,i.ONE);break;case lu:i.blendFunc(i.ZERO,i.SRC_COLOR);break;default:console.error("THREE.WebGLState: Invalid blending: ",j);break}R=null,_=null,C=null,A=null,w.set(0,0,0),L=0,m=j,v=Ie}return}Dt=Dt||Ft,Nt=Nt||K,de=de||bt,(Ft!==d||Dt!==M)&&(i.blendEquationSeparate(W[Ft],W[Dt]),d=Ft,M=Dt),(K!==R||bt!==_||Nt!==C||de!==A)&&(i.blendFuncSeparate(V[K],V[bt],V[Nt],V[de]),R=K,_=bt,C=Nt,A=de),(We.equals(w)===!1||hn!==L)&&(i.blendColor(We.r,We.g,We.b,hn),w.copy(We),L=hn),m=j,v=!1}function et(j,Ft){j.side===li?lt(i.CULL_FACE):T(i.CULL_FACE);let K=j.side===On;Ft&&(K=!K),q(K),j.blending===Rs&&j.transparent===!1?b(Is):b(j.blending,j.blendEquation,j.blendSrc,j.blendDst,j.blendEquationAlpha,j.blendSrcAlpha,j.blendDstAlpha,j.blendColor,j.blendAlpha,j.premultipliedAlpha),o.setFunc(j.depthFunc),o.setTest(j.depthTest),o.setMask(j.depthWrite),r.setMask(j.colorWrite);let bt=j.stencilWrite;a.setTest(bt),bt&&(a.setMask(j.stencilWriteMask),a.setFunc(j.stencilFunc,j.stencilRef,j.stencilFuncMask),a.setOp(j.stencilFail,j.stencilZFail,j.stencilZPass)),O(j.polygonOffset,j.polygonOffsetFactor,j.polygonOffsetUnits),j.alphaToCoverage===!0?T(i.SAMPLE_ALPHA_TO_COVERAGE):lt(i.SAMPLE_ALPHA_TO_COVERAGE)}function q(j){x!==j&&(j?i.frontFace(i.CW):i.frontFace(i.CCW),x=j)}function nt(j){j!==hd?(T(i.CULL_FACE),j!==U&&(j===ru?i.cullFace(i.BACK):j===ud?i.cullFace(i.FRONT):i.cullFace(i.FRONT_AND_BACK))):lt(i.CULL_FACE),U=j}function F(j){j!==z&&(J&&i.lineWidth(j),z=j)}function O(j,Ft,K){j?(T(i.POLYGON_OFFSET_FILL),(Z!==Ft||$!==K)&&(i.polygonOffset(Ft,K),Z=Ft,$=K)):lt(i.POLYGON_OFFSET_FILL)}function ht(j){j?T(i.SCISSOR_TEST):lt(i.SCISSOR_TEST)}function P(j){j===void 0&&(j=i.TEXTURE0+at-1),_t!==j&&(i.activeTexture(j),_t=j)}function E(j,Ft,K){K===void 0&&(_t===null?K=i.TEXTURE0+at-1:K=_t);let bt=Tt[K];bt===void 0&&(bt={type:void 0,texture:void 0},Tt[K]=bt),(bt.type!==j||bt.texture!==Ft)&&(_t!==K&&(i.activeTexture(K),_t=K),i.bindTexture(j,Ft||N[j]),bt.type=j,bt.texture=Ft)}function ot(){let j=Tt[_t];j!==void 0&&j.type!==void 0&&(i.bindTexture(j.type,null),j.type=void 0,j.texture=void 0)}function pt(){try{i.compressedTexImage2D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function vt(){try{i.compressedTexImage3D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function mt(){try{i.texSubImage2D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function Bt(){try{i.texSubImage3D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function Pt(){try{i.compressedTexSubImage2D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function Xt(){try{i.compressedTexSubImage3D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function le(){try{i.texStorage2D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function Ct(){try{i.texStorage3D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function Vt(){try{i.texImage2D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function ee(){try{i.texImage3D(...arguments)}catch(j){console.error("THREE.WebGLState:",j)}}function kt(j){se.equals(j)===!1&&(i.scissor(j.x,j.y,j.z,j.w),se.copy(j))}function Lt(j){k.equals(j)===!1&&(i.viewport(j.x,j.y,j.z,j.w),k.copy(j))}function Kt(j,Ft){let K=c.get(Ft);K===void 0&&(K=new WeakMap,c.set(Ft,K));let bt=K.get(j);bt===void 0&&(bt=i.getUniformBlockIndex(Ft,j.name),K.set(j,bt))}function me(j,Ft){let bt=c.get(Ft).get(j);l.get(Ft)!==bt&&(i.uniformBlockBinding(Ft,bt,j.__bindingPointIndex),l.set(Ft,bt))}function ke(){i.disable(i.BLEND),i.disable(i.CULL_FACE),i.disable(i.DEPTH_TEST),i.disable(i.POLYGON_OFFSET_FILL),i.disable(i.SCISSOR_TEST),i.disable(i.STENCIL_TEST),i.disable(i.SAMPLE_ALPHA_TO_COVERAGE),i.blendEquation(i.FUNC_ADD),i.blendFunc(i.ONE,i.ZERO),i.blendFuncSeparate(i.ONE,i.ZERO,i.ONE,i.ZERO),i.blendColor(0,0,0,0),i.colorMask(!0,!0,!0,!0),i.clearColor(0,0,0,0),i.depthMask(!0),i.depthFunc(i.LESS),o.setReversed(!1),i.clearDepth(1),i.stencilMask(4294967295),i.stencilFunc(i.ALWAYS,0,4294967295),i.stencilOp(i.KEEP,i.KEEP,i.KEEP),i.clearStencil(0),i.cullFace(i.BACK),i.frontFace(i.CCW),i.polygonOffset(0,0),i.activeTexture(i.TEXTURE0),i.bindFramebuffer(i.FRAMEBUFFER,null),i.bindFramebuffer(i.DRAW_FRAMEBUFFER,null),i.bindFramebuffer(i.READ_FRAMEBUFFER,null),i.useProgram(null),i.lineWidth(1),i.scissor(0,0,i.canvas.width,i.canvas.height),i.viewport(0,0,i.canvas.width,i.canvas.height),h={},_t=null,Tt={},u={},f=new WeakMap,p=[],g=null,y=!1,m=null,d=null,R=null,_=null,M=null,C=null,A=null,w=new ce(0,0,0),L=0,v=!1,x=null,U=null,z=null,Z=null,$=null,se.set(0,0,i.canvas.width,i.canvas.height),k.set(0,0,i.canvas.width,i.canvas.height),r.reset(),o.reset(),a.reset()}return{buffers:{color:r,depth:o,stencil:a},enable:T,disable:lt,bindFramebuffer:tt,drawBuffers:H,useProgram:st,setBlending:b,setMaterial:et,setFlipSided:q,setCullFace:nt,setLineWidth:F,setPolygonOffset:O,setScissorTest:ht,activeTexture:P,bindTexture:E,unbindTexture:ot,compressedTexImage2D:pt,compressedTexImage3D:vt,texImage2D:Vt,texImage3D:ee,updateUBOMapping:Kt,uniformBlockBinding:me,texStorage2D:le,texStorage3D:Ct,texSubImage2D:mt,texSubImage3D:Bt,compressedTexSubImage2D:Pt,compressedTexSubImage3D:Xt,scissor:kt,viewport:Lt,reset:ke}}function I3(i,t,e,n,s,r,o){let a=t.has("WEBGL_multisampled_render_to_texture")?t.get("WEBGL_multisampled_render_to_texture"):null,l=typeof navigator>"u"?!1:/OculusBrowser/g.test(navigator.userAgent),c=new gt,h=new WeakMap,u,f=new WeakMap,p=!1;try{p=typeof OffscreenCanvas<"u"&&new OffscreenCanvas(1,1).getContext("2d")!==null}catch{}function g(P,E){return p?new OffscreenCanvas(P,E):Ia("canvas")}function y(P,E,ot){let pt=1,vt=ht(P);if((vt.width>ot||vt.height>ot)&&(pt=ot/Math.max(vt.width,vt.height)),pt<1)if(typeof HTMLImageElement<"u"&&P instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&P instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&P instanceof ImageBitmap||typeof VideoFrame<"u"&&P instanceof VideoFrame){let mt=Math.floor(pt*vt.width),Bt=Math.floor(pt*vt.height);u===void 0&&(u=g(mt,Bt));let Pt=E?g(mt,Bt):u;return Pt.width=mt,Pt.height=Bt,Pt.getContext("2d").drawImage(P,0,0,mt,Bt),console.warn("THREE.WebGLRenderer: Texture has been resized from ("+vt.width+"x"+vt.height+") to ("+mt+"x"+Bt+")."),Pt}else return"data"in P&&console.warn("THREE.WebGLRenderer: Image in DataTexture is too big ("+vt.width+"x"+vt.height+")."),P;return P}function m(P){return P.generateMipmaps}function d(P){i.generateMipmap(P)}function R(P){return P.isWebGLCubeRenderTarget?i.TEXTURE_CUBE_MAP:P.isWebGL3DRenderTarget?i.TEXTURE_3D:P.isWebGLArrayRenderTarget||P.isCompressedArrayTexture?i.TEXTURE_2D_ARRAY:i.TEXTURE_2D}function _(P,E,ot,pt,vt=!1){if(P!==null){if(i[P]!==void 0)return i[P];console.warn("THREE.WebGLRenderer: Attempt to use non-existing WebGL internal format '"+P+"'")}let mt=E;if(E===i.RED&&(ot===i.FLOAT&&(mt=i.R32F),ot===i.HALF_FLOAT&&(mt=i.R16F),ot===i.UNSIGNED_BYTE&&(mt=i.R8)),E===i.RED_INTEGER&&(ot===i.UNSIGNED_BYTE&&(mt=i.R8UI),ot===i.UNSIGNED_SHORT&&(mt=i.R16UI),ot===i.UNSIGNED_INT&&(mt=i.R32UI),ot===i.BYTE&&(mt=i.R8I),ot===i.SHORT&&(mt=i.R16I),ot===i.INT&&(mt=i.R32I)),E===i.RG&&(ot===i.FLOAT&&(mt=i.RG32F),ot===i.HALF_FLOAT&&(mt=i.RG16F),ot===i.UNSIGNED_BYTE&&(mt=i.RG8)),E===i.RG_INTEGER&&(ot===i.UNSIGNED_BYTE&&(mt=i.RG8UI),ot===i.UNSIGNED_SHORT&&(mt=i.RG16UI),ot===i.UNSIGNED_INT&&(mt=i.RG32UI),ot===i.BYTE&&(mt=i.RG8I),ot===i.SHORT&&(mt=i.RG16I),ot===i.INT&&(mt=i.RG32I)),E===i.RGB_INTEGER&&(ot===i.UNSIGNED_BYTE&&(mt=i.RGB8UI),ot===i.UNSIGNED_SHORT&&(mt=i.RGB16UI),ot===i.UNSIGNED_INT&&(mt=i.RGB32UI),ot===i.BYTE&&(mt=i.RGB8I),ot===i.SHORT&&(mt=i.RGB16I),ot===i.INT&&(mt=i.RGB32I)),E===i.RGBA_INTEGER&&(ot===i.UNSIGNED_BYTE&&(mt=i.RGBA8UI),ot===i.UNSIGNED_SHORT&&(mt=i.RGBA16UI),ot===i.UNSIGNED_INT&&(mt=i.RGBA32UI),ot===i.BYTE&&(mt=i.RGBA8I),ot===i.SHORT&&(mt=i.RGBA16I),ot===i.INT&&(mt=i.RGBA32I)),E===i.RGB&&ot===i.UNSIGNED_INT_5_9_9_9_REV&&(mt=i.RGB9_E5),E===i.RGBA){let Bt=vt?Ca:De.getTransfer(pt);ot===i.FLOAT&&(mt=i.RGBA32F),ot===i.HALF_FLOAT&&(mt=i.RGBA16F),ot===i.UNSIGNED_BYTE&&(mt=Bt===Ve?i.SRGB8_ALPHA8:i.RGBA8),ot===i.UNSIGNED_SHORT_4_4_4_4&&(mt=i.RGBA4),ot===i.UNSIGNED_SHORT_5_5_5_1&&(mt=i.RGB5_A1)}return(mt===i.R16F||mt===i.R32F||mt===i.RG16F||mt===i.RG32F||mt===i.RGBA16F||mt===i.RGBA32F)&&t.get("EXT_color_buffer_float"),mt}function M(P,E){let ot;return P?E===null||E===ar||E===Xr?ot=i.DEPTH24_STENCIL8:E===Gi?ot=i.DEPTH32F_STENCIL8:E===Go&&(ot=i.DEPTH24_STENCIL8,console.warn("DepthTexture: 16 bit depth attachment is not supported with stencil. Using 24-bit attachment.")):E===null||E===ar||E===Xr?ot=i.DEPTH_COMPONENT24:E===Gi?ot=i.DEPTH_COMPONENT32F:E===Go&&(ot=i.DEPTH_COMPONENT16),ot}function C(P,E){return m(P)===!0||P.isFramebufferTexture&&P.minFilter!==si&&P.minFilter!==zi?Math.log2(Math.max(E.width,E.height))+1:P.mipmaps!==void 0&&P.mipmaps.length>0?P.mipmaps.length:P.isCompressedTexture&&Array.isArray(P.image)?E.mipmaps.length:1}function A(P){let E=P.target;E.removeEventListener("dispose",A),L(E),E.isVideoTexture&&h.delete(E)}function w(P){let E=P.target;E.removeEventListener("dispose",w),x(E)}function L(P){let E=n.get(P);if(E.__webglInit===void 0)return;let ot=P.source,pt=f.get(ot);if(pt){let vt=pt[E.__cacheKey];vt.usedTimes--,vt.usedTimes===0&&v(P),Object.keys(pt).length===0&&f.delete(ot)}n.remove(P)}function v(P){let E=n.get(P);i.deleteTexture(E.__webglTexture);let ot=P.source,pt=f.get(ot);delete pt[E.__cacheKey],o.memory.textures--}function x(P){let E=n.get(P);if(P.depthTexture&&(P.depthTexture.dispose(),n.remove(P.depthTexture)),P.isWebGLCubeRenderTarget)for(let pt=0;pt<6;pt++){if(Array.isArray(E.__webglFramebuffer[pt]))for(let vt=0;vt<E.__webglFramebuffer[pt].length;vt++)i.deleteFramebuffer(E.__webglFramebuffer[pt][vt]);else i.deleteFramebuffer(E.__webglFramebuffer[pt]);E.__webglDepthbuffer&&i.deleteRenderbuffer(E.__webglDepthbuffer[pt])}else{if(Array.isArray(E.__webglFramebuffer))for(let pt=0;pt<E.__webglFramebuffer.length;pt++)i.deleteFramebuffer(E.__webglFramebuffer[pt]);else i.deleteFramebuffer(E.__webglFramebuffer);if(E.__webglDepthbuffer&&i.deleteRenderbuffer(E.__webglDepthbuffer),E.__webglMultisampledFramebuffer&&i.deleteFramebuffer(E.__webglMultisampledFramebuffer),E.__webglColorRenderbuffer)for(let pt=0;pt<E.__webglColorRenderbuffer.length;pt++)E.__webglColorRenderbuffer[pt]&&i.deleteRenderbuffer(E.__webglColorRenderbuffer[pt]);E.__webglDepthRenderbuffer&&i.deleteRenderbuffer(E.__webglDepthRenderbuffer)}let ot=P.textures;for(let pt=0,vt=ot.length;pt<vt;pt++){let mt=n.get(ot[pt]);mt.__webglTexture&&(i.deleteTexture(mt.__webglTexture),o.memory.textures--),n.remove(ot[pt])}n.remove(P)}let U=0;function z(){U=0}function Z(){let P=U;return P>=s.maxTextures&&console.warn("THREE.WebGLTextures: Trying to use "+P+" texture units while this GPU supports only "+s.maxTextures),U+=1,P}function $(P){let E=[];return E.push(P.wrapS),E.push(P.wrapT),E.push(P.wrapR||0),E.push(P.magFilter),E.push(P.minFilter),E.push(P.anisotropy),E.push(P.internalFormat),E.push(P.format),E.push(P.type),E.push(P.generateMipmaps),E.push(P.premultiplyAlpha),E.push(P.flipY),E.push(P.unpackAlignment),E.push(P.colorSpace),E.join()}function at(P,E){let ot=n.get(P);if(P.isVideoTexture&&F(P),P.isRenderTargetTexture===!1&&P.version>0&&ot.__version!==P.version){let pt=P.image;if(pt===null)console.warn("THREE.WebGLRenderer: Texture marked for update but no image data found.");else if(pt.complete===!1)console.warn("THREE.WebGLRenderer: Texture marked for update but image is incomplete");else{k(ot,P,E);return}}e.bindTexture(i.TEXTURE_2D,ot.__webglTexture,i.TEXTURE0+E)}function J(P,E){let ot=n.get(P);if(P.version>0&&ot.__version!==P.version){k(ot,P,E);return}e.bindTexture(i.TEXTURE_2D_ARRAY,ot.__webglTexture,i.TEXTURE0+E)}function dt(P,E){let ot=n.get(P);if(P.version>0&&ot.__version!==P.version){k(ot,P,E);return}e.bindTexture(i.TEXTURE_3D,ot.__webglTexture,i.TEXTURE0+E)}function G(P,E){let ot=n.get(P);if(P.version>0&&ot.__version!==P.version){B(ot,P,E);return}e.bindTexture(i.TEXTURE_CUBE_MAP,ot.__webglTexture,i.TEXTURE0+E)}let _t={[Do]:i.REPEAT,[tr]:i.CLAMP_TO_EDGE,[uc]:i.MIRRORED_REPEAT},Tt={[si]:i.NEAREST,[Hd]:i.NEAREST_MIPMAP_NEAREST,[nl]:i.NEAREST_MIPMAP_LINEAR,[zi]:i.LINEAR,[Wc]:i.LINEAR_MIPMAP_NEAREST,[os]:i.LINEAR_MIPMAP_LINEAR},Rt={[Gd]:i.NEVER,[$d]:i.ALWAYS,[Wd]:i.LESS,[Mu]:i.LEQUAL,[Xd]:i.EQUAL,[Zd]:i.GEQUAL,[qd]:i.GREATER,[Yd]:i.NOTEQUAL};function Zt(P,E){if(E.type===Gi&&t.has("OES_texture_float_linear")===!1&&(E.magFilter===zi||E.magFilter===Wc||E.magFilter===nl||E.magFilter===os||E.minFilter===zi||E.minFilter===Wc||E.minFilter===nl||E.minFilter===os)&&console.warn("THREE.WebGLRenderer: Unable to use linear filtering with floating point textures. OES_texture_float_linear not supported on this device."),i.texParameteri(P,i.TEXTURE_WRAP_S,_t[E.wrapS]),i.texParameteri(P,i.TEXTURE_WRAP_T,_t[E.wrapT]),(P===i.TEXTURE_3D||P===i.TEXTURE_2D_ARRAY)&&i.texParameteri(P,i.TEXTURE_WRAP_R,_t[E.wrapR]),i.texParameteri(P,i.TEXTURE_MAG_FILTER,Tt[E.magFilter]),i.texParameteri(P,i.TEXTURE_MIN_FILTER,Tt[E.minFilter]),E.compareFunction&&(i.texParameteri(P,i.TEXTURE_COMPARE_MODE,i.COMPARE_REF_TO_TEXTURE),i.texParameteri(P,i.TEXTURE_COMPARE_FUNC,Rt[E.compareFunction])),t.has("EXT_texture_filter_anisotropic")===!0){if(E.magFilter===si||E.minFilter!==nl&&E.minFilter!==os||E.type===Gi&&t.has("OES_texture_float_linear")===!1)return;if(E.anisotropy>1||n.get(E).__currentAnisotropy){let ot=t.get("EXT_texture_filter_anisotropic");i.texParameterf(P,ot.TEXTURE_MAX_ANISOTROPY_EXT,Math.min(E.anisotropy,s.getMaxAnisotropy())),n.get(E).__currentAnisotropy=E.anisotropy}}}function se(P,E){let ot=!1;P.__webglInit===void 0&&(P.__webglInit=!0,E.addEventListener("dispose",A));let pt=E.source,vt=f.get(pt);vt===void 0&&(vt={},f.set(pt,vt));let mt=$(E);if(mt!==P.__cacheKey){vt[mt]===void 0&&(vt[mt]={texture:i.createTexture(),usedTimes:0},o.memory.textures++,ot=!0),vt[mt].usedTimes++;let Bt=vt[P.__cacheKey];Bt!==void 0&&(vt[P.__cacheKey].usedTimes--,Bt.usedTimes===0&&v(E)),P.__cacheKey=mt,P.__webglTexture=vt[mt].texture}return ot}function k(P,E,ot){let pt=i.TEXTURE_2D;(E.isDataArrayTexture||E.isCompressedArrayTexture)&&(pt=i.TEXTURE_2D_ARRAY),E.isData3DTexture&&(pt=i.TEXTURE_3D);let vt=se(P,E),mt=E.source;e.bindTexture(pt,P.__webglTexture,i.TEXTURE0+ot);let Bt=n.get(mt);if(mt.version!==Bt.__version||vt===!0){e.activeTexture(i.TEXTURE0+ot);let Pt=De.getPrimaries(De.workingColorSpace),Xt=E.colorSpace===Ls?null:De.getPrimaries(E.colorSpace),le=E.colorSpace===Ls||Pt===Xt?i.NONE:i.BROWSER_DEFAULT_WEBGL;i.pixelStorei(i.UNPACK_FLIP_Y_WEBGL,E.flipY),i.pixelStorei(i.UNPACK_PREMULTIPLY_ALPHA_WEBGL,E.premultiplyAlpha),i.pixelStorei(i.UNPACK_ALIGNMENT,E.unpackAlignment),i.pixelStorei(i.UNPACK_COLORSPACE_CONVERSION_WEBGL,le);let Ct=y(E.image,!1,s.maxTextureSize);Ct=O(E,Ct);let Vt=r.convert(E.format,E.colorSpace),ee=r.convert(E.type),kt=_(E.internalFormat,Vt,ee,E.colorSpace,E.isVideoTexture);Zt(pt,E);let Lt,Kt=E.mipmaps,me=E.isVideoTexture!==!0,ke=Bt.__version===void 0||vt===!0,j=mt.dataReady,Ft=C(E,Ct);if(E.isDepthTexture)kt=M(E.format===Ur,E.type),ke&&(me?e.texStorage2D(i.TEXTURE_2D,1,kt,Ct.width,Ct.height):e.texImage2D(i.TEXTURE_2D,0,kt,Ct.width,Ct.height,0,Vt,ee,null));else if(E.isDataTexture)if(Kt.length>0){me&&ke&&e.texStorage2D(i.TEXTURE_2D,Ft,kt,Kt[0].width,Kt[0].height);for(let K=0,bt=Kt.length;K<bt;K++)Lt=Kt[K],me?j&&e.texSubImage2D(i.TEXTURE_2D,K,0,0,Lt.width,Lt.height,Vt,ee,Lt.data):e.texImage2D(i.TEXTURE_2D,K,kt,Lt.width,Lt.height,0,Vt,ee,Lt.data);E.generateMipmaps=!1}else me?(ke&&e.texStorage2D(i.TEXTURE_2D,Ft,kt,Ct.width,Ct.height),j&&e.texSubImage2D(i.TEXTURE_2D,0,0,0,Ct.width,Ct.height,Vt,ee,Ct.data)):e.texImage2D(i.TEXTURE_2D,0,kt,Ct.width,Ct.height,0,Vt,ee,Ct.data);else if(E.isCompressedTexture)if(E.isCompressedArrayTexture){me&&ke&&e.texStorage3D(i.TEXTURE_2D_ARRAY,Ft,kt,Kt[0].width,Kt[0].height,Ct.depth);for(let K=0,bt=Kt.length;K<bt;K++)if(Lt=Kt[K],E.format!==Ai)if(Vt!==null)if(me){if(j)if(E.layerUpdates.size>0){let Dt=Pu(Lt.width,Lt.height,E.format,E.type);for(let Nt of E.layerUpdates){let de=Lt.data.subarray(Nt*Dt/Lt.data.BYTES_PER_ELEMENT,(Nt+1)*Dt/Lt.data.BYTES_PER_ELEMENT);e.compressedTexSubImage3D(i.TEXTURE_2D_ARRAY,K,0,0,Nt,Lt.width,Lt.height,1,Vt,de)}E.clearLayerUpdates()}else e.compressedTexSubImage3D(i.TEXTURE_2D_ARRAY,K,0,0,0,Lt.width,Lt.height,Ct.depth,Vt,Lt.data)}else e.compressedTexImage3D(i.TEXTURE_2D_ARRAY,K,kt,Lt.width,Lt.height,Ct.depth,0,Lt.data,0,0);else console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .uploadTexture()");else me?j&&e.texSubImage3D(i.TEXTURE_2D_ARRAY,K,0,0,0,Lt.width,Lt.height,Ct.depth,Vt,ee,Lt.data):e.texImage3D(i.TEXTURE_2D_ARRAY,K,kt,Lt.width,Lt.height,Ct.depth,0,Vt,ee,Lt.data)}else{me&&ke&&e.texStorage2D(i.TEXTURE_2D,Ft,kt,Kt[0].width,Kt[0].height);for(let K=0,bt=Kt.length;K<bt;K++)Lt=Kt[K],E.format!==Ai?Vt!==null?me?j&&e.compressedTexSubImage2D(i.TEXTURE_2D,K,0,0,Lt.width,Lt.height,Vt,Lt.data):e.compressedTexImage2D(i.TEXTURE_2D,K,kt,Lt.width,Lt.height,0,Lt.data):console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .uploadTexture()"):me?j&&e.texSubImage2D(i.TEXTURE_2D,K,0,0,Lt.width,Lt.height,Vt,ee,Lt.data):e.texImage2D(i.TEXTURE_2D,K,kt,Lt.width,Lt.height,0,Vt,ee,Lt.data)}else if(E.isDataArrayTexture)if(me){if(ke&&e.texStorage3D(i.TEXTURE_2D_ARRAY,Ft,kt,Ct.width,Ct.height,Ct.depth),j)if(E.layerUpdates.size>0){let K=Pu(Ct.width,Ct.height,E.format,E.type);for(let bt of E.layerUpdates){let Dt=Ct.data.subarray(bt*K/Ct.data.BYTES_PER_ELEMENT,(bt+1)*K/Ct.data.BYTES_PER_ELEMENT);e.texSubImage3D(i.TEXTURE_2D_ARRAY,0,0,0,bt,Ct.width,Ct.height,1,Vt,ee,Dt)}E.clearLayerUpdates()}else e.texSubImage3D(i.TEXTURE_2D_ARRAY,0,0,0,0,Ct.width,Ct.height,Ct.depth,Vt,ee,Ct.data)}else e.texImage3D(i.TEXTURE_2D_ARRAY,0,kt,Ct.width,Ct.height,Ct.depth,0,Vt,ee,Ct.data);else if(E.isData3DTexture)me?(ke&&e.texStorage3D(i.TEXTURE_3D,Ft,kt,Ct.width,Ct.height,Ct.depth),j&&e.texSubImage3D(i.TEXTURE_3D,0,0,0,0,Ct.width,Ct.height,Ct.depth,Vt,ee,Ct.data)):e.texImage3D(i.TEXTURE_3D,0,kt,Ct.width,Ct.height,Ct.depth,0,Vt,ee,Ct.data);else if(E.isFramebufferTexture){if(ke)if(me)e.texStorage2D(i.TEXTURE_2D,Ft,kt,Ct.width,Ct.height);else{let K=Ct.width,bt=Ct.height;for(let Dt=0;Dt<Ft;Dt++)e.texImage2D(i.TEXTURE_2D,Dt,kt,K,bt,0,Vt,ee,null),K>>=1,bt>>=1}}else if(Kt.length>0){if(me&&ke){let K=ht(Kt[0]);e.texStorage2D(i.TEXTURE_2D,Ft,kt,K.width,K.height)}for(let K=0,bt=Kt.length;K<bt;K++)Lt=Kt[K],me?j&&e.texSubImage2D(i.TEXTURE_2D,K,0,0,Vt,ee,Lt):e.texImage2D(i.TEXTURE_2D,K,kt,Vt,ee,Lt);E.generateMipmaps=!1}else if(me){if(ke){let K=ht(Ct);e.texStorage2D(i.TEXTURE_2D,Ft,kt,K.width,K.height)}j&&e.texSubImage2D(i.TEXTURE_2D,0,0,0,Vt,ee,Ct)}else e.texImage2D(i.TEXTURE_2D,0,kt,Vt,ee,Ct);m(E)&&d(pt),Bt.__version=mt.version,E.onUpdate&&E.onUpdate(E)}P.__version=E.version}function B(P,E,ot){if(E.image.length!==6)return;let pt=se(P,E),vt=E.source;e.bindTexture(i.TEXTURE_CUBE_MAP,P.__webglTexture,i.TEXTURE0+ot);let mt=n.get(vt);if(vt.version!==mt.__version||pt===!0){e.activeTexture(i.TEXTURE0+ot);let Bt=De.getPrimaries(De.workingColorSpace),Pt=E.colorSpace===Ls?null:De.getPrimaries(E.colorSpace),Xt=E.colorSpace===Ls||Bt===Pt?i.NONE:i.BROWSER_DEFAULT_WEBGL;i.pixelStorei(i.UNPACK_FLIP_Y_WEBGL,E.flipY),i.pixelStorei(i.UNPACK_PREMULTIPLY_ALPHA_WEBGL,E.premultiplyAlpha),i.pixelStorei(i.UNPACK_ALIGNMENT,E.unpackAlignment),i.pixelStorei(i.UNPACK_COLORSPACE_CONVERSION_WEBGL,Xt);let le=E.isCompressedTexture||E.image[0].isCompressedTexture,Ct=E.image[0]&&E.image[0].isDataTexture,Vt=[];for(let bt=0;bt<6;bt++)!le&&!Ct?Vt[bt]=y(E.image[bt],!0,s.maxCubemapSize):Vt[bt]=Ct?E.image[bt].image:E.image[bt],Vt[bt]=O(E,Vt[bt]);let ee=Vt[0],kt=r.convert(E.format,E.colorSpace),Lt=r.convert(E.type),Kt=_(E.internalFormat,kt,Lt,E.colorSpace),me=E.isVideoTexture!==!0,ke=mt.__version===void 0||pt===!0,j=vt.dataReady,Ft=C(E,ee);Zt(i.TEXTURE_CUBE_MAP,E);let K;if(le){me&&ke&&e.texStorage2D(i.TEXTURE_CUBE_MAP,Ft,Kt,ee.width,ee.height);for(let bt=0;bt<6;bt++){K=Vt[bt].mipmaps;for(let Dt=0;Dt<K.length;Dt++){let Nt=K[Dt];E.format!==Ai?kt!==null?me?j&&e.compressedTexSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt,0,0,Nt.width,Nt.height,kt,Nt.data):e.compressedTexImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt,Kt,Nt.width,Nt.height,0,Nt.data):console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .setTextureCube()"):me?j&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt,0,0,Nt.width,Nt.height,kt,Lt,Nt.data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt,Kt,Nt.width,Nt.height,0,kt,Lt,Nt.data)}}}else{if(K=E.mipmaps,me&&ke){K.length>0&&Ft++;let bt=ht(Vt[0]);e.texStorage2D(i.TEXTURE_CUBE_MAP,Ft,Kt,bt.width,bt.height)}for(let bt=0;bt<6;bt++)if(Ct){me?j&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,0,0,0,Vt[bt].width,Vt[bt].height,kt,Lt,Vt[bt].data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,0,Kt,Vt[bt].width,Vt[bt].height,0,kt,Lt,Vt[bt].data);for(let Dt=0;Dt<K.length;Dt++){let de=K[Dt].image[bt].image;me?j&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt+1,0,0,de.width,de.height,kt,Lt,de.data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt+1,Kt,de.width,de.height,0,kt,Lt,de.data)}}else{me?j&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,0,0,0,kt,Lt,Vt[bt]):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,0,Kt,kt,Lt,Vt[bt]);for(let Dt=0;Dt<K.length;Dt++){let Nt=K[Dt];me?j&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt+1,0,0,kt,Lt,Nt.image[bt]):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+bt,Dt+1,Kt,kt,Lt,Nt.image[bt])}}}m(E)&&d(i.TEXTURE_CUBE_MAP),mt.__version=vt.version,E.onUpdate&&E.onUpdate(E)}P.__version=E.version}function N(P,E,ot,pt,vt,mt){let Bt=r.convert(ot.format,ot.colorSpace),Pt=r.convert(ot.type),Xt=_(ot.internalFormat,Bt,Pt,ot.colorSpace),le=n.get(E),Ct=n.get(ot);if(Ct.__renderTarget=E,!le.__hasExternalTextures){let Vt=Math.max(1,E.width>>mt),ee=Math.max(1,E.height>>mt);vt===i.TEXTURE_3D||vt===i.TEXTURE_2D_ARRAY?e.texImage3D(vt,mt,Xt,Vt,ee,E.depth,0,Bt,Pt,null):e.texImage2D(vt,mt,Xt,Vt,ee,0,Bt,Pt,null)}e.bindFramebuffer(i.FRAMEBUFFER,P),nt(E)?a.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,pt,vt,Ct.__webglTexture,0,q(E)):(vt===i.TEXTURE_2D||vt>=i.TEXTURE_CUBE_MAP_POSITIVE_X&&vt<=i.TEXTURE_CUBE_MAP_NEGATIVE_Z)&&i.framebufferTexture2D(i.FRAMEBUFFER,pt,vt,Ct.__webglTexture,mt),e.bindFramebuffer(i.FRAMEBUFFER,null)}function T(P,E,ot){if(i.bindRenderbuffer(i.RENDERBUFFER,P),E.depthBuffer){let pt=E.depthTexture,vt=pt&&pt.isDepthTexture?pt.type:null,mt=M(E.stencilBuffer,vt),Bt=E.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,Pt=q(E);nt(E)?a.renderbufferStorageMultisampleEXT(i.RENDERBUFFER,Pt,mt,E.width,E.height):ot?i.renderbufferStorageMultisample(i.RENDERBUFFER,Pt,mt,E.width,E.height):i.renderbufferStorage(i.RENDERBUFFER,mt,E.width,E.height),i.framebufferRenderbuffer(i.FRAMEBUFFER,Bt,i.RENDERBUFFER,P)}else{let pt=E.textures;for(let vt=0;vt<pt.length;vt++){let mt=pt[vt],Bt=r.convert(mt.format,mt.colorSpace),Pt=r.convert(mt.type),Xt=_(mt.internalFormat,Bt,Pt,mt.colorSpace),le=q(E);ot&&nt(E)===!1?i.renderbufferStorageMultisample(i.RENDERBUFFER,le,Xt,E.width,E.height):nt(E)?a.renderbufferStorageMultisampleEXT(i.RENDERBUFFER,le,Xt,E.width,E.height):i.renderbufferStorage(i.RENDERBUFFER,Xt,E.width,E.height)}}i.bindRenderbuffer(i.RENDERBUFFER,null)}function lt(P,E){if(E&&E.isWebGLCubeRenderTarget)throw new Error("Depth Texture with cube render targets is not supported");if(e.bindFramebuffer(i.FRAMEBUFFER,P),!(E.depthTexture&&E.depthTexture.isDepthTexture))throw new Error("renderTarget.depthTexture must be an instance of THREE.DepthTexture");let pt=n.get(E.depthTexture);pt.__renderTarget=E,(!pt.__webglTexture||E.depthTexture.image.width!==E.width||E.depthTexture.image.height!==E.height)&&(E.depthTexture.image.width=E.width,E.depthTexture.image.height=E.height,E.depthTexture.needsUpdate=!0),at(E.depthTexture,0);let vt=pt.__webglTexture,mt=q(E);if(E.depthTexture.format===Dr)nt(E)?a.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,i.DEPTH_ATTACHMENT,i.TEXTURE_2D,vt,0,mt):i.framebufferTexture2D(i.FRAMEBUFFER,i.DEPTH_ATTACHMENT,i.TEXTURE_2D,vt,0);else if(E.depthTexture.format===Ur)nt(E)?a.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,i.DEPTH_STENCIL_ATTACHMENT,i.TEXTURE_2D,vt,0,mt):i.framebufferTexture2D(i.FRAMEBUFFER,i.DEPTH_STENCIL_ATTACHMENT,i.TEXTURE_2D,vt,0);else throw new Error("Unknown depthTexture format")}function tt(P){let E=n.get(P),ot=P.isWebGLCubeRenderTarget===!0;if(E.__boundDepthTexture!==P.depthTexture){let pt=P.depthTexture;if(E.__depthDisposeCallback&&E.__depthDisposeCallback(),pt){let vt=()=>{delete E.__boundDepthTexture,delete E.__depthDisposeCallback,pt.removeEventListener("dispose",vt)};pt.addEventListener("dispose",vt),E.__depthDisposeCallback=vt}E.__boundDepthTexture=pt}if(P.depthTexture&&!E.__autoAllocateDepthBuffer){if(ot)throw new Error("target.depthTexture not supported in Cube render targets");lt(E.__webglFramebuffer,P)}else if(ot){E.__webglDepthbuffer=[];for(let pt=0;pt<6;pt++)if(e.bindFramebuffer(i.FRAMEBUFFER,E.__webglFramebuffer[pt]),E.__webglDepthbuffer[pt]===void 0)E.__webglDepthbuffer[pt]=i.createRenderbuffer(),T(E.__webglDepthbuffer[pt],P,!1);else{let vt=P.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,mt=E.__webglDepthbuffer[pt];i.bindRenderbuffer(i.RENDERBUFFER,mt),i.framebufferRenderbuffer(i.FRAMEBUFFER,vt,i.RENDERBUFFER,mt)}}else if(e.bindFramebuffer(i.FRAMEBUFFER,E.__webglFramebuffer),E.__webglDepthbuffer===void 0)E.__webglDepthbuffer=i.createRenderbuffer(),T(E.__webglDepthbuffer,P,!1);else{let pt=P.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,vt=E.__webglDepthbuffer;i.bindRenderbuffer(i.RENDERBUFFER,vt),i.framebufferRenderbuffer(i.FRAMEBUFFER,pt,i.RENDERBUFFER,vt)}e.bindFramebuffer(i.FRAMEBUFFER,null)}function H(P,E,ot){let pt=n.get(P);E!==void 0&&N(pt.__webglFramebuffer,P,P.texture,i.COLOR_ATTACHMENT0,i.TEXTURE_2D,0),ot!==void 0&&tt(P)}function st(P){let E=P.texture,ot=n.get(P),pt=n.get(E);P.addEventListener("dispose",w);let vt=P.textures,mt=P.isWebGLCubeRenderTarget===!0,Bt=vt.length>1;if(Bt||(pt.__webglTexture===void 0&&(pt.__webglTexture=i.createTexture()),pt.__version=E.version,o.memory.textures++),mt){ot.__webglFramebuffer=[];for(let Pt=0;Pt<6;Pt++)if(E.mipmaps&&E.mipmaps.length>0){ot.__webglFramebuffer[Pt]=[];for(let Xt=0;Xt<E.mipmaps.length;Xt++)ot.__webglFramebuffer[Pt][Xt]=i.createFramebuffer()}else ot.__webglFramebuffer[Pt]=i.createFramebuffer()}else{if(E.mipmaps&&E.mipmaps.length>0){ot.__webglFramebuffer=[];for(let Pt=0;Pt<E.mipmaps.length;Pt++)ot.__webglFramebuffer[Pt]=i.createFramebuffer()}else ot.__webglFramebuffer=i.createFramebuffer();if(Bt)for(let Pt=0,Xt=vt.length;Pt<Xt;Pt++){let le=n.get(vt[Pt]);le.__webglTexture===void 0&&(le.__webglTexture=i.createTexture(),o.memory.textures++)}if(P.samples>0&&nt(P)===!1){ot.__webglMultisampledFramebuffer=i.createFramebuffer(),ot.__webglColorRenderbuffer=[],e.bindFramebuffer(i.FRAMEBUFFER,ot.__webglMultisampledFramebuffer);for(let Pt=0;Pt<vt.length;Pt++){let Xt=vt[Pt];ot.__webglColorRenderbuffer[Pt]=i.createRenderbuffer(),i.bindRenderbuffer(i.RENDERBUFFER,ot.__webglColorRenderbuffer[Pt]);let le=r.convert(Xt.format,Xt.colorSpace),Ct=r.convert(Xt.type),Vt=_(Xt.internalFormat,le,Ct,Xt.colorSpace,P.isXRRenderTarget===!0),ee=q(P);i.renderbufferStorageMultisample(i.RENDERBUFFER,ee,Vt,P.width,P.height),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+Pt,i.RENDERBUFFER,ot.__webglColorRenderbuffer[Pt])}i.bindRenderbuffer(i.RENDERBUFFER,null),P.depthBuffer&&(ot.__webglDepthRenderbuffer=i.createRenderbuffer(),T(ot.__webglDepthRenderbuffer,P,!0)),e.bindFramebuffer(i.FRAMEBUFFER,null)}}if(mt){e.bindTexture(i.TEXTURE_CUBE_MAP,pt.__webglTexture),Zt(i.TEXTURE_CUBE_MAP,E);for(let Pt=0;Pt<6;Pt++)if(E.mipmaps&&E.mipmaps.length>0)for(let Xt=0;Xt<E.mipmaps.length;Xt++)N(ot.__webglFramebuffer[Pt][Xt],P,E,i.COLOR_ATTACHMENT0,i.TEXTURE_CUBE_MAP_POSITIVE_X+Pt,Xt);else N(ot.__webglFramebuffer[Pt],P,E,i.COLOR_ATTACHMENT0,i.TEXTURE_CUBE_MAP_POSITIVE_X+Pt,0);m(E)&&d(i.TEXTURE_CUBE_MAP),e.unbindTexture()}else if(Bt){for(let Pt=0,Xt=vt.length;Pt<Xt;Pt++){let le=vt[Pt],Ct=n.get(le);e.bindTexture(i.TEXTURE_2D,Ct.__webglTexture),Zt(i.TEXTURE_2D,le),N(ot.__webglFramebuffer,P,le,i.COLOR_ATTACHMENT0+Pt,i.TEXTURE_2D,0),m(le)&&d(i.TEXTURE_2D)}e.unbindTexture()}else{let Pt=i.TEXTURE_2D;if((P.isWebGL3DRenderTarget||P.isWebGLArrayRenderTarget)&&(Pt=P.isWebGL3DRenderTarget?i.TEXTURE_3D:i.TEXTURE_2D_ARRAY),e.bindTexture(Pt,pt.__webglTexture),Zt(Pt,E),E.mipmaps&&E.mipmaps.length>0)for(let Xt=0;Xt<E.mipmaps.length;Xt++)N(ot.__webglFramebuffer[Xt],P,E,i.COLOR_ATTACHMENT0,Pt,Xt);else N(ot.__webglFramebuffer,P,E,i.COLOR_ATTACHMENT0,Pt,0);m(E)&&d(Pt),e.unbindTexture()}P.depthBuffer&&tt(P)}function W(P){let E=P.textures;for(let ot=0,pt=E.length;ot<pt;ot++){let vt=E[ot];if(m(vt)){let mt=R(P),Bt=n.get(vt).__webglTexture;e.bindTexture(mt,Bt),d(mt),e.unbindTexture()}}}let V=[],b=[];function et(P){if(P.samples>0){if(nt(P)===!1){let E=P.textures,ot=P.width,pt=P.height,vt=i.COLOR_BUFFER_BIT,mt=P.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,Bt=n.get(P),Pt=E.length>1;if(Pt)for(let Xt=0;Xt<E.length;Xt++)e.bindFramebuffer(i.FRAMEBUFFER,Bt.__webglMultisampledFramebuffer),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+Xt,i.RENDERBUFFER,null),e.bindFramebuffer(i.FRAMEBUFFER,Bt.__webglFramebuffer),i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0+Xt,i.TEXTURE_2D,null,0);e.bindFramebuffer(i.READ_FRAMEBUFFER,Bt.__webglMultisampledFramebuffer),e.bindFramebuffer(i.DRAW_FRAMEBUFFER,Bt.__webglFramebuffer);for(let Xt=0;Xt<E.length;Xt++){if(P.resolveDepthBuffer&&(P.depthBuffer&&(vt|=i.DEPTH_BUFFER_BIT),P.stencilBuffer&&P.resolveStencilBuffer&&(vt|=i.STENCIL_BUFFER_BIT)),Pt){i.framebufferRenderbuffer(i.READ_FRAMEBUFFER,i.COLOR_ATTACHMENT0,i.RENDERBUFFER,Bt.__webglColorRenderbuffer[Xt]);let le=n.get(E[Xt]).__webglTexture;i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0,i.TEXTURE_2D,le,0)}i.blitFramebuffer(0,0,ot,pt,0,0,ot,pt,vt,i.NEAREST),l===!0&&(V.length=0,b.length=0,V.push(i.COLOR_ATTACHMENT0+Xt),P.depthBuffer&&P.resolveDepthBuffer===!1&&(V.push(mt),b.push(mt),i.invalidateFramebuffer(i.DRAW_FRAMEBUFFER,b)),i.invalidateFramebuffer(i.READ_FRAMEBUFFER,V))}if(e.bindFramebuffer(i.READ_FRAMEBUFFER,null),e.bindFramebuffer(i.DRAW_FRAMEBUFFER,null),Pt)for(let Xt=0;Xt<E.length;Xt++){e.bindFramebuffer(i.FRAMEBUFFER,Bt.__webglMultisampledFramebuffer),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+Xt,i.RENDERBUFFER,Bt.__webglColorRenderbuffer[Xt]);let le=n.get(E[Xt]).__webglTexture;e.bindFramebuffer(i.FRAMEBUFFER,Bt.__webglFramebuffer),i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0+Xt,i.TEXTURE_2D,le,0)}e.bindFramebuffer(i.DRAW_FRAMEBUFFER,Bt.__webglMultisampledFramebuffer)}else if(P.depthBuffer&&P.resolveDepthBuffer===!1&&l){let E=P.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT;i.invalidateFramebuffer(i.DRAW_FRAMEBUFFER,[E])}}}function q(P){return Math.min(s.maxSamples,P.samples)}function nt(P){let E=n.get(P);return P.samples>0&&t.has("WEBGL_multisampled_render_to_texture")===!0&&E.__useRenderToTexture!==!1}function F(P){let E=o.render.frame;h.get(P)!==E&&(h.set(P,E),P.update())}function O(P,E){let ot=P.colorSpace,pt=P.format,vt=P.type;return P.isCompressedTexture===!0||P.isVideoTexture===!0||ot!==Fr&&ot!==Ls&&(De.getTransfer(ot)===Ve?(pt!==Ai||vt!==as)&&console.warn("THREE.WebGLTextures: sRGB encoded textures have to use RGBAFormat and UnsignedByteType."):console.error("THREE.WebGLTextures: Unsupported texture color space:",ot)),E}function ht(P){return typeof HTMLImageElement<"u"&&P instanceof HTMLImageElement?(c.width=P.naturalWidth||P.width,c.height=P.naturalHeight||P.height):typeof VideoFrame<"u"&&P instanceof VideoFrame?(c.width=P.displayWidth,c.height=P.displayHeight):(c.width=P.width,c.height=P.height),c}this.allocateTextureUnit=Z,this.resetTextureUnits=z,this.setTexture2D=at,this.setTexture2DArray=J,this.setTexture3D=dt,this.setTextureCube=G,this.rebindTextures=H,this.setupRenderTarget=st,this.updateRenderTargetMipmap=W,this.updateMultisampleRenderTarget=et,this.setupDepthRenderbuffer=tt,this.setupFrameBufferTexture=N,this.useMultisampledRTT=nt}function L3(i,t){function e(n,s=Ls){let r,o=De.getTransfer(s);if(n===as)return i.UNSIGNED_BYTE;if(n===qc)return i.UNSIGNED_SHORT_4_4_4_4;if(n===Yc)return i.UNSIGNED_SHORT_5_5_5_1;if(n===du)return i.UNSIGNED_INT_5_9_9_9_REV;if(n===uu)return i.BYTE;if(n===fu)return i.SHORT;if(n===Go)return i.UNSIGNED_SHORT;if(n===Xc)return i.INT;if(n===ar)return i.UNSIGNED_INT;if(n===Gi)return i.FLOAT;if(n===lr)return i.HALF_FLOAT;if(n===pu)return i.ALPHA;if(n===mu)return i.RGB;if(n===Ai)return i.RGBA;if(n===gu)return i.LUMINANCE;if(n===yu)return i.LUMINANCE_ALPHA;if(n===Dr)return i.DEPTH_COMPONENT;if(n===Ur)return i.DEPTH_STENCIL;if(n===Zc)return i.RED;if(n===$c)return i.RED_INTEGER;if(n===vu)return i.RG;if(n===Kc)return i.RG_INTEGER;if(n===Jc)return i.RGBA_INTEGER;if(n===il||n===sl||n===rl||n===ol)if(o===Ve)if(r=t.get("WEBGL_compressed_texture_s3tc_srgb"),r!==null){if(n===il)return r.COMPRESSED_SRGB_S3TC_DXT1_EXT;if(n===sl)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT;if(n===rl)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT;if(n===ol)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT}else return null;else if(r=t.get("WEBGL_compressed_texture_s3tc"),r!==null){if(n===il)return r.COMPRESSED_RGB_S3TC_DXT1_EXT;if(n===sl)return r.COMPRESSED_RGBA_S3TC_DXT1_EXT;if(n===rl)return r.COMPRESSED_RGBA_S3TC_DXT3_EXT;if(n===ol)return r.COMPRESSED_RGBA_S3TC_DXT5_EXT}else return null;if(n===jc||n===t0||n===e0||n===n0)if(r=t.get("WEBGL_compressed_texture_pvrtc"),r!==null){if(n===jc)return r.COMPRESSED_RGB_PVRTC_4BPPV1_IMG;if(n===t0)return r.COMPRESSED_RGB_PVRTC_2BPPV1_IMG;if(n===e0)return r.COMPRESSED_RGBA_PVRTC_4BPPV1_IMG;if(n===n0)return r.COMPRESSED_RGBA_PVRTC_2BPPV1_IMG}else return null;if(n===i0||n===s0||n===r0)if(r=t.get("WEBGL_compressed_texture_etc"),r!==null){if(n===i0||n===s0)return o===Ve?r.COMPRESSED_SRGB8_ETC2:r.COMPRESSED_RGB8_ETC2;if(n===r0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ETC2_EAC:r.COMPRESSED_RGBA8_ETC2_EAC}else return null;if(n===o0||n===a0||n===l0||n===c0||n===h0||n===u0||n===f0||n===d0||n===p0||n===m0||n===g0||n===y0||n===v0||n===_0)if(r=t.get("WEBGL_compressed_texture_astc"),r!==null){if(n===o0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_4x4_KHR:r.COMPRESSED_RGBA_ASTC_4x4_KHR;if(n===a0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_5x4_KHR:r.COMPRESSED_RGBA_ASTC_5x4_KHR;if(n===l0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_5x5_KHR:r.COMPRESSED_RGBA_ASTC_5x5_KHR;if(n===c0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_6x5_KHR:r.COMPRESSED_RGBA_ASTC_6x5_KHR;if(n===h0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_6x6_KHR:r.COMPRESSED_RGBA_ASTC_6x6_KHR;if(n===u0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x5_KHR:r.COMPRESSED_RGBA_ASTC_8x5_KHR;if(n===f0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x6_KHR:r.COMPRESSED_RGBA_ASTC_8x6_KHR;if(n===d0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x8_KHR:r.COMPRESSED_RGBA_ASTC_8x8_KHR;if(n===p0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x5_KHR:r.COMPRESSED_RGBA_ASTC_10x5_KHR;if(n===m0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x6_KHR:r.COMPRESSED_RGBA_ASTC_10x6_KHR;if(n===g0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x8_KHR:r.COMPRESSED_RGBA_ASTC_10x8_KHR;if(n===y0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x10_KHR:r.COMPRESSED_RGBA_ASTC_10x10_KHR;if(n===v0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_12x10_KHR:r.COMPRESSED_RGBA_ASTC_12x10_KHR;if(n===_0)return o===Ve?r.COMPRESSED_SRGB8_ALPHA8_ASTC_12x12_KHR:r.COMPRESSED_RGBA_ASTC_12x12_KHR}else return null;if(n===al||n===x0||n===M0)if(r=t.get("EXT_texture_compression_bptc"),r!==null){if(n===al)return o===Ve?r.COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT:r.COMPRESSED_RGBA_BPTC_UNORM_EXT;if(n===x0)return r.COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT;if(n===M0)return r.COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT}else return null;if(n===_u||n===b0||n===S0||n===E0)if(r=t.get("EXT_texture_compression_rgtc"),r!==null){if(n===al)return r.COMPRESSED_RED_RGTC1_EXT;if(n===b0)return r.COMPRESSED_SIGNED_RED_RGTC1_EXT;if(n===S0)return r.COMPRESSED_RED_GREEN_RGTC2_EXT;if(n===E0)return r.COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT}else return null;return n===Xr?i.UNSIGNED_INT_24_8:i[n]!==void 0?i[n]:null}return{convert:e}}var D3=`
void main() {

	gl_Position = vec4( position, 1.0 );

}`,N3=`
uniform sampler2DArray depthColor;
uniform float depthWidth;
uniform float depthHeight;

void main() {

	vec2 coord = vec2( gl_FragCoord.x / depthWidth, gl_FragCoord.y / depthHeight );

	if ( coord.x >= 1.0 ) {

		gl_FragDepth = texture( depthColor, vec3( coord.x - 1.0, coord.y, 1 ) ).r;

	} else {

		gl_FragDepth = texture( depthColor, vec3( coord.x, coord.y, 0 ) ).r;

	}

}`,Qu=class{constructor(){this.texture=null,this.mesh=null,this.depthNear=0,this.depthFar=0}init(t,e,n){if(this.texture===null){let s=new $n,r=t.properties.get(s);r.__webglTexture=e.texture,(e.depthNear!==n.depthNear||e.depthFar!==n.depthFar)&&(this.depthNear=e.depthNear,this.depthFar=e.depthFar),this.texture=s}}getMesh(t){if(this.texture!==null&&this.mesh===null){let e=t.cameras[0].viewport,n=new Rn({vertexShader:D3,fragmentShader:N3,uniforms:{depthColor:{value:this.texture},depthWidth:{value:e.z},depthHeight:{value:e.w}}});this.mesh=new Yt(new ai(20,20),n)}return this.mesh}reset(){this.texture=null,this.mesh=null}getDepthTexture(){return this.texture}},Gu=class extends Cs{constructor(t,e){super();let n=this,s=null,r=1,o=null,a="local-floor",l=1,c=null,h=null,u=null,f=null,p=null,g=null,y=new Qu,m=e.getContextAttributes(),d=null,R=null,_=[],M=[],C=new gt,A=null,w=new Fn;w.viewport=new Ne;let L=new Fn;L.viewport=new Ne;let v=[w,L],x=new Uc,U=null,z=null;this.cameraAutoUpdate=!0,this.enabled=!1,this.isPresenting=!1,this.getController=function(k){let B=_[k];return B===void 0&&(B=new Oo,_[k]=B),B.getTargetRaySpace()},this.getControllerGrip=function(k){let B=_[k];return B===void 0&&(B=new Oo,_[k]=B),B.getGripSpace()},this.getHand=function(k){let B=_[k];return B===void 0&&(B=new Oo,_[k]=B),B.getHandSpace()};function Z(k){let B=M.indexOf(k.inputSource);if(B===-1)return;let N=_[B];N!==void 0&&(N.update(k.inputSource,k.frame,c||o),N.dispatchEvent({type:k.type,data:k.inputSource}))}function $(){s.removeEventListener("select",Z),s.removeEventListener("selectstart",Z),s.removeEventListener("selectend",Z),s.removeEventListener("squeeze",Z),s.removeEventListener("squeezestart",Z),s.removeEventListener("squeezeend",Z),s.removeEventListener("end",$),s.removeEventListener("inputsourceschange",at);for(let k=0;k<_.length;k++){let B=M[k];B!==null&&(M[k]=null,_[k].disconnect(B))}U=null,z=null,y.reset(),t.setRenderTarget(d),p=null,f=null,u=null,s=null,R=null,se.stop(),n.isPresenting=!1,t.setPixelRatio(A),t.setSize(C.width,C.height,!1),n.dispatchEvent({type:"sessionend"})}this.setFramebufferScaleFactor=function(k){r=k,n.isPresenting===!0&&console.warn("THREE.WebXRManager: Cannot change framebuffer scale while presenting.")},this.setReferenceSpaceType=function(k){a=k,n.isPresenting===!0&&console.warn("THREE.WebXRManager: Cannot change reference space type while presenting.")},this.getReferenceSpace=function(){return c||o},this.setReferenceSpace=function(k){c=k},this.getBaseLayer=function(){return f!==null?f:p},this.getBinding=function(){return u},this.getFrame=function(){return g},this.getSession=function(){return s},this.setSession=async function(k){if(s=k,s!==null){if(d=t.getRenderTarget(),s.addEventListener("select",Z),s.addEventListener("selectstart",Z),s.addEventListener("selectend",Z),s.addEventListener("squeeze",Z),s.addEventListener("squeezestart",Z),s.addEventListener("squeezeend",Z),s.addEventListener("end",$),s.addEventListener("inputsourceschange",at),m.xrCompatible!==!0&&await e.makeXRCompatible(),A=t.getPixelRatio(),t.getSize(C),typeof XRWebGLBinding<"u"&&"createProjectionLayer"in XRWebGLBinding.prototype){let N=null,T=null,lt=null;m.depth&&(lt=m.stencil?e.DEPTH24_STENCIL8:e.DEPTH_COMPONENT24,N=m.stencil?Ur:Dr,T=m.stencil?Xr:ar);let tt={colorFormat:e.RGBA8,depthFormat:lt,scaleFactor:r};u=new XRWebGLBinding(s,e),f=u.createProjectionLayer(tt),s.updateRenderState({layers:[f]}),t.setPixelRatio(1),t.setSize(f.textureWidth,f.textureHeight,!1),R=new wi(f.textureWidth,f.textureHeight,{format:Ai,type:as,depthTexture:new Ba(f.textureWidth,f.textureHeight,T,void 0,void 0,void 0,void 0,void 0,void 0,N),stencilBuffer:m.stencil,colorSpace:t.outputColorSpace,samples:m.antialias?4:0,resolveDepthBuffer:f.ignoreDepthValues===!1,resolveStencilBuffer:f.ignoreDepthValues===!1})}else{let N={antialias:m.antialias,alpha:!0,depth:m.depth,stencil:m.stencil,framebufferScaleFactor:r};p=new XRWebGLLayer(s,e,N),s.updateRenderState({baseLayer:p}),t.setPixelRatio(1),t.setSize(p.framebufferWidth,p.framebufferHeight,!1),R=new wi(p.framebufferWidth,p.framebufferHeight,{format:Ai,type:as,colorSpace:t.outputColorSpace,stencilBuffer:m.stencil,resolveDepthBuffer:p.ignoreDepthValues===!1,resolveStencilBuffer:p.ignoreDepthValues===!1})}R.isXRRenderTarget=!0,this.setFoveation(l),c=null,o=await s.requestReferenceSpace(a),se.setContext(s),se.start(),n.isPresenting=!0,n.dispatchEvent({type:"sessionstart"})}},this.getEnvironmentBlendMode=function(){if(s!==null)return s.environmentBlendMode},this.getDepthTexture=function(){return y.getDepthTexture()};function at(k){for(let B=0;B<k.removed.length;B++){let N=k.removed[B],T=M.indexOf(N);T>=0&&(M[T]=null,_[T].disconnect(N))}for(let B=0;B<k.added.length;B++){let N=k.added[B],T=M.indexOf(N);if(T===-1){for(let tt=0;tt<_.length;tt++)if(tt>=M.length){M.push(N),T=tt;break}else if(M[tt]===null){M[tt]=N,T=tt;break}if(T===-1)break}let lt=_[T];lt&&lt.connect(N)}}let J=new Q,dt=new Q;function G(k,B,N){J.setFromMatrixPosition(B.matrixWorld),dt.setFromMatrixPosition(N.matrixWorld);let T=J.distanceTo(dt),lt=B.projectionMatrix.elements,tt=N.projectionMatrix.elements,H=lt[14]/(lt[10]-1),st=lt[14]/(lt[10]+1),W=(lt[9]+1)/lt[5],V=(lt[9]-1)/lt[5],b=(lt[8]-1)/lt[0],et=(tt[8]+1)/tt[0],q=H*b,nt=H*et,F=T/(-b+et),O=F*-b;if(B.matrixWorld.decompose(k.position,k.quaternion,k.scale),k.translateX(O),k.translateZ(F),k.matrixWorld.compose(k.position,k.quaternion,k.scale),k.matrixWorldInverse.copy(k.matrixWorld).invert(),lt[10]===-1)k.projectionMatrix.copy(B.projectionMatrix),k.projectionMatrixInverse.copy(B.projectionMatrixInverse);else{let ht=H+F,P=st+F,E=q-O,ot=nt+(T-O),pt=W*st/P*ht,vt=V*st/P*ht;k.projectionMatrix.makePerspective(E,ot,pt,vt,ht,P),k.projectionMatrixInverse.copy(k.projectionMatrix).invert()}}function _t(k,B){B===null?k.matrixWorld.copy(k.matrix):k.matrixWorld.multiplyMatrices(B.matrixWorld,k.matrix),k.matrixWorldInverse.copy(k.matrixWorld).invert()}this.updateCamera=function(k){if(s===null)return;let B=k.near,N=k.far;y.texture!==null&&(y.depthNear>0&&(B=y.depthNear),y.depthFar>0&&(N=y.depthFar)),x.near=L.near=w.near=B,x.far=L.far=w.far=N,(U!==x.near||z!==x.far)&&(s.updateRenderState({depthNear:x.near,depthFar:x.far}),U=x.near,z=x.far),w.layers.mask=k.layers.mask|2,L.layers.mask=k.layers.mask|4,x.layers.mask=w.layers.mask|L.layers.mask;let T=k.parent,lt=x.cameras;_t(x,T);for(let tt=0;tt<lt.length;tt++)_t(lt[tt],T);lt.length===2?G(x,w,L):x.projectionMatrix.copy(w.projectionMatrix),Tt(k,x,T)};function Tt(k,B,N){N===null?k.matrix.copy(B.matrixWorld):(k.matrix.copy(N.matrixWorld),k.matrix.invert(),k.matrix.multiply(B.matrixWorld)),k.matrix.decompose(k.position,k.quaternion,k.scale),k.updateMatrixWorld(!0),k.projectionMatrix.copy(B.projectionMatrix),k.projectionMatrixInverse.copy(B.projectionMatrixInverse),k.isPerspectiveCamera&&(k.fov=No*2*Math.atan(1/k.projectionMatrix.elements[5]),k.zoom=1)}this.getCamera=function(){return x},this.getFoveation=function(){if(!(f===null&&p===null))return l},this.setFoveation=function(k){l=k,f!==null&&(f.fixedFoveation=k),p!==null&&p.fixedFoveation!==void 0&&(p.fixedFoveation=k)},this.hasDepthSensing=function(){return y.texture!==null},this.getDepthSensingMesh=function(){return y.getMesh(x)};let Rt=null;function Zt(k,B){if(h=B.getViewerPose(c||o),g=B,h!==null){let N=h.views;p!==null&&(t.setRenderTargetFramebuffer(R,p.framebuffer),t.setRenderTarget(R));let T=!1;N.length!==x.cameras.length&&(x.cameras.length=0,T=!0);for(let H=0;H<N.length;H++){let st=N[H],W=null;if(p!==null)W=p.getViewport(st);else{let b=u.getViewSubImage(f,st);W=b.viewport,H===0&&(t.setRenderTargetTextures(R,b.colorTexture,f.ignoreDepthValues?void 0:b.depthStencilTexture),t.setRenderTarget(R))}let V=v[H];V===void 0&&(V=new Fn,V.layers.enable(H),V.viewport=new Ne,v[H]=V),V.matrix.fromArray(st.transform.matrix),V.matrix.decompose(V.position,V.quaternion,V.scale),V.projectionMatrix.fromArray(st.projectionMatrix),V.projectionMatrixInverse.copy(V.projectionMatrix).invert(),V.viewport.set(W.x,W.y,W.width,W.height),H===0&&(x.matrix.copy(V.matrix),x.matrix.decompose(x.position,x.quaternion,x.scale)),T===!0&&x.cameras.push(V)}let lt=s.enabledFeatures;if(lt&&lt.includes("depth-sensing")&&s.depthUsage=="gpu-optimized"&&u){let H=u.getDepthInformation(N[0]);H&&H.isValid&&H.texture&&y.init(t,H,s.renderState)}}for(let N=0;N<_.length;N++){let T=M[N],lt=_[N];T!==null&&lt!==void 0&&lt.update(T,B,c||o)}Rt&&Rt(k,B),B.detectedPlanes&&n.dispatchEvent({type:"planesdetected",data:B}),g=null}let se=new Pp;se.setAnimationLoop(Zt),this.setAnimationLoop=function(k){Rt=k},this.dispose=function(){}}},$r=new oi,U3=new Ge;function F3(i,t){function e(m,d){m.matrixAutoUpdate===!0&&m.updateMatrix(),d.value.copy(m.matrix)}function n(m,d){d.color.getRGB(m.fogColor.value,Tu(i)),d.isFog?(m.fogNear.value=d.near,m.fogFar.value=d.far):d.isFogExp2&&(m.fogDensity.value=d.density)}function s(m,d,R,_,M){d.isMeshBasicMaterial||d.isMeshLambertMaterial?r(m,d):d.isMeshToonMaterial?(r(m,d),u(m,d)):d.isMeshPhongMaterial?(r(m,d),h(m,d)):d.isMeshStandardMaterial?(r(m,d),f(m,d),d.isMeshPhysicalMaterial&&p(m,d,M)):d.isMeshMatcapMaterial?(r(m,d),g(m,d)):d.isMeshDepthMaterial?r(m,d):d.isMeshDistanceMaterial?(r(m,d),y(m,d)):d.isMeshNormalMaterial?r(m,d):d.isLineBasicMaterial?(o(m,d),d.isLineDashedMaterial&&a(m,d)):d.isPointsMaterial?l(m,d,R,_):d.isSpriteMaterial?c(m,d):d.isShadowMaterial?(m.color.value.copy(d.color),m.opacity.value=d.opacity):d.isShaderMaterial&&(d.uniformsNeedUpdate=!1)}function r(m,d){m.opacity.value=d.opacity,d.color&&m.diffuse.value.copy(d.color),d.emissive&&m.emissive.value.copy(d.emissive).multiplyScalar(d.emissiveIntensity),d.map&&(m.map.value=d.map,e(d.map,m.mapTransform)),d.alphaMap&&(m.alphaMap.value=d.alphaMap,e(d.alphaMap,m.alphaMapTransform)),d.bumpMap&&(m.bumpMap.value=d.bumpMap,e(d.bumpMap,m.bumpMapTransform),m.bumpScale.value=d.bumpScale,d.side===On&&(m.bumpScale.value*=-1)),d.normalMap&&(m.normalMap.value=d.normalMap,e(d.normalMap,m.normalMapTransform),m.normalScale.value.copy(d.normalScale),d.side===On&&m.normalScale.value.negate()),d.displacementMap&&(m.displacementMap.value=d.displacementMap,e(d.displacementMap,m.displacementMapTransform),m.displacementScale.value=d.displacementScale,m.displacementBias.value=d.displacementBias),d.emissiveMap&&(m.emissiveMap.value=d.emissiveMap,e(d.emissiveMap,m.emissiveMapTransform)),d.specularMap&&(m.specularMap.value=d.specularMap,e(d.specularMap,m.specularMapTransform)),d.alphaTest>0&&(m.alphaTest.value=d.alphaTest);let R=t.get(d),_=R.envMap,M=R.envMapRotation;_&&(m.envMap.value=_,$r.copy(M),$r.x*=-1,$r.y*=-1,$r.z*=-1,_.isCubeTexture&&_.isRenderTargetTexture===!1&&($r.y*=-1,$r.z*=-1),m.envMapRotation.value.setFromMatrix4(U3.makeRotationFromEuler($r)),m.flipEnvMap.value=_.isCubeTexture&&_.isRenderTargetTexture===!1?-1:1,m.reflectivity.value=d.reflectivity,m.ior.value=d.ior,m.refractionRatio.value=d.refractionRatio),d.lightMap&&(m.lightMap.value=d.lightMap,m.lightMapIntensity.value=d.lightMapIntensity,e(d.lightMap,m.lightMapTransform)),d.aoMap&&(m.aoMap.value=d.aoMap,m.aoMapIntensity.value=d.aoMapIntensity,e(d.aoMap,m.aoMapTransform))}function o(m,d){m.diffuse.value.copy(d.color),m.opacity.value=d.opacity,d.map&&(m.map.value=d.map,e(d.map,m.mapTransform))}function a(m,d){m.dashSize.value=d.dashSize,m.totalSize.value=d.dashSize+d.gapSize,m.scale.value=d.scale}function l(m,d,R,_){m.diffuse.value.copy(d.color),m.opacity.value=d.opacity,m.size.value=d.size*R,m.scale.value=_*.5,d.map&&(m.map.value=d.map,e(d.map,m.uvTransform)),d.alphaMap&&(m.alphaMap.value=d.alphaMap,e(d.alphaMap,m.alphaMapTransform)),d.alphaTest>0&&(m.alphaTest.value=d.alphaTest)}function c(m,d){m.diffuse.value.copy(d.color),m.opacity.value=d.opacity,m.rotation.value=d.rotation,d.map&&(m.map.value=d.map,e(d.map,m.mapTransform)),d.alphaMap&&(m.alphaMap.value=d.alphaMap,e(d.alphaMap,m.alphaMapTransform)),d.alphaTest>0&&(m.alphaTest.value=d.alphaTest)}function h(m,d){m.specular.value.copy(d.specular),m.shininess.value=Math.max(d.shininess,1e-4)}function u(m,d){d.gradientMap&&(m.gradientMap.value=d.gradientMap)}function f(m,d){m.metalness.value=d.metalness,d.metalnessMap&&(m.metalnessMap.value=d.metalnessMap,e(d.metalnessMap,m.metalnessMapTransform)),m.roughness.value=d.roughness,d.roughnessMap&&(m.roughnessMap.value=d.roughnessMap,e(d.roughnessMap,m.roughnessMapTransform)),d.envMap&&(m.envMapIntensity.value=d.envMapIntensity)}function p(m,d,R){m.ior.value=d.ior,d.sheen>0&&(m.sheenColor.value.copy(d.sheenColor).multiplyScalar(d.sheen),m.sheenRoughness.value=d.sheenRoughness,d.sheenColorMap&&(m.sheenColorMap.value=d.sheenColorMap,e(d.sheenColorMap,m.sheenColorMapTransform)),d.sheenRoughnessMap&&(m.sheenRoughnessMap.value=d.sheenRoughnessMap,e(d.sheenRoughnessMap,m.sheenRoughnessMapTransform))),d.clearcoat>0&&(m.clearcoat.value=d.clearcoat,m.clearcoatRoughness.value=d.clearcoatRoughness,d.clearcoatMap&&(m.clearcoatMap.value=d.clearcoatMap,e(d.clearcoatMap,m.clearcoatMapTransform)),d.clearcoatRoughnessMap&&(m.clearcoatRoughnessMap.value=d.clearcoatRoughnessMap,e(d.clearcoatRoughnessMap,m.clearcoatRoughnessMapTransform)),d.clearcoatNormalMap&&(m.clearcoatNormalMap.value=d.clearcoatNormalMap,e(d.clearcoatNormalMap,m.clearcoatNormalMapTransform),m.clearcoatNormalScale.value.copy(d.clearcoatNormalScale),d.side===On&&m.clearcoatNormalScale.value.negate())),d.dispersion>0&&(m.dispersion.value=d.dispersion),d.iridescence>0&&(m.iridescence.value=d.iridescence,m.iridescenceIOR.value=d.iridescenceIOR,m.iridescenceThicknessMinimum.value=d.iridescenceThicknessRange[0],m.iridescenceThicknessMaximum.value=d.iridescenceThicknessRange[1],d.iridescenceMap&&(m.iridescenceMap.value=d.iridescenceMap,e(d.iridescenceMap,m.iridescenceMapTransform)),d.iridescenceThicknessMap&&(m.iridescenceThicknessMap.value=d.iridescenceThicknessMap,e(d.iridescenceThicknessMap,m.iridescenceThicknessMapTransform))),d.transmission>0&&(m.transmission.value=d.transmission,m.transmissionSamplerMap.value=R.texture,m.transmissionSamplerSize.value.set(R.width,R.height),d.transmissionMap&&(m.transmissionMap.value=d.transmissionMap,e(d.transmissionMap,m.transmissionMapTransform)),m.thickness.value=d.thickness,d.thicknessMap&&(m.thicknessMap.value=d.thicknessMap,e(d.thicknessMap,m.thicknessMapTransform)),m.attenuationDistance.value=d.attenuationDistance,m.attenuationColor.value.copy(d.attenuationColor)),d.anisotropy>0&&(m.anisotropyVector.value.set(d.anisotropy*Math.cos(d.anisotropyRotation),d.anisotropy*Math.sin(d.anisotropyRotation)),d.anisotropyMap&&(m.anisotropyMap.value=d.anisotropyMap,e(d.anisotropyMap,m.anisotropyMapTransform))),m.specularIntensity.value=d.specularIntensity,m.specularColor.value.copy(d.specularColor),d.specularColorMap&&(m.specularColorMap.value=d.specularColorMap,e(d.specularColorMap,m.specularColorMapTransform)),d.specularIntensityMap&&(m.specularIntensityMap.value=d.specularIntensityMap,e(d.specularIntensityMap,m.specularIntensityMapTransform))}function g(m,d){d.matcap&&(m.matcap.value=d.matcap)}function y(m,d){let R=t.get(d).light;m.referencePosition.value.setFromMatrixPosition(R.matrixWorld),m.nearDistance.value=R.shadow.camera.near,m.farDistance.value=R.shadow.camera.far}return{refreshFogUniforms:n,refreshMaterialUniforms:s}}function O3(i,t,e,n){let s={},r={},o=[],a=i.getParameter(i.MAX_UNIFORM_BUFFER_BINDINGS);function l(R,_){let M=_.program;n.uniformBlockBinding(R,M)}function c(R,_){let M=s[R.id];M===void 0&&(g(R),M=h(R),s[R.id]=M,R.addEventListener("dispose",m));let C=_.program;n.updateUBOMapping(R,C);let A=t.render.frame;r[R.id]!==A&&(f(R),r[R.id]=A)}function h(R){let _=u();R.__bindingPointIndex=_;let M=i.createBuffer(),C=R.__size,A=R.usage;return i.bindBuffer(i.UNIFORM_BUFFER,M),i.bufferData(i.UNIFORM_BUFFER,C,A),i.bindBuffer(i.UNIFORM_BUFFER,null),i.bindBufferBase(i.UNIFORM_BUFFER,_,M),M}function u(){for(let R=0;R<a;R++)if(o.indexOf(R)===-1)return o.push(R),R;return console.error("THREE.WebGLRenderer: Maximum number of simultaneously usable uniforms groups reached."),0}function f(R){let _=s[R.id],M=R.uniforms,C=R.__cache;i.bindBuffer(i.UNIFORM_BUFFER,_);for(let A=0,w=M.length;A<w;A++){let L=Array.isArray(M[A])?M[A]:[M[A]];for(let v=0,x=L.length;v<x;v++){let U=L[v];if(p(U,A,v,C)===!0){let z=U.__offset,Z=Array.isArray(U.value)?U.value:[U.value],$=0;for(let at=0;at<Z.length;at++){let J=Z[at],dt=y(J);typeof J=="number"||typeof J=="boolean"?(U.__data[0]=J,i.bufferSubData(i.UNIFORM_BUFFER,z+$,U.__data)):J.isMatrix3?(U.__data[0]=J.elements[0],U.__data[1]=J.elements[1],U.__data[2]=J.elements[2],U.__data[3]=0,U.__data[4]=J.elements[3],U.__data[5]=J.elements[4],U.__data[6]=J.elements[5],U.__data[7]=0,U.__data[8]=J.elements[6],U.__data[9]=J.elements[7],U.__data[10]=J.elements[8],U.__data[11]=0):(J.toArray(U.__data,$),$+=dt.storage/Float32Array.BYTES_PER_ELEMENT)}i.bufferSubData(i.UNIFORM_BUFFER,z,U.__data)}}}i.bindBuffer(i.UNIFORM_BUFFER,null)}function p(R,_,M,C){let A=R.value,w=_+"_"+M;if(C[w]===void 0)return typeof A=="number"||typeof A=="boolean"?C[w]=A:C[w]=A.clone(),!0;{let L=C[w];if(typeof A=="number"||typeof A=="boolean"){if(L!==A)return C[w]=A,!0}else if(L.equals(A)===!1)return L.copy(A),!0}return!1}function g(R){let _=R.uniforms,M=0,C=16;for(let w=0,L=_.length;w<L;w++){let v=Array.isArray(_[w])?_[w]:[_[w]];for(let x=0,U=v.length;x<U;x++){let z=v[x],Z=Array.isArray(z.value)?z.value:[z.value];for(let $=0,at=Z.length;$<at;$++){let J=Z[$],dt=y(J),G=M%C,_t=G%dt.boundary,Tt=G+_t;M+=_t,Tt!==0&&C-Tt<dt.storage&&(M+=C-Tt),z.__data=new Float32Array(dt.storage/Float32Array.BYTES_PER_ELEMENT),z.__offset=M,M+=dt.storage}}}let A=M%C;return A>0&&(M+=C-A),R.__size=M,R.__cache={},this}function y(R){let _={boundary:0,storage:0};return typeof R=="number"||typeof R=="boolean"?(_.boundary=4,_.storage=4):R.isVector2?(_.boundary=8,_.storage=8):R.isVector3||R.isColor?(_.boundary=16,_.storage=12):R.isVector4?(_.boundary=16,_.storage=16):R.isMatrix3?(_.boundary=48,_.storage=48):R.isMatrix4?(_.boundary=64,_.storage=64):R.isTexture?console.warn("THREE.WebGLRenderer: Texture samplers can not be part of an uniforms group."):console.warn("THREE.WebGLRenderer: Unsupported uniform value type.",R),_}function m(R){let _=R.target;_.removeEventListener("dispose",m);let M=o.indexOf(_.__bindingPointIndex);o.splice(M,1),i.deleteBuffer(s[_.id]),delete s[_.id],delete r[_.id]}function d(){for(let R in s)i.deleteBuffer(s[R]);o=[],s={},r={}}return{bind:l,update:c,dispose:d}}var C0=class{constructor(t={}){let{canvas:e=Kd(),context:n=null,depth:s=!0,stencil:r=!1,alpha:o=!1,antialias:a=!1,premultipliedAlpha:l=!0,preserveDrawingBuffer:c=!1,powerPreference:h="default",failIfMajorPerformanceCaveat:u=!1,reverseDepthBuffer:f=!1}=t;this.isWebGLRenderer=!0;let p;if(n!==null){if(typeof WebGLRenderingContext<"u"&&n instanceof WebGLRenderingContext)throw new Error("THREE.WebGLRenderer: WebGL 1 is not supported since r163.");p=n.getContextAttributes().alpha}else p=o;let g=new Uint32Array(4),y=new Int32Array(4),m=null,d=null,R=[],_=[];this.domElement=e,this.debug={checkShaderErrors:!0,onShaderError:null},this.autoClear=!0,this.autoClearColor=!0,this.autoClearDepth=!0,this.autoClearStencil=!0,this.sortObjects=!0,this.clippingPlanes=[],this.localClippingEnabled=!1,this._outputColorSpace=rn,this.toneMapping=Qi,this.toneMappingExposure=1;let M=this,C=!1,A=0,w=0,L=null,v=-1,x=null,U=new Ne,z=new Ne,Z=null,$=new ce(0),at=0,J=e.width,dt=e.height,G=1,_t=null,Tt=null,Rt=new Ne(0,0,J,dt),Zt=new Ne(0,0,J,dt),se=!1,k=new ko,B=!1,N=!1;this.transmissionResolutionScale=1;let T=new Ge,lt=new Ge,tt=new Q,H=new Ne,st={background:null,fog:null,environment:null,overrideMaterial:null,isScene:!0},W=!1;function V(){return L===null?G:1}let b=n;function et(I,it){return e.getContext(I,it)}try{let I={alpha:!0,depth:s,stencil:r,antialias:a,premultipliedAlpha:l,preserveDrawingBuffer:c,powerPreference:h,failIfMajorPerformanceCaveat:u};if("setAttribute"in e&&e.setAttribute("data-engine",`three.js r${"174"}`),e.addEventListener("webglcontextlost",bt,!1),e.addEventListener("webglcontextrestored",Dt,!1),e.addEventListener("webglcontextcreationerror",Nt,!1),b===null){let it="webgl2";if(b=et(it,I),b===null)throw et(it)?new Error("Error creating WebGL context with your selected attributes."):new Error("Error creating WebGL context.")}}catch(I){throw console.error("THREE.WebGLRenderer: "+I.message),I}let q,nt,F,O,ht,P,E,ot,pt,vt,mt,Bt,Pt,Xt,le,Ct,Vt,ee,kt,Lt,Kt,me,ke,j;function Ft(){q=new ev(b),q.init(),me=new L3(b,q),nt=new Yy(b,q,t,me),F=new P3(b,q),nt.reverseDepthBuffer&&f&&F.buffers.depth.setReversed(!0),O=new sv(b),ht=new y3,P=new I3(b,q,F,ht,nt,me,O),E=new $y(M),ot=new tv(M),pt=new hg(b),ke=new Xy(b,pt),vt=new nv(b,pt,O,ke),mt=new ov(b,vt,pt,O),kt=new rv(b,nt,P),Ct=new Zy(ht),Bt=new g3(M,E,ot,q,nt,ke,Ct),Pt=new F3(M,ht),Xt=new _3,le=new w3(q),ee=new Wy(M,E,ot,F,mt,p,l),Vt=new R3(M,mt,nt),j=new O3(b,O,nt,F),Lt=new qy(b,q,O),Kt=new iv(b,q,O),O.programs=Bt.programs,M.capabilities=nt,M.extensions=q,M.properties=ht,M.renderLists=Xt,M.shadowMap=Vt,M.state=F,M.info=O}Ft();let K=new Gu(M,b);this.xr=K,this.getContext=function(){return b},this.getContextAttributes=function(){return b.getContextAttributes()},this.forceContextLoss=function(){let I=q.get("WEBGL_lose_context");I&&I.loseContext()},this.forceContextRestore=function(){let I=q.get("WEBGL_lose_context");I&&I.restoreContext()},this.getPixelRatio=function(){return G},this.setPixelRatio=function(I){I!==void 0&&(G=I,this.setSize(J,dt,!1))},this.getSize=function(I){return I.set(J,dt)},this.setSize=function(I,it,ct=!0){if(K.isPresenting){console.warn("THREE.WebGLRenderer: Can't change size while VR device is presenting.");return}J=I,dt=it,e.width=Math.floor(I*G),e.height=Math.floor(it*G),ct===!0&&(e.style.width=I+"px",e.style.height=it+"px"),this.setViewport(0,0,I,it)},this.getDrawingBufferSize=function(I){return I.set(J*G,dt*G).floor()},this.setDrawingBufferSize=function(I,it,ct){J=I,dt=it,G=ct,e.width=Math.floor(I*ct),e.height=Math.floor(it*ct),this.setViewport(0,0,I,it)},this.getCurrentViewport=function(I){return I.copy(U)},this.getViewport=function(I){return I.copy(Rt)},this.setViewport=function(I,it,ct,ut){I.isVector4?Rt.set(I.x,I.y,I.z,I.w):Rt.set(I,it,ct,ut),F.viewport(U.copy(Rt).multiplyScalar(G).round())},this.getScissor=function(I){return I.copy(Zt)},this.setScissor=function(I,it,ct,ut){I.isVector4?Zt.set(I.x,I.y,I.z,I.w):Zt.set(I,it,ct,ut),F.scissor(z.copy(Zt).multiplyScalar(G).round())},this.getScissorTest=function(){return se},this.setScissorTest=function(I){F.setScissorTest(se=I)},this.setOpaqueSort=function(I){_t=I},this.setTransparentSort=function(I){Tt=I},this.getClearColor=function(I){return I.copy(ee.getClearColor())},this.setClearColor=function(){ee.setClearColor(...arguments)},this.getClearAlpha=function(){return ee.getClearAlpha()},this.setClearAlpha=function(){ee.setClearAlpha(...arguments)},this.clear=function(I=!0,it=!0,ct=!0){let ut=0;if(I){let rt=!1;if(L!==null){let St=L.texture.format;rt=St===Jc||St===Kc||St===$c}if(rt){let St=L.texture.type,Qt=St===as||St===ar||St===Go||St===Xr||St===qc||St===Yc,wt=ee.getClearColor(),Wt=ee.getClearAlpha(),re=wt.r,oe=wt.g,Jt=wt.b;Qt?(g[0]=re,g[1]=oe,g[2]=Jt,g[3]=Wt,b.clearBufferuiv(b.COLOR,0,g)):(y[0]=re,y[1]=oe,y[2]=Jt,y[3]=Wt,b.clearBufferiv(b.COLOR,0,y))}else ut|=b.COLOR_BUFFER_BIT}it&&(ut|=b.DEPTH_BUFFER_BIT),ct&&(ut|=b.STENCIL_BUFFER_BIT,this.state.buffers.stencil.setMask(4294967295)),b.clear(ut)},this.clearColor=function(){this.clear(!0,!1,!1)},this.clearDepth=function(){this.clear(!1,!0,!1)},this.clearStencil=function(){this.clear(!1,!1,!0)},this.dispose=function(){e.removeEventListener("webglcontextlost",bt,!1),e.removeEventListener("webglcontextrestored",Dt,!1),e.removeEventListener("webglcontextcreationerror",Nt,!1),ee.dispose(),Xt.dispose(),le.dispose(),ht.dispose(),E.dispose(),ot.dispose(),mt.dispose(),ke.dispose(),j.dispose(),Bt.dispose(),K.dispose(),K.removeEventListener("sessionstart",ao),K.removeEventListener("sessionend",ra),Dn.stop()};function bt(I){I.preventDefault(),console.log("THREE.WebGLRenderer: Context Lost."),C=!0}function Dt(){console.log("THREE.WebGLRenderer: Context Restored."),C=!1;let I=O.autoReset,it=Vt.enabled,ct=Vt.autoUpdate,ut=Vt.needsUpdate,rt=Vt.type;Ft(),O.autoReset=I,Vt.enabled=it,Vt.autoUpdate=ct,Vt.needsUpdate=ut,Vt.type=rt}function Nt(I){console.error("THREE.WebGLRenderer: A WebGL context could not be created. Reason: ",I.statusMessage)}function de(I){let it=I.target;it.removeEventListener("dispose",de),We(it)}function We(I){hn(I),ht.remove(I)}function hn(I){let it=ht.get(I).programs;it!==void 0&&(it.forEach(function(ct){Bt.releaseProgram(ct)}),I.isShaderMaterial&&Bt.releaseShaderCache(I))}this.renderBufferDirect=function(I,it,ct,ut,rt,St){it===null&&(it=st);let Qt=rt.isMesh&&rt.matrixWorld.determinant()<0,wt=nh(I,it,ct,ut,rt);F.setMaterial(ut,Qt);let Wt=ct.index,re=1;if(ut.wireframe===!0){if(Wt=vt.getWireframeAttribute(ct),Wt===void 0)return;re=2}let oe=ct.drawRange,Jt=ct.attributes.position,Ae=oe.start*re,Pe=(oe.start+oe.count)*re;St!==null&&(Ae=Math.max(Ae,St.start*re),Pe=Math.min(Pe,(St.start+St.count)*re)),Wt!==null?(Ae=Math.max(Ae,0),Pe=Math.min(Pe,Wt.count)):Jt!=null&&(Ae=Math.max(Ae,0),Pe=Math.min(Pe,Jt.count));let be=Pe-Ae;if(be<0||be===1/0)return;ke.setup(rt,ut,wt,ct,Wt);let Ye,Ce=Lt;if(Wt!==null&&(Ye=pt.get(Wt),Ce=Kt,Ce.setIndex(Ye)),rt.isMesh)ut.wireframe===!0?(F.setLineWidth(ut.wireframeLinewidth*V()),Ce.setMode(b.LINES)):Ce.setMode(b.TRIANGLES);else if(rt.isLine){let ne=ut.linewidth;ne===void 0&&(ne=1),F.setLineWidth(ne*V()),rt.isLineSegments?Ce.setMode(b.LINES):rt.isLineLoop?Ce.setMode(b.LINE_LOOP):Ce.setMode(b.LINE_STRIP)}else rt.isPoints?Ce.setMode(b.POINTS):rt.isSprite&&Ce.setMode(b.TRIANGLES);if(rt.isBatchedMesh)if(rt._multiDrawInstances!==null)cr("THREE.WebGLRenderer: renderMultiDrawInstances has been deprecated and will be removed in r184. Append to renderMultiDraw arguments and use indirection."),Ce.renderMultiDrawInstances(rt._multiDrawStarts,rt._multiDrawCounts,rt._multiDrawCount,rt._multiDrawInstances);else if(q.get("WEBGL_multi_draw"))Ce.renderMultiDraw(rt._multiDrawStarts,rt._multiDrawCounts,rt._multiDrawCount);else{let ne=rt._multiDrawStarts,yn=rt._multiDrawCounts,Fe=rt._multiDrawCount,ie=Wt?pt.get(Wt).bytesPerElement:1,Qs=ht.get(ut).currentProgram.getUniforms();for(let Oe=0;Oe<Fe;Oe++)Qs.setValue(b,"_gl_DrawID",Oe),Ce.render(ne[Oe]/ie,yn[Oe])}else if(rt.isInstancedMesh)Ce.renderInstances(Ae,be,rt.count);else if(ct.isInstancedBufferGeometry){let ne=ct._maxInstanceCount!==void 0?ct._maxInstanceCount:1/0,yn=Math.min(ct.instanceCount,ne);Ce.renderInstances(Ae,be,yn)}else Ce.render(Ae,be)};function Ie(I,it,ct){I.transparent===!0&&I.side===li&&I.forceSinglePass===!1?(I.side=On,I.needsUpdate=!0,$i(I,it,ct),I.side=As,I.needsUpdate=!0,$i(I,it,ct),I.side=li):$i(I,it,ct)}this.compile=function(I,it,ct=null){ct===null&&(ct=I),d=le.get(ct),d.init(it),_.push(d),ct.traverseVisible(function(rt){rt.isLight&&rt.layers.test(it.layers)&&(d.pushLight(rt),rt.castShadow&&d.pushShadow(rt))}),I!==ct&&I.traverseVisible(function(rt){rt.isLight&&rt.layers.test(it.layers)&&(d.pushLight(rt),rt.castShadow&&d.pushShadow(rt))}),d.setupLights();let ut=new Set;return I.traverse(function(rt){if(!(rt.isMesh||rt.isPoints||rt.isLine||rt.isSprite))return;let St=rt.material;if(St)if(Array.isArray(St))for(let Qt=0;Qt<St.length;Qt++){let wt=St[Qt];Ie(wt,ct,rt),ut.add(wt)}else Ie(St,ct,rt),ut.add(St)}),d=_.pop(),ut},this.compileAsync=function(I,it,ct=null){let ut=this.compile(I,it,ct);return new Promise(rt=>{function St(){if(ut.forEach(function(Qt){ht.get(Qt).currentProgram.isReady()&&ut.delete(Qt)}),ut.size===0){rt(I);return}setTimeout(St,10)}q.get("KHR_parallel_shader_compile")!==null?St():setTimeout(St,10)})};let Wn=null;function ni(I){Wn&&Wn(I)}function ao(){Dn.stop()}function ra(){Dn.start()}let Dn=new Pp;Dn.setAnimationLoop(ni),typeof self<"u"&&Dn.setContext(self),this.setAnimationLoop=function(I){Wn=I,K.setAnimationLoop(I),I===null?Dn.stop():Dn.start()},K.addEventListener("sessionstart",ao),K.addEventListener("sessionend",ra),this.render=function(I,it){if(it!==void 0&&it.isCamera!==!0){console.error("THREE.WebGLRenderer.render: camera is not an instance of THREE.Camera.");return}if(C===!0)return;if(I.matrixWorldAutoUpdate===!0&&I.updateMatrixWorld(),it.parent===null&&it.matrixWorldAutoUpdate===!0&&it.updateMatrixWorld(),K.enabled===!0&&K.isPresenting===!0&&(K.cameraAutoUpdate===!0&&K.updateCamera(it),it=K.getCamera()),I.isScene===!0&&I.onBeforeRender(M,I,it,L),d=le.get(I,_.length),d.init(it),_.push(d),lt.multiplyMatrices(it.projectionMatrix,it.matrixWorldInverse),k.setFromProjectionMatrix(lt),N=this.localClippingEnabled,B=Ct.init(this.clippingPlanes,N),m=Xt.get(I,R.length),m.init(),R.push(m),K.enabled===!0&&K.isPresenting===!0){let St=M.xr.getDepthSensingMesh();St!==null&&Ui(St,it,-1/0,M.sortObjects)}Ui(I,it,0,M.sortObjects),m.finish(),M.sortObjects===!0&&m.sort(_t,Tt),W=K.enabled===!1||K.isPresenting===!1||K.hasDepthSensing()===!1,W&&ee.addToRenderList(m,I),this.info.render.frame++,B===!0&&Ct.beginShadows();let ct=d.state.shadowsArray;Vt.render(ct,I,it),B===!0&&Ct.endShadows(),this.info.autoReset===!0&&this.info.reset();let ut=m.opaque,rt=m.transmissive;if(d.setupLights(),it.isArrayCamera){let St=it.cameras;if(rt.length>0)for(let Qt=0,wt=St.length;Qt<wt;Qt++){let Wt=St[Qt];Tl(ut,rt,I,Wt)}W&&ee.render(I);for(let Qt=0,wt=St.length;Qt<wt;Qt++){let Wt=St[Qt];wl(m,I,Wt,Wt.viewport)}}else rt.length>0&&Tl(ut,rt,I,it),W&&ee.render(I),wl(m,I,it);L!==null&&w===0&&(P.updateMultisampleRenderTarget(L),P.updateRenderTargetMipmap(L)),I.isScene===!0&&I.onAfterRender(M,I,it),ke.resetDefaultState(),v=-1,x=null,_.pop(),_.length>0?(d=_[_.length-1],B===!0&&Ct.setGlobalState(M.clippingPlanes,d.state.camera)):d=null,R.pop(),R.length>0?m=R[R.length-1]:m=null};function Ui(I,it,ct,ut){if(I.visible===!1)return;if(I.layers.test(it.layers)){if(I.isGroup)ct=I.renderOrder;else if(I.isLOD)I.autoUpdate===!0&&I.update(it);else if(I.isLight)d.pushLight(I),I.castShadow&&d.pushShadow(I);else if(I.isSprite){if(!I.frustumCulled||k.intersectsSprite(I)){ut&&H.setFromMatrixPosition(I.matrixWorld).applyMatrix4(lt);let Qt=mt.update(I),wt=I.material;wt.visible&&m.push(I,Qt,wt,ct,H.z,null)}}else if((I.isMesh||I.isLine||I.isPoints)&&(!I.frustumCulled||k.intersectsObject(I))){let Qt=mt.update(I),wt=I.material;if(ut&&(I.boundingSphere!==void 0?(I.boundingSphere===null&&I.computeBoundingSphere(),H.copy(I.boundingSphere.center)):(Qt.boundingSphere===null&&Qt.computeBoundingSphere(),H.copy(Qt.boundingSphere.center)),H.applyMatrix4(I.matrixWorld).applyMatrix4(lt)),Array.isArray(wt)){let Wt=Qt.groups;for(let re=0,oe=Wt.length;re<oe;re++){let Jt=Wt[re],Ae=wt[Jt.materialIndex];Ae&&Ae.visible&&m.push(I,Qt,Ae,ct,H.z,Jt)}}else wt.visible&&m.push(I,Qt,wt,ct,H.z,null)}}let St=I.children;for(let Qt=0,wt=St.length;Qt<wt;Qt++)Ui(St[Qt],it,ct,ut)}function wl(I,it,ct,ut){let rt=I.opaque,St=I.transmissive,Qt=I.transparent;d.setupLightsView(ct),B===!0&&Ct.setGlobalState(M.clippingPlanes,ct),ut&&F.viewport(U.copy(ut)),rt.length>0&&Vs(rt,it,ct),St.length>0&&Vs(St,it,ct),Qt.length>0&&Vs(Qt,it,ct),F.buffers.depth.setTest(!0),F.buffers.depth.setMask(!0),F.buffers.color.setMask(!0),F.setPolygonOffset(!1)}function Tl(I,it,ct,ut){if((ct.isScene===!0?ct.overrideMaterial:null)!==null)return;d.state.transmissionRenderTarget[ut.id]===void 0&&(d.state.transmissionRenderTarget[ut.id]=new wi(1,1,{generateMipmaps:!0,type:q.has("EXT_color_buffer_half_float")||q.has("EXT_color_buffer_float")?lr:as,minFilter:os,samples:4,stencilBuffer:r,resolveDepthBuffer:!1,resolveStencilBuffer:!1,colorSpace:De.workingColorSpace}));let St=d.state.transmissionRenderTarget[ut.id],Qt=ut.viewport||U;St.setSize(Qt.z*M.transmissionResolutionScale,Qt.w*M.transmissionResolutionScale);let wt=M.getRenderTarget();M.setRenderTarget(St),M.getClearColor($),at=M.getClearAlpha(),at<1&&M.setClearColor(16777215,.5),M.clear(),W&&ee.render(ct);let Wt=M.toneMapping;M.toneMapping=Qi;let re=ut.viewport;if(ut.viewport!==void 0&&(ut.viewport=void 0),d.setupLightsView(ut),B===!0&&Ct.setGlobalState(M.clippingPlanes,ut),Vs(I,ct,ut),P.updateMultisampleRenderTarget(St),P.updateRenderTargetMipmap(St),q.has("WEBGL_multisampled_render_to_texture")===!1){let oe=!1;for(let Jt=0,Ae=it.length;Jt<Ae;Jt++){let Pe=it[Jt],be=Pe.object,Ye=Pe.geometry,Ce=Pe.material,ne=Pe.group;if(Ce.side===li&&be.layers.test(ut.layers)){let yn=Ce.side;Ce.side=On,Ce.needsUpdate=!0,Mr(be,ct,ut,Ye,Ce,ne),Ce.side=yn,Ce.needsUpdate=!0,oe=!0}}oe===!0&&(P.updateMultisampleRenderTarget(St),P.updateRenderTargetMipmap(St))}M.setRenderTarget(wt),M.setClearColor($,at),re!==void 0&&(ut.viewport=re),M.toneMapping=Wt}function Vs(I,it,ct){let ut=it.isScene===!0?it.overrideMaterial:null;for(let rt=0,St=I.length;rt<St;rt++){let Qt=I[rt],wt=Qt.object,Wt=Qt.geometry,re=ut===null?Qt.material:ut,oe=Qt.group;wt.layers.test(ct.layers)&&Mr(wt,it,ct,Wt,re,oe)}}function Mr(I,it,ct,ut,rt,St){I.onBeforeRender(M,it,ct,ut,rt,St),I.modelViewMatrix.multiplyMatrices(ct.matrixWorldInverse,I.matrixWorld),I.normalMatrix.getNormalMatrix(I.modelViewMatrix),rt.onBeforeRender(M,it,ct,ut,I,St),rt.transparent===!0&&rt.side===li&&rt.forceSinglePass===!1?(rt.side=On,rt.needsUpdate=!0,M.renderBufferDirect(ct,it,ut,rt,I,St),rt.side=As,rt.needsUpdate=!0,M.renderBufferDirect(ct,it,ut,rt,I,St),rt.side=li):M.renderBufferDirect(ct,it,ut,rt,I,St),I.onAfterRender(M,it,ct,ut,rt,St)}function $i(I,it,ct){it.isScene!==!0&&(it=st);let ut=ht.get(I),rt=d.state.lights,St=d.state.shadowsArray,Qt=rt.state.version,wt=Bt.getParameters(I,rt.state,St,it,ct),Wt=Bt.getProgramCacheKey(wt),re=ut.programs;ut.environment=I.isMeshStandardMaterial?it.environment:null,ut.fog=it.fog,ut.envMap=(I.isMeshStandardMaterial?ot:E).get(I.envMap||ut.environment),ut.envMapRotation=ut.environment!==null&&I.envMap===null?it.environmentRotation:I.envMapRotation,re===void 0&&(I.addEventListener("dispose",de),re=new Map,ut.programs=re);let oe=re.get(Wt);if(oe!==void 0){if(ut.currentProgram===oe&&ut.lightsStateVersion===Qt)return Rl(I,wt),oe}else wt.uniforms=Bt.getUniforms(I),I.onBeforeCompile(wt,M),oe=Bt.acquireProgram(wt,Wt),re.set(Wt,oe),ut.uniforms=wt.uniforms;let Jt=ut.uniforms;return(!I.isShaderMaterial&&!I.isRawShaderMaterial||I.clipping===!0)&&(Jt.clippingPlanes=Ct.uniform),Rl(I,wt),ut.needsLights=gn(I),ut.lightsStateVersion=Qt,ut.needsLights&&(Jt.ambientLightColor.value=rt.state.ambient,Jt.lightProbe.value=rt.state.probe,Jt.directionalLights.value=rt.state.directional,Jt.directionalLightShadows.value=rt.state.directionalShadow,Jt.spotLights.value=rt.state.spot,Jt.spotLightShadows.value=rt.state.spotShadow,Jt.rectAreaLights.value=rt.state.rectArea,Jt.ltc_1.value=rt.state.rectAreaLTC1,Jt.ltc_2.value=rt.state.rectAreaLTC2,Jt.pointLights.value=rt.state.point,Jt.pointLightShadows.value=rt.state.pointShadow,Jt.hemisphereLights.value=rt.state.hemi,Jt.directionalShadowMap.value=rt.state.directionalShadowMap,Jt.directionalShadowMatrix.value=rt.state.directionalShadowMatrix,Jt.spotShadowMap.value=rt.state.spotShadowMap,Jt.spotLightMatrix.value=rt.state.spotLightMatrix,Jt.spotLightMap.value=rt.state.spotLightMap,Jt.pointShadowMap.value=rt.state.pointShadowMap,Jt.pointShadowMatrix.value=rt.state.pointShadowMatrix),ut.currentProgram=oe,ut.uniformsList=null,oe}function Al(I){if(I.uniformsList===null){let it=I.currentProgram.getUniforms();I.uniformsList=qo.seqWithValue(it.seq,I.uniforms)}return I.uniformsList}function Rl(I,it){let ct=ht.get(I);ct.outputColorSpace=it.outputColorSpace,ct.batching=it.batching,ct.batchingColor=it.batchingColor,ct.instancing=it.instancing,ct.instancingColor=it.instancingColor,ct.instancingMorph=it.instancingMorph,ct.skinning=it.skinning,ct.morphTargets=it.morphTargets,ct.morphNormals=it.morphNormals,ct.morphColors=it.morphColors,ct.morphTargetsCount=it.morphTargetsCount,ct.numClippingPlanes=it.numClippingPlanes,ct.numIntersection=it.numClipIntersection,ct.vertexAlphas=it.vertexAlphas,ct.vertexTangents=it.vertexTangents,ct.toneMapping=it.toneMapping}function nh(I,it,ct,ut,rt){it.isScene!==!0&&(it=st),P.resetTextureUnits();let St=it.fog,Qt=ut.isMeshStandardMaterial?it.environment:null,wt=L===null?M.outputColorSpace:L.isXRRenderTarget===!0?L.texture.colorSpace:Fr,Wt=(ut.isMeshStandardMaterial?ot:E).get(ut.envMap||Qt),re=ut.vertexColors===!0&&!!ct.attributes.color&&ct.attributes.color.itemSize===4,oe=!!ct.attributes.tangent&&(!!ut.normalMap||ut.anisotropy>0),Jt=!!ct.morphAttributes.position,Ae=!!ct.morphAttributes.normal,Pe=!!ct.morphAttributes.color,be=Qi;ut.toneMapped&&(L===null||L.isXRRenderTarget===!0)&&(be=M.toneMapping);let Ye=ct.morphAttributes.position||ct.morphAttributes.normal||ct.morphAttributes.color,Ce=Ye!==void 0?Ye.length:0,ne=ht.get(ut),yn=d.state.lights;if(B===!0&&(N===!0||I!==x)){let Xe=I===x&&ut.id===v;Ct.setState(ut,I,Xe)}let Fe=!1;ut.version===ne.__version?(ne.needsLights&&ne.lightsStateVersion!==yn.state.version||ne.outputColorSpace!==wt||rt.isBatchedMesh&&ne.batching===!1||!rt.isBatchedMesh&&ne.batching===!0||rt.isBatchedMesh&&ne.batchingColor===!0&&rt.colorTexture===null||rt.isBatchedMesh&&ne.batchingColor===!1&&rt.colorTexture!==null||rt.isInstancedMesh&&ne.instancing===!1||!rt.isInstancedMesh&&ne.instancing===!0||rt.isSkinnedMesh&&ne.skinning===!1||!rt.isSkinnedMesh&&ne.skinning===!0||rt.isInstancedMesh&&ne.instancingColor===!0&&rt.instanceColor===null||rt.isInstancedMesh&&ne.instancingColor===!1&&rt.instanceColor!==null||rt.isInstancedMesh&&ne.instancingMorph===!0&&rt.morphTexture===null||rt.isInstancedMesh&&ne.instancingMorph===!1&&rt.morphTexture!==null||ne.envMap!==Wt||ut.fog===!0&&ne.fog!==St||ne.numClippingPlanes!==void 0&&(ne.numClippingPlanes!==Ct.numPlanes||ne.numIntersection!==Ct.numIntersection)||ne.vertexAlphas!==re||ne.vertexTangents!==oe||ne.morphTargets!==Jt||ne.morphNormals!==Ae||ne.morphColors!==Pe||ne.toneMapping!==be||ne.morphTargetsCount!==Ce)&&(Fe=!0):(Fe=!0,ne.__version=ut.version);let ie=ne.currentProgram;Fe===!0&&(ie=$i(ut,it,rt));let Qs=!1,Oe=!1,br=!1,Le=ie.getUniforms(),Nn=ne.uniforms;if(F.useProgram(ie.program)&&(Qs=!0,Oe=!0,br=!0),ut.id!==v&&(v=ut.id,Oe=!0),Qs||x!==I){F.buffers.depth.getReversed()?(T.copy(I.projectionMatrix),jd(T),tp(T),Le.setValue(b,"projectionMatrix",T)):Le.setValue(b,"projectionMatrix",I.projectionMatrix),Le.setValue(b,"viewMatrix",I.matrixWorldInverse);let Hn=Le.map.cameraPosition;Hn!==void 0&&Hn.setValue(b,tt.setFromMatrixPosition(I.matrixWorld)),nt.logarithmicDepthBuffer&&Le.setValue(b,"logDepthBufFC",2/(Math.log(I.far+1)/Math.LN2)),(ut.isMeshPhongMaterial||ut.isMeshToonMaterial||ut.isMeshLambertMaterial||ut.isMeshBasicMaterial||ut.isMeshStandardMaterial||ut.isShaderMaterial)&&Le.setValue(b,"isOrthographic",I.isOrthographicCamera===!0),x!==I&&(x=I,Oe=!0,br=!0)}if(rt.isSkinnedMesh){Le.setOptional(b,rt,"bindMatrix"),Le.setOptional(b,rt,"bindMatrixInverse");let Xe=rt.skeleton;Xe&&(Xe.boneTexture===null&&Xe.computeBoneTexture(),Le.setValue(b,"boneTexture",Xe.boneTexture,P))}rt.isBatchedMesh&&(Le.setOptional(b,rt,"batchingTexture"),Le.setValue(b,"batchingTexture",rt._matricesTexture,P),Le.setOptional(b,rt,"batchingIdTexture"),Le.setValue(b,"batchingIdTexture",rt._indirectTexture,P),Le.setOptional(b,rt,"batchingColorTexture"),rt._colorsTexture!==null&&Le.setValue(b,"batchingColorTexture",rt._colorsTexture,P));let kn=ct.morphAttributes;if((kn.position!==void 0||kn.normal!==void 0||kn.color!==void 0)&&kt.update(rt,ct,ie),(Oe||ne.receiveShadow!==rt.receiveShadow)&&(ne.receiveShadow=rt.receiveShadow,Le.setValue(b,"receiveShadow",rt.receiveShadow)),ut.isMeshGouraudMaterial&&ut.envMap!==null&&(Nn.envMap.value=Wt,Nn.flipEnvMap.value=Wt.isCubeTexture&&Wt.isRenderTargetTexture===!1?-1:1),ut.isMeshStandardMaterial&&ut.envMap===null&&it.environment!==null&&(Nn.envMapIntensity.value=it.environmentIntensity),Oe&&(Le.setValue(b,"toneMappingExposure",M.toneMappingExposure),ne.needsLights&&ds(Nn,br),St&&ut.fog===!0&&Pt.refreshFogUniforms(Nn,St),Pt.refreshMaterialUniforms(Nn,ut,G,dt,d.state.transmissionRenderTarget[I.id]),qo.upload(b,Al(ne),Nn,P)),ut.isShaderMaterial&&ut.uniformsNeedUpdate===!0&&(qo.upload(b,Al(ne),Nn,P),ut.uniformsNeedUpdate=!1),ut.isSpriteMaterial&&Le.setValue(b,"center",rt.center),Le.setValue(b,"modelViewMatrix",rt.modelViewMatrix),Le.setValue(b,"normalMatrix",rt.normalMatrix),Le.setValue(b,"modelMatrix",rt.matrixWorld),ut.isShaderMaterial||ut.isRawShaderMaterial){let Xe=ut.uniformsGroups;for(let Hn=0,oa=Xe.length;Hn<oa;Hn++){let ps=Xe[Hn];j.update(ps,ie),j.bind(ps,ie)}}return ie}function ds(I,it){I.ambientLightColor.needsUpdate=it,I.lightProbe.needsUpdate=it,I.directionalLights.needsUpdate=it,I.directionalLightShadows.needsUpdate=it,I.pointLights.needsUpdate=it,I.pointLightShadows.needsUpdate=it,I.spotLights.needsUpdate=it,I.spotLightShadows.needsUpdate=it,I.rectAreaLights.needsUpdate=it,I.hemisphereLights.needsUpdate=it}function gn(I){return I.isMeshLambertMaterial||I.isMeshToonMaterial||I.isMeshPhongMaterial||I.isMeshStandardMaterial||I.isShadowMaterial||I.isShaderMaterial&&I.lights===!0}this.getActiveCubeFace=function(){return A},this.getActiveMipmapLevel=function(){return w},this.getRenderTarget=function(){return L},this.setRenderTargetTextures=function(I,it,ct){ht.get(I.texture).__webglTexture=it,ht.get(I.depthTexture).__webglTexture=ct;let ut=ht.get(I);ut.__hasExternalTextures=!0,ut.__autoAllocateDepthBuffer=ct===void 0,ut.__autoAllocateDepthBuffer||q.has("WEBGL_multisampled_render_to_texture")===!0&&(console.warn("THREE.WebGLRenderer: Render-to-texture extension was disabled because an external texture was provided"),ut.__useRenderToTexture=!1)},this.setRenderTargetFramebuffer=function(I,it){let ct=ht.get(I);ct.__webglFramebuffer=it,ct.__useDefaultFramebuffer=it===void 0};let Cl=b.createFramebuffer();this.setRenderTarget=function(I,it=0,ct=0){L=I,A=it,w=ct;let ut=!0,rt=null,St=!1,Qt=!1;if(I){let Wt=ht.get(I);if(Wt.__useDefaultFramebuffer!==void 0)F.bindFramebuffer(b.FRAMEBUFFER,null),ut=!1;else if(Wt.__webglFramebuffer===void 0)P.setupRenderTarget(I);else if(Wt.__hasExternalTextures)P.rebindTextures(I,ht.get(I.texture).__webglTexture,ht.get(I.depthTexture).__webglTexture);else if(I.depthBuffer){let Jt=I.depthTexture;if(Wt.__boundDepthTexture!==Jt){if(Jt!==null&&ht.has(Jt)&&(I.width!==Jt.image.width||I.height!==Jt.image.height))throw new Error("WebGLRenderTarget: Attached DepthTexture is initialized to the incorrect size.");P.setupDepthRenderbuffer(I)}}let re=I.texture;(re.isData3DTexture||re.isDataArrayTexture||re.isCompressedArrayTexture)&&(Qt=!0);let oe=ht.get(I).__webglFramebuffer;I.isWebGLCubeRenderTarget?(Array.isArray(oe[it])?rt=oe[it][ct]:rt=oe[it],St=!0):I.samples>0&&P.useMultisampledRTT(I)===!1?rt=ht.get(I).__webglMultisampledFramebuffer:Array.isArray(oe)?rt=oe[ct]:rt=oe,U.copy(I.viewport),z.copy(I.scissor),Z=I.scissorTest}else U.copy(Rt).multiplyScalar(G).floor(),z.copy(Zt).multiplyScalar(G).floor(),Z=se;if(ct!==0&&(rt=Cl),F.bindFramebuffer(b.FRAMEBUFFER,rt)&&ut&&F.drawBuffers(I,rt),F.viewport(U),F.scissor(z),F.setScissorTest(Z),St){let Wt=ht.get(I.texture);b.framebufferTexture2D(b.FRAMEBUFFER,b.COLOR_ATTACHMENT0,b.TEXTURE_CUBE_MAP_POSITIVE_X+it,Wt.__webglTexture,ct)}else if(Qt){let Wt=ht.get(I.texture),re=it;b.framebufferTextureLayer(b.FRAMEBUFFER,b.COLOR_ATTACHMENT0,Wt.__webglTexture,ct,re)}else if(I!==null&&ct!==0){let Wt=ht.get(I.texture);b.framebufferTexture2D(b.FRAMEBUFFER,b.COLOR_ATTACHMENT0,b.TEXTURE_2D,Wt.__webglTexture,ct)}v=-1},this.readRenderTargetPixels=function(I,it,ct,ut,rt,St,Qt){if(!(I&&I.isWebGLRenderTarget)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not THREE.WebGLRenderTarget.");return}let wt=ht.get(I).__webglFramebuffer;if(I.isWebGLCubeRenderTarget&&Qt!==void 0&&(wt=wt[Qt]),wt){F.bindFramebuffer(b.FRAMEBUFFER,wt);try{let Wt=I.texture,re=Wt.format,oe=Wt.type;if(!nt.textureFormatReadable(re)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not in RGBA or implementation defined format.");return}if(!nt.textureTypeReadable(oe)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not in UnsignedByteType or implementation defined type.");return}it>=0&&it<=I.width-ut&&ct>=0&&ct<=I.height-rt&&b.readPixels(it,ct,ut,rt,me.convert(re),me.convert(oe),St)}finally{let Wt=L!==null?ht.get(L).__webglFramebuffer:null;F.bindFramebuffer(b.FRAMEBUFFER,Wt)}}},this.readRenderTargetPixelsAsync=async function(I,it,ct,ut,rt,St,Qt){if(!(I&&I.isWebGLRenderTarget))throw new Error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not THREE.WebGLRenderTarget.");let wt=ht.get(I).__webglFramebuffer;if(I.isWebGLCubeRenderTarget&&Qt!==void 0&&(wt=wt[Qt]),wt){let Wt=I.texture,re=Wt.format,oe=Wt.type;if(!nt.textureFormatReadable(re))throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: renderTarget is not in RGBA or implementation defined format.");if(!nt.textureTypeReadable(oe))throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: renderTarget is not in UnsignedByteType or implementation defined type.");if(it>=0&&it<=I.width-ut&&ct>=0&&ct<=I.height-rt){F.bindFramebuffer(b.FRAMEBUFFER,wt);let Jt=b.createBuffer();b.bindBuffer(b.PIXEL_PACK_BUFFER,Jt),b.bufferData(b.PIXEL_PACK_BUFFER,St.byteLength,b.STREAM_READ),b.readPixels(it,ct,ut,rt,me.convert(re),me.convert(oe),0);let Ae=L!==null?ht.get(L).__webglFramebuffer:null;F.bindFramebuffer(b.FRAMEBUFFER,Ae);let Pe=b.fenceSync(b.SYNC_GPU_COMMANDS_COMPLETE,0);return b.flush(),await Jd(b,Pe,4),b.bindBuffer(b.PIXEL_PACK_BUFFER,Jt),b.getBufferSubData(b.PIXEL_PACK_BUFFER,0,St),b.deleteBuffer(Jt),b.deleteSync(Pe),St}else throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: requested read bounds are out of range.")}},this.copyFramebufferToTexture=function(I,it=null,ct=0){I.isTexture!==!0&&(cr("WebGLRenderer: copyFramebufferToTexture function signature has changed."),it=arguments[0]||null,I=arguments[1]);let ut=Math.pow(2,-ct),rt=Math.floor(I.image.width*ut),St=Math.floor(I.image.height*ut),Qt=it!==null?it.x:0,wt=it!==null?it.y:0;P.setTexture2D(I,0),b.copyTexSubImage2D(b.TEXTURE_2D,ct,0,0,Qt,wt,rt,St),F.unbindTexture()};let Pl=b.createFramebuffer(),lo=b.createFramebuffer();this.copyTextureToTexture=function(I,it,ct=null,ut=null,rt=0,St=null){I.isTexture!==!0&&(cr("WebGLRenderer: copyTextureToTexture function signature has changed."),ut=arguments[0]||null,I=arguments[1],it=arguments[2],St=arguments[3]||0,ct=null),St===null&&(rt!==0?(cr("WebGLRenderer: copyTextureToTexture function signature has changed to support src and dst mipmap levels."),St=rt,rt=0):St=0);let Qt,wt,Wt,re,oe,Jt,Ae,Pe,be,Ye=I.isCompressedTexture?I.mipmaps[St]:I.image;if(ct!==null)Qt=ct.max.x-ct.min.x,wt=ct.max.y-ct.min.y,Wt=ct.isBox3?ct.max.z-ct.min.z:1,re=ct.min.x,oe=ct.min.y,Jt=ct.isBox3?ct.min.z:0;else{let kn=Math.pow(2,-rt);Qt=Math.floor(Ye.width*kn),wt=Math.floor(Ye.height*kn),I.isDataArrayTexture?Wt=Ye.depth:I.isData3DTexture?Wt=Math.floor(Ye.depth*kn):Wt=1,re=0,oe=0,Jt=0}ut!==null?(Ae=ut.x,Pe=ut.y,be=ut.z):(Ae=0,Pe=0,be=0);let Ce=me.convert(it.format),ne=me.convert(it.type),yn;it.isData3DTexture?(P.setTexture3D(it,0),yn=b.TEXTURE_3D):it.isDataArrayTexture||it.isCompressedArrayTexture?(P.setTexture2DArray(it,0),yn=b.TEXTURE_2D_ARRAY):(P.setTexture2D(it,0),yn=b.TEXTURE_2D),b.pixelStorei(b.UNPACK_FLIP_Y_WEBGL,it.flipY),b.pixelStorei(b.UNPACK_PREMULTIPLY_ALPHA_WEBGL,it.premultiplyAlpha),b.pixelStorei(b.UNPACK_ALIGNMENT,it.unpackAlignment);let Fe=b.getParameter(b.UNPACK_ROW_LENGTH),ie=b.getParameter(b.UNPACK_IMAGE_HEIGHT),Qs=b.getParameter(b.UNPACK_SKIP_PIXELS),Oe=b.getParameter(b.UNPACK_SKIP_ROWS),br=b.getParameter(b.UNPACK_SKIP_IMAGES);b.pixelStorei(b.UNPACK_ROW_LENGTH,Ye.width),b.pixelStorei(b.UNPACK_IMAGE_HEIGHT,Ye.height),b.pixelStorei(b.UNPACK_SKIP_PIXELS,re),b.pixelStorei(b.UNPACK_SKIP_ROWS,oe),b.pixelStorei(b.UNPACK_SKIP_IMAGES,Jt);let Le=I.isDataArrayTexture||I.isData3DTexture,Nn=it.isDataArrayTexture||it.isData3DTexture;if(I.isDepthTexture){let kn=ht.get(I),Xe=ht.get(it),Hn=ht.get(kn.__renderTarget),oa=ht.get(Xe.__renderTarget);F.bindFramebuffer(b.READ_FRAMEBUFFER,Hn.__webglFramebuffer),F.bindFramebuffer(b.DRAW_FRAMEBUFFER,oa.__webglFramebuffer);for(let ps=0;ps<Wt;ps++)Le&&(b.framebufferTextureLayer(b.READ_FRAMEBUFFER,b.COLOR_ATTACHMENT0,ht.get(I).__webglTexture,rt,Jt+ps),b.framebufferTextureLayer(b.DRAW_FRAMEBUFFER,b.COLOR_ATTACHMENT0,ht.get(it).__webglTexture,St,be+ps)),b.blitFramebuffer(re,oe,Qt,wt,Ae,Pe,Qt,wt,b.DEPTH_BUFFER_BIT,b.NEAREST);F.bindFramebuffer(b.READ_FRAMEBUFFER,null),F.bindFramebuffer(b.DRAW_FRAMEBUFFER,null)}else if(rt!==0||I.isRenderTargetTexture||ht.has(I)){let kn=ht.get(I),Xe=ht.get(it);F.bindFramebuffer(b.READ_FRAMEBUFFER,Pl),F.bindFramebuffer(b.DRAW_FRAMEBUFFER,lo);for(let Hn=0;Hn<Wt;Hn++)Le?b.framebufferTextureLayer(b.READ_FRAMEBUFFER,b.COLOR_ATTACHMENT0,kn.__webglTexture,rt,Jt+Hn):b.framebufferTexture2D(b.READ_FRAMEBUFFER,b.COLOR_ATTACHMENT0,b.TEXTURE_2D,kn.__webglTexture,rt),Nn?b.framebufferTextureLayer(b.DRAW_FRAMEBUFFER,b.COLOR_ATTACHMENT0,Xe.__webglTexture,St,be+Hn):b.framebufferTexture2D(b.DRAW_FRAMEBUFFER,b.COLOR_ATTACHMENT0,b.TEXTURE_2D,Xe.__webglTexture,St),rt!==0?b.blitFramebuffer(re,oe,Qt,wt,Ae,Pe,Qt,wt,b.COLOR_BUFFER_BIT,b.NEAREST):Nn?b.copyTexSubImage3D(yn,St,Ae,Pe,be+Hn,re,oe,Qt,wt):b.copyTexSubImage2D(yn,St,Ae,Pe,re,oe,Qt,wt);F.bindFramebuffer(b.READ_FRAMEBUFFER,null),F.bindFramebuffer(b.DRAW_FRAMEBUFFER,null)}else Nn?I.isDataTexture||I.isData3DTexture?b.texSubImage3D(yn,St,Ae,Pe,be,Qt,wt,Wt,Ce,ne,Ye.data):it.isCompressedArrayTexture?b.compressedTexSubImage3D(yn,St,Ae,Pe,be,Qt,wt,Wt,Ce,Ye.data):b.texSubImage3D(yn,St,Ae,Pe,be,Qt,wt,Wt,Ce,ne,Ye):I.isDataTexture?b.texSubImage2D(b.TEXTURE_2D,St,Ae,Pe,Qt,wt,Ce,ne,Ye.data):I.isCompressedTexture?b.compressedTexSubImage2D(b.TEXTURE_2D,St,Ae,Pe,Ye.width,Ye.height,Ce,Ye.data):b.texSubImage2D(b.TEXTURE_2D,St,Ae,Pe,Qt,wt,Ce,ne,Ye);b.pixelStorei(b.UNPACK_ROW_LENGTH,Fe),b.pixelStorei(b.UNPACK_IMAGE_HEIGHT,ie),b.pixelStorei(b.UNPACK_SKIP_PIXELS,Qs),b.pixelStorei(b.UNPACK_SKIP_ROWS,Oe),b.pixelStorei(b.UNPACK_SKIP_IMAGES,br),St===0&&it.generateMipmaps&&b.generateMipmap(yn),F.unbindTexture()},this.copyTextureToTexture3D=function(I,it,ct=null,ut=null,rt=0){return I.isTexture!==!0&&(cr("WebGLRenderer: copyTextureToTexture3D function signature has changed."),ct=arguments[0]||null,ut=arguments[1]||null,I=arguments[2],it=arguments[3],rt=arguments[4]||0),cr('WebGLRenderer: copyTextureToTexture3D function has been deprecated. Use "copyTextureToTexture" instead.'),this.copyTextureToTexture(I,it,ct,ut,rt)},this.initRenderTarget=function(I){ht.get(I).__webglFramebuffer===void 0&&P.setupRenderTarget(I)},this.initTexture=function(I){I.isCubeTexture?P.setTextureCube(I,0):I.isData3DTexture?P.setTexture3D(I,0):I.isDataArrayTexture||I.isCompressedArrayTexture?P.setTexture2DArray(I,0):P.setTexture2D(I,0),F.unbindTexture()},this.resetState=function(){A=0,w=0,L=null,F.reset(),ke.reset()},typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("observe",{detail:this}))}get coordinateSystem(){return ns}get outputColorSpace(){return this._outputColorSpace}set outputColorSpace(t){this._outputColorSpace=t;let e=this.getContext();e.drawingBufferColorspace=De._getDrawingBufferColorSpace(t),e.unpackColorSpace=De._getUnpackColorSpace()}};var Up="1.3.32";function Hp(i,t,e){return Math.max(i,Math.min(t,e))}function B3(i,t,e){return(1-e)*i+e*t}function k3(i,t,e,n){return B3(i,t,1-Math.exp(-e*n))}function Fp(i,t){return(i%t+t)%t}var H3=.05,z3=class{isRunning=!1;value=0;from=0;to=0;currentTime=0;lerp;duration;easing;onUpdate;advance(i){if(!this.isRunning)return;let t=!1;if(this.duration&&this.easing){this.currentTime+=i;let e=Hp(0,this.currentTime/this.duration,1);t=e>=1;let n=t?1:this.easing(e);this.value=this.from+(this.to-this.from)*n}else this.lerp?(this.value=k3(this.value,this.to,this.lerp*60,i),Math.abs(this.to-this.value)<H3&&(this.value=this.to,t=!0)):(this.value=this.to,t=!0);t&&this.stop(),this.onUpdate?.(this.value,t)}stop(){this.isRunning=!1}fromTo(i,t,{lerp:e,duration:n,easing:s,onStart:r,onUpdate:o}){this.from=this.value=i,this.to=t,this.lerp=e,this.duration=n,this.easing=s,this.currentTime=0,this.isRunning=!0,r?.(),this.onUpdate=o}};function V3(i,t){let e;return function(...n){clearTimeout(e),e=setTimeout(()=>{e=void 0,i.apply(this,n)},t)}}var Q3=class{wrapper;content;width=0;height=0;scrollHeight=0;scrollWidth=0;debouncedResize;wrapperResizeObserver;contentResizeObserver;constructor(i,t,{autoResize:e=!0,debounce:n=250}={}){this.wrapper=i,this.content=t,e&&(this.debouncedResize=V3(this.resize,n),this.wrapper instanceof Window?window.addEventListener("resize",this.debouncedResize):(this.wrapperResizeObserver=new ResizeObserver(this.debouncedResize),this.wrapperResizeObserver.observe(this.wrapper)),this.contentResizeObserver=new ResizeObserver(this.debouncedResize),this.contentResizeObserver.observe(this.content)),this.resize()}destroy(){this.wrapperResizeObserver?.disconnect(),this.contentResizeObserver?.disconnect(),this.wrapper===window&&this.debouncedResize&&window.removeEventListener("resize",this.debouncedResize)}resize=()=>{this.onWrapperResize(),this.onContentResize()};onWrapperResize=()=>{this.wrapper instanceof Window?(this.width=window.innerWidth,this.height=window.innerHeight):(this.width=this.wrapper.clientWidth,this.height=this.wrapper.clientHeight)};onContentResize=()=>{this.wrapper instanceof Window?(this.scrollHeight=this.content.scrollHeight,this.scrollWidth=this.content.scrollWidth):(this.scrollHeight=this.wrapper.scrollHeight,this.scrollWidth=this.wrapper.scrollWidth)};get limit(){return{x:this.scrollWidth-this.width,y:this.scrollHeight-this.height}}},zp=class{events={};emit(i,...t){let e=this.events[i]||[];for(let n=0,s=e.length;n<s;n++)e[n]?.(...t)}on(i,t){return this.events[i]?this.events[i].push(t):this.events[i]=[t],()=>{this.events[i]=this.events[i]?.filter(e=>t!==e)}}off(i,t){this.events[i]=this.events[i]?.filter(e=>t!==e)}destroy(){this.events={}}},Op=40,G3=.875,W3=new Set(["button","checkbox","image","reset","submit"]);function X3(i,t){return i instanceof HTMLElement?i.matches("button, summary")||i instanceof HTMLInputElement&&W3.has(i.type)?t===" ":i.isContentEditable||i.matches("input, textarea, select, video, audio, embed, object")||i.localName.includes("-")&&!i.shadowRoot:!1}function q3({key:i,shiftKey:t},e,n,s){if(t&&i!==" ")return;let r=e*G3;if(i==="ArrowUp")return{deltaX:0,deltaY:-40};if(i==="ArrowDown")return{deltaX:0,deltaY:Op};if(i==="ArrowLeft")return{deltaX:-40,deltaY:0};if(i==="ArrowRight")return{deltaX:Op,deltaY:0};if(i==="PageUp")return{deltaX:0,deltaY:-r};if(i==="PageDown")return{deltaX:0,deltaY:r};if(i===" ")return{deltaX:0,deltaY:t?-r:r};if(i==="Home")return{deltaX:0,deltaY:-n};if(i==="End")return{deltaX:0,deltaY:s-n}}var Y3=100/6,hr={passive:!1};function Bp(i,t){return i===1?Y3:i===2?t:1}var Z3=class{element;options;touchStart={x:0,y:0};lastDelta={x:0,y:0};window={width:0,height:0};emitter=new zp;constructor(i,t={wheelMultiplier:1,touchMultiplier:1}){this.element=i,this.options=t,window.addEventListener("resize",this.onWindowResize),this.onWindowResize(),this.element.addEventListener("wheel",this.onWheel,hr),this.element.addEventListener("touchstart",this.onTouchStart,hr),this.element.addEventListener("touchmove",this.onTouchMove,hr),this.element.addEventListener("touchend",this.onTouchEnd,hr)}on(i,t){return this.emitter.on(i,t)}destroy(){this.emitter.destroy(),window.removeEventListener("resize",this.onWindowResize),this.element.removeEventListener("wheel",this.onWheel,hr),this.element.removeEventListener("touchstart",this.onTouchStart,hr),this.element.removeEventListener("touchmove",this.onTouchMove,hr),this.element.removeEventListener("touchend",this.onTouchEnd,hr)}onTouchStart=i=>{let{clientX:t,clientY:e}=i.targetTouches?i.targetTouches[0]:i;this.touchStart.x=t,this.touchStart.y=e,this.lastDelta={x:0,y:0},this.emitter.emit("scroll",{deltaX:0,deltaY:0,event:i})};onTouchMove=i=>{let{clientX:t,clientY:e}=i.targetTouches?i.targetTouches[0]:i,n=-(t-this.touchStart.x)*this.options.touchMultiplier,s=-(e-this.touchStart.y)*this.options.touchMultiplier;this.touchStart.x=t,this.touchStart.y=e,this.lastDelta={x:n,y:s},this.emitter.emit("scroll",{deltaX:n,deltaY:s,event:i})};onTouchEnd=i=>{this.emitter.emit("scroll",{deltaX:this.lastDelta.x,deltaY:this.lastDelta.y,event:i})};onWheel=i=>{let{deltaMode:t}=i,{deltaX:e,deltaY:n}=i,s=Bp(t,this.window.width),r=Bp(t,this.window.height);e*=s,n*=r,e*=this.options.wheelMultiplier,n*=this.options.wheelMultiplier,this.emitter.emit("scroll",{deltaX:e,deltaY:n,event:i})};onWindowResize=()=>{this.window={width:window.innerWidth,height:window.innerHeight}}},kp=i=>Math.min(1,1.001-2**(-10*i)),cl=new WeakMap,Vp=class Qp{_isScrolling=!1;_isStopped=!1;_isLocked=!1;_isManuallyLocked=!1;_preventNextNativeScrollEvent=!1;_resetVelocityTimeout=null;_rafId=null;_isDraggingSelection=!1;_pressedNode=null;nestedInstances=new Set;_nestedSweepFrame=0;_adopter=null;reducedMotionMediaQuery=window.matchMedia("(prefers-reduced-motion: reduce)");isTouching;isIos;time=0;userData={};lastVelocity=0;velocity=0;direction=0;options;targetScroll;animatedScroll;animate=new z3;emitter=new zp;dimensions;virtualScroll;static get(t){return cl.get(t)}constructor({wrapper:t=window,content:e=document.documentElement,eventsTarget:n=t,smoothWheel:s=!0,syncTouch:r=!1,syncTouchLerp:o=.075,touchInertiaExponent:a=1.7,duration:l,easing:c,lerp:h=.1,infinite:u=!1,orientation:f="vertical",gestureOrientation:p=f==="horizontal"?"both":"vertical",touchMultiplier:g=1,wheelMultiplier:y=1,autoResize:m=!0,prevent:d,virtualScroll:R,overscroll:_=!0,autoRaf:M=!1,anchors:C=!1,autoToggle:A=!1,allowNestedScroll:w=!1,__experimental__naiveDimensions:L=!1,naiveDimensions:v=L,stopInertiaOnNavigate:x=!1,respectReducedMotion:U=!0,smoothKeyboard:z=!1}={}){window.lenisVersion=Up,window.lenis||(window.lenis={}),window.lenis.version=Up,f==="horizontal"&&(window.lenis.horizontal=!0),r===!0&&(window.lenis.touch=!0),this.isIos=/(iPad|iPhone|iPod)/g.test(navigator.userAgent),(!t||t===document.documentElement)&&(t=window),typeof l=="number"&&typeof c!="function"?c=kp:typeof c=="function"&&typeof l!="number"&&(l=1),this.options={wrapper:t,content:e,eventsTarget:n,smoothWheel:s,syncTouch:r,syncTouchLerp:o,touchInertiaExponent:a,duration:l,easing:c,lerp:h,infinite:u,gestureOrientation:p,orientation:f,touchMultiplier:g,wheelMultiplier:y,autoResize:m,prevent:d,virtualScroll:R,overscroll:_,autoRaf:M,anchors:C,autoToggle:A,allowNestedScroll:w,naiveDimensions:v,stopInertiaOnNavigate:x,respectReducedMotion:U,smoothKeyboard:z},this.dimensions=new Q3(t,e,{autoResize:m}),this.updateClassName(),this.targetScroll=this.animatedScroll=this.actualScroll,this.options.wrapper.addEventListener("scroll",this.onNativeScroll),this.options.wrapper.addEventListener("scrollend",this.onScrollEnd,{capture:!0}),(this.options.anchors||this.options.stopInertiaOnNavigate)&&this.options.wrapper.addEventListener("click",this.onClick),this.options.wrapper.addEventListener("pointerdown",this.onPointerDown),this.virtualScroll=new Z3(n,{touchMultiplier:g,wheelMultiplier:y}),this.virtualScroll.on("scroll",this.onVirtualScroll),this.options.smoothKeyboard&&(window.addEventListener("keydown",this.onKeyDown),window.addEventListener("keydown",this.onKeyDownCapture,{capture:!0}),window.addEventListener("pointerdown",this.onPress,{capture:!0})),this.options.autoToggle&&(this.checkOverflow(),this.rootElement.addEventListener("transitionend",this.onTransitionEnd)),cl.set(this.rootElement,this)}destroy(){for(let t of this.nestedInstances)t.destroy();this.nestedInstances.clear(),cl.get(this.rootElement)===this&&cl.delete(this.rootElement),this.emitter.destroy(),this._resetVelocityTimeout!==null&&(clearTimeout(this._resetVelocityTimeout),this._resetVelocityTimeout=null),this.options.wrapper.removeEventListener("scroll",this.onNativeScroll),this.options.wrapper.removeEventListener("scrollend",this.onScrollEnd,{capture:!0}),this.options.wrapper.removeEventListener("pointerdown",this.onPointerDown),(this.options.anchors||this.options.stopInertiaOnNavigate)&&this.options.wrapper.removeEventListener("click",this.onClick),this.options.smoothKeyboard&&(window.removeEventListener("keydown",this.onKeyDown),window.removeEventListener("keydown",this.onKeyDownCapture,{capture:!0}),window.removeEventListener("pointerdown",this.onPress,{capture:!0})),this.options.autoToggle&&this.rootElement.removeEventListener("transitionend",this.onTransitionEnd),this.virtualScroll.destroy(),this.dimensions.destroy(),this.cleanUpClassName(),this._rafId&&cancelAnimationFrame(this._rafId)}on(t,e){return this.emitter.on(t,e)}off(t,e){return this.emitter.off(t,e)}onScrollEnd=t=>{t instanceof CustomEvent||(this.isScrolling==="smooth"||this.isScrolling===!1)&&t.stopPropagation()};dispatchScrollendEvent=()=>{this.options.wrapper.dispatchEvent(new CustomEvent("scrollend",{bubbles:this.options.wrapper===window,detail:{lenisScrollEnd:!0}}))};get overflow(){let t=this.isHorizontal?"overflow-x":"overflow-y";return getComputedStyle(this.rootElement)[t]}checkOverflow(){["hidden","clip"].includes(this.overflow)?this.internalStop():this.internalStart()}onTransitionEnd=t=>{t.propertyName?.includes("overflow")&&t.target===this.rootElement&&this.checkOverflow()};setScroll(t){this.isHorizontal?this.options.wrapper.scrollTo({left:t,behavior:"instant"}):this.options.wrapper.scrollTo({top:t,behavior:"instant"})}onClick=t=>{let e=t.composedPath().flatMap(s=>{if(!(s instanceof HTMLAnchorElement&&s.href))return[];try{return[new URL(s.href)]}catch{return[]}}),n=new URL(window.location.href);if(this.options.anchors){let s=e.find(r=>n.host===r.host&&n.pathname===r.pathname&&r.hash);if(s){let r=typeof this.options.anchors=="object"&&this.options.anchors?this.options.anchors:void 0,{hash:o}=s,a=document.getElementById(o.slice(1))?o:o.replace(/(?:%[\da-f]{2})+/gi,l=>{try{return decodeURIComponent(l)}catch{return l}});this.scrollTo(a,r);return}}if(this.options.stopInertiaOnNavigate&&e.some(s=>n.host===s.host&&n.pathname!==s.pathname)){this.internalReset();return}};onPointerDown=t=>{t.button===1&&this.internalReset()};onPress=t=>{t.target instanceof Node&&(this._pressedNode=new WeakRef(t.target))};onKeyDownCapture=()=>{window.removeEventListener("keydown",this.onKeyDown),window.addEventListener("keydown",this.onKeyDown)};onKeyDown=t=>{if(t.defaultPrevented||t.isComposing||t.ctrlKey||t.altKey||t.metaKey)return;let e=t.composedPath();if(X3(e[0],t.key))return;let n=this._pressedNode?.deref();if(e[0]===document.body&&n?.isConnected){e=[];for(let r=n;r;r=r.parentNode??r.host??null)e.push(r)}if(!e.includes(this.rootElement)||this.prefersReducedMotion)return;let s=q3(t,this.isHorizontal?this.dimensions.width:this.dimensions.height,this.options.infinite?Fp(this.targetScroll,this.limit):this.targetScroll,this.limit);s&&this.onVirtualScroll({...s,event:t},e)};isTouchOnSelectionHandle(t){let e=window.getSelection();if(!e||e.isCollapsed||e.rangeCount===0)return!1;let n=t.targetTouches[0]??t.changedTouches[0];if(!n)return!1;let s=e.getRangeAt(0).getClientRects();if(s.length===0)return!1;let r=s[0],o=s[s.length-1],a=40,l=Math.hypot(n.clientX-r.left,n.clientY-r.top)<=a,c=Math.hypot(n.clientX-o.right,n.clientY-o.bottom)<=a;return l||c}onVirtualScroll=(t,e=t.event.composedPath())=>{if(typeof this.options.virtualScroll=="function"&&this.options.virtualScroll(t)===!1)return;let{deltaX:n,deltaY:s,event:r}=t;if(this.emitter.emit("virtual-scroll",{deltaX:n,deltaY:s,event:r}),r.ctrlKey||r.lenisStopPropagation)return;let o=r.type.includes("touch"),a=r.type.includes("wheel"),l=r.type==="keydown";if(o&&this.isIos&&(r.type==="touchstart"&&(this._isDraggingSelection=this.isTouchOnSelectionHandle(r)),this._isDraggingSelection)){r.type==="touchend"&&(this._isDraggingSelection=!1);return}this.isTouching=r.type==="touchstart"||r.type==="touchmove";let c=n===0&&s===0;if(this.options.syncTouch&&o&&r.type==="touchstart"&&c&&!this.isStopped&&!this.isLocked){this.internalReset();return}let h=this.options.gestureOrientation==="vertical"&&s===0||this.options.gestureOrientation==="horizontal"&&n===0,u=this.options.allowNestedScroll==="smooth";if(c||h&&!u)return;let f=Math.abs(n)>=Math.abs(s)?"horizontal":"vertical";if(this._adopter&&f!==(this.isHorizontal?"horizontal":"vertical"))return;let p=e.slice(0,e.indexOf(this.rootElement)),g=this.options.prevent,y=A=>typeof g=="function"&&g?.(A)||A.hasAttribute?.("data-lenis-prevent")||f==="vertical"&&A.hasAttribute?.("data-lenis-prevent-vertical")||f==="horizontal"&&A.hasAttribute?.("data-lenis-prevent-horizontal")||o&&A.hasAttribute?.("data-lenis-prevent-touch")||a&&A.hasAttribute?.("data-lenis-prevent-wheel")||l&&A.hasAttribute?.("data-lenis-prevent-keyboard"),m=p.find(A=>A instanceof HTMLElement&&(y(A)||(this.options.allowNestedScroll||l)&&this.hasNestedScroll(A,{deltaX:n,deltaY:s})));if(m){u&&(a&&this.options.smoothWheel||o&&this.options.syncTouch)&&!p.slice(p.indexOf(m)).some(A=>A instanceof HTMLElement&&y(A))&&this.isNestedAdoptable(m)&&this.adoptNestedScroller(m,t);return}if(h)return;let d=this.options.syncTouch&&o||this.options.smoothWheel&&a||l,R=!d&&r.type==="touchmove"&&!r.cancelable;if(this.isStopped||this.isLocked&&!R){r.cancelable&&r.preventDefault();return}if(!d){this.isScrolling="native",this.isLocked=!1,this.animate.stop(),this.settleNativeScrollLater(),r.lenisStopPropagation=!0;return}let _=s;this.options.gestureOrientation==="both"?_=Math.abs(s)>Math.abs(n)?s:n:this.options.gestureOrientation==="horizontal"&&(_=n),(!this.options.overscroll||this.options.infinite||this.options.wrapper!==window&&this.limit>0&&(this.animatedScroll>0&&this.animatedScroll<this.limit||this.animatedScroll===0&&(this._adopter?_:s)>0||this.animatedScroll===this.limit&&(this._adopter?_:s)<0))&&(r.lenisStopPropagation=!0),r.cancelable&&r.preventDefault();let M=o&&this.options.syncTouch,C=o&&r.type==="touchend";C&&(_=Math.sign(_)*Math.abs(this.velocity)**this.options.touchInertiaExponent),this.scrollTo(this.targetScroll+_,{programmatic:!1,...M?{lerp:C?this.options.syncTouchLerp:1}:{lerp:this.options.lerp,duration:this.options.duration,easing:this.options.easing}})};resize(){this.sweepNestedInstances(),this.dimensions.resize(),this.animatedScroll=this.targetScroll=this.actualScroll,this.emit()}emit(){this.emitter.emit("scroll",this)}onNativeScroll=()=>{if(this._resetVelocityTimeout!==null&&(clearTimeout(this._resetVelocityTimeout),this._resetVelocityTimeout=null),this._preventNextNativeScrollEvent){this._preventNextNativeScrollEvent=!1;return}if(this.isScrolling===!1||this.isScrolling==="native"){let t=this.animatedScroll;this.animatedScroll=this.targetScroll=this.actualScroll,this.lastVelocity=this.velocity,this.velocity=this.animatedScroll-t,this.direction=Math.sign(this.animatedScroll-t),this.isStopped||(this.isScrolling="native"),this.emit(),this.settleNativeScrollLater()}};settleNativeScrollLater(){this._resetVelocityTimeout!==null&&clearTimeout(this._resetVelocityTimeout),this._resetVelocityTimeout=setTimeout(()=>{this._resetVelocityTimeout=null,this.isScrolling!=="smooth"&&(this.isScrolling===!1&&this.velocity===0||(this.lastVelocity=this.velocity,this.velocity=0,this.isScrolling=!1,this.emit()))},400)}internalReset(){this.isLocked=!1,this.isScrolling=!1,this.animatedScroll=this.targetScroll=this.actualScroll,this.lastVelocity=this.velocity=0,this.animate.stop()}reset(){this.internalReset(),this.emit()}start(){if(this.isStopped){if(this.options.autoToggle){this.rootElement.style.removeProperty("overflow");return}this.internalStart()}}internalStart(){this.isStopped&&(this.internalReset(),this.isStopped=!1,this.emit())}stop(){if(!this.isStopped){if(this.options.autoToggle){this.rootElement.style.setProperty("overflow","clip");return}this.internalStop()}}internalStop(){this.isStopped||(this.internalReset(),this.isStopped=!0,this.emit())}lock(){this._isManuallyLocked=!0,this.updateClassName()}unlock(){this._isManuallyLocked=!1,this._isLocked=!1,this.updateClassName()}raf=t=>{let e=this.time||t;if(this.time=t,this.animate.advance((t-e)*.001),this.nestedInstances.size>0){for(let n of this.nestedInstances)n.time=e,n.raf(t);++this._nestedSweepFrame>=60&&(this._nestedSweepFrame=0,this.sweepNestedInstances())}this.options.autoRaf&&(this._rafId=this.isAnimating?requestAnimationFrame(this.raf):null)};get isAnimating(){if(this.animate.isRunning)return!0;for(let t of this.nestedInstances)if(t.isAnimating)return!0;return!1}startRaf(){if(this._adopter)return this._adopter.startRaf();!this.options.autoRaf||this._rafId!==null||(this._rafId=requestAnimationFrame(t=>{this.time=t-1e3/60,this.raf(t)}))}scrollTo(t,{offset:e=0,immediate:n=!1,lock:s=!1,programmatic:r=!0,lerp:o=r?this.options.lerp:void 0,duration:a=r?this.options.duration:void 0,easing:l=r?this.options.easing:void 0,onStart:c,onComplete:h,force:u=!1,userData:f}={}){if(this.prefersReducedMotion&&(r?n=!0:(o=1,a=void 0,l=void 0)),(this.isStopped||this._isLocked)&&!u)return;let p=t,g=e;if(typeof p=="string"&&["top","left","start","#"].includes(p))p=0;else if(typeof p=="string"&&["bottom","right","end"].includes(p))p=this.limit;else{let y=null;if(typeof p=="string"?(y=p.startsWith("#")?document.getElementById(p.slice(1)):document.querySelector(p),y||(p==="#top"?p=0:console.warn("Lenis: Target not found",p))):p instanceof Element&&(y=p),y){if(this.options.wrapper!==window){let C=this.rootElement.getBoundingClientRect();g-=this.isHorizontal?C.left:C.top}let m=y.getBoundingClientRect(),d=getComputedStyle(y),R=this.isHorizontal?Number.parseFloat(d.scrollMarginLeft):Number.parseFloat(d.scrollMarginTop),_=getComputedStyle(this.rootElement),M=this.isHorizontal?Number.parseFloat(_.scrollPaddingLeft):Number.parseFloat(_.scrollPaddingTop);p=(this.isHorizontal?m.left:m.top)+this.animatedScroll-(Number.isNaN(R)?0:R)-(Number.isNaN(M)?0:M)}}if(typeof p=="number"){if(p+=g,this.options.infinite){if(r){this.targetScroll=this.animatedScroll=this.scroll;let y=p-this.animatedScroll;y>this.limit/2?p-=this.limit:y<-this.limit/2&&(p+=this.limit)}}else p=Hp(0,p,this.limit);if(p===this.targetScroll){c?.(this),h?.(this);return}if(this.userData=f??{},n){this.animatedScroll=this.targetScroll=p,this.setScroll(this.scroll),this.internalReset(),this.preventNextNativeScrollEvent(),this.emit(),h?.(this),this.userData={},requestAnimationFrame(()=>{this.dispatchScrollendEvent()});return}r||(this.targetScroll=p),typeof a=="number"&&typeof l!="function"?l=kp:typeof l=="function"&&typeof a!="number"&&(a=1),this.animate.fromTo(this.animatedScroll,p,{duration:a,easing:l,lerp:o,onStart:()=>{s&&(this.isLocked=!0),this.isScrolling="smooth",c?.(this)},onUpdate:(y,m)=>{this.isScrolling="smooth",this.lastVelocity=this.velocity,this.velocity=y-this.animatedScroll,this.direction=Math.sign(this.velocity),this.animatedScroll=y,this.setScroll(this.scroll),r&&(this.targetScroll=y),m||this.emit(),m&&(this.internalReset(),this.emit(),h?.(this),this.userData={},requestAnimationFrame(()=>{this.dispatchScrollendEvent()}),this.preventNextNativeScrollEvent())}}),this.startRaf()}}preventNextNativeScrollEvent(){this._preventNextNativeScrollEvent=!0,requestAnimationFrame(()=>{this._preventNextNativeScrollEvent=!1})}sweepNestedInstances(){for(let t of this.nestedInstances)t.rootElement.isConnected||(this.nestedInstances.delete(t),t.destroy())}isNestedAdoptable(t){return!(cl.has(t)||t instanceof HTMLInputElement||t instanceof HTMLTextAreaElement||t instanceof HTMLSelectElement||t.isContentEditable)}adoptNestedScroller(t,e){let n=getComputedStyle(t),s=["auto","overlay","scroll"].includes(n.overflowX)&&t.scrollWidth>t.clientWidth,r=["auto","overlay","scroll"].includes(n.overflowY)&&t.scrollHeight>t.clientHeight,o=s&&!r?"horizontal":"vertical",a=window.lenis?.horizontal,l=new Qp({wrapper:t,content:t.firstElementChild??t,eventsTarget:t,orientation:o,gestureOrientation:o,smoothWheel:this.options.smoothWheel,syncTouch:this.options.syncTouch,syncTouchLerp:this.options.syncTouchLerp,touchInertiaExponent:this.options.touchInertiaExponent,duration:this.options.duration,easing:this.options.easing,lerp:this.options.lerp,touchMultiplier:this.options.touchMultiplier,wheelMultiplier:this.options.wheelMultiplier,autoResize:this.options.autoResize,prevent:this.options.prevent,overscroll:this.options.overscroll,allowNestedScroll:this.options.allowNestedScroll,naiveDimensions:this.options.naiveDimensions,respectReducedMotion:this.options.respectReducedMotion,smoothKeyboard:this.options.smoothKeyboard,infinite:!1,anchors:!1,autoToggle:!1,stopInertiaOnNavigate:!1,autoRaf:!1});l._adopter=this,window.lenis&&(window.lenis.horizontal=a),this.nestedInstances.add(l),e.event.type.includes("touch")&&(l.virtualScroll.touchStart.x=this.virtualScroll.touchStart.x,l.virtualScroll.touchStart.y=this.virtualScroll.touchStart.y,l.virtualScroll.lastDelta.x=this.virtualScroll.lastDelta.x,l.virtualScroll.lastDelta.y=this.virtualScroll.lastDelta.y),l.onVirtualScroll(e)}hasNestedScroll(t,{deltaX:e,deltaY:n}){let s=Date.now();t._lenis||(t._lenis={});let r=t._lenis,o,a,l,c,h,u,f,p,g,y;if(s-(r.time??0)>2e3){r.time=Date.now();let w=window.getComputedStyle(t);if(r.computedStyle=w,o=["auto","overlay","scroll"].includes(w.overflowX),a=["auto","overlay","scroll"].includes(w.overflowY),h=["auto"].includes(w.overscrollBehaviorX),u=["auto"].includes(w.overscrollBehaviorY),r.hasOverflowX=o,r.hasOverflowY=a,!(o||a))return!1;f=t.scrollWidth,p=t.scrollHeight,g=t.clientWidth,y=t.clientHeight,l=f>g,c=p>y,r.isScrollableX=l,r.isScrollableY=c,r.scrollWidth=f,r.scrollHeight=p,r.clientWidth=g,r.clientHeight=y,r.hasOverscrollBehaviorX=h,r.hasOverscrollBehaviorY=u}else l=r.isScrollableX,c=r.isScrollableY,o=r.hasOverflowX,a=r.hasOverflowY,f=r.scrollWidth,p=r.scrollHeight,g=r.clientWidth,y=r.clientHeight,h=r.hasOverscrollBehaviorX,u=r.hasOverscrollBehaviorY;if(!(o&&l||a&&c))return!1;let m=Math.abs(e)>=Math.abs(n)?"horizontal":"vertical",d,R,_,M,C,A;if(m==="horizontal")d=Math.round(t.scrollLeft),R=f-g,_=e,M=o,C=l,A=h;else if(m==="vertical")d=Math.round(t.scrollTop),R=p-y,_=n,M=a,C=c,A=u;else return!1;return!A&&(d>=R||d<=0)?!0:(_>0?d<R:d>0)&&M&&C}get rootElement(){return this.options.wrapper===window?document.documentElement:this.options.wrapper}get limit(){return this.options.naiveDimensions?this.isHorizontal?this.rootElement.scrollWidth-this.rootElement.clientWidth:this.rootElement.scrollHeight-this.rootElement.clientHeight:this.dimensions.limit[this.isHorizontal?"x":"y"]}get isHorizontal(){return this.options.orientation==="horizontal"}get actualScroll(){let t=this.options.wrapper;return this.isHorizontal?t.scrollX??t.scrollLeft:t.scrollY??t.scrollTop}get scroll(){return this.options.infinite?Fp(this.animatedScroll,this.limit):this.animatedScroll}get progress(){return this.limit===0?1:this.scroll/this.limit}get isScrolling(){return this._isScrolling}set isScrolling(t){this._isScrolling!==t&&(this._isScrolling=t,this.updateClassName())}get isStopped(){return this._isStopped}set isStopped(t){this._isStopped!==t&&(this._isStopped=t,this.updateClassName())}get isLocked(){return this._isLocked||this._isManuallyLocked}set isLocked(t){this._isLocked!==t&&(this._isLocked=t,this.updateClassName())}get isSmooth(){return this.isScrolling==="smooth"}get prefersReducedMotion(){return this.options.respectReducedMotion&&this.reducedMotionMediaQuery.matches}get className(){let t="lenis";return this.options.autoToggle&&(t+=" lenis-autoToggle"),this.isStopped&&(t+=" lenis-stopped"),this.isLocked&&(t+=" lenis-locked"),this.isScrolling&&(t+=" lenis-scrolling"),this.isScrolling==="smooth"&&(t+=" lenis-smooth"),t}updateClassName(){this.cleanUpClassName(),this.className.split(" ").forEach(t=>{this.rootElement.classList.add(t)})}cleanUpClassName(){for(let t of Array.from(this.rootElement.classList))(t==="lenis"||t.startsWith("lenis-"))&&this.rootElement.classList.remove(t)}};var hl=new Q;function Ri(i,t,e,n,s,r){let o=2*Math.PI*s/4,a=Math.max(r-2*s,0),l=Math.PI/4;hl.copy(t),hl[n]=0,hl.normalize();let c=.5*o/(o+a),h=1-hl.angleTo(i)/l;return Math.sign(hl[e])===1?h*c:a/(o+a)+c+c*(1-h)}var Ds=class extends ss{constructor(t=1,e=1,n=1,s=2,r=.1){if(s=s*2+1,r=Math.min(t/2,e/2,n/2,r),super(1,1,1,s,s,s),s===1)return;let o=this.toNonIndexed();this.index=null,this.attributes.position=o.attributes.position,this.attributes.normal=o.attributes.normal,this.attributes.uv=o.attributes.uv;let a=new Q,l=new Q,c=new Q(t,e,n).divideScalar(2).subScalar(r),h=this.attributes.position.array,u=this.attributes.normal.array,f=this.attributes.uv.array,p=h.length/6,g=new Q,y=.5/s;for(let m=0,d=0;m<h.length;m+=3,d+=2)switch(a.fromArray(h,m),l.copy(a),l.x-=Math.sign(l.x)*y,l.y-=Math.sign(l.y)*y,l.z-=Math.sign(l.z)*y,l.normalize(),h[m+0]=c.x*Math.sign(a.x)+l.x*r,h[m+1]=c.y*Math.sign(a.y)+l.y*r,h[m+2]=c.z*Math.sign(a.z)+l.z*r,u[m+0]=l.x,u[m+1]=l.y,u[m+2]=l.z,Math.floor(m/p)){case 0:g.set(1,0,0),f[d+0]=Ri(g,l,"z","y",r,n),f[d+1]=1-Ri(g,l,"y","z",r,e);break;case 1:g.set(-1,0,0),f[d+0]=1-Ri(g,l,"z","y",r,n),f[d+1]=1-Ri(g,l,"y","z",r,e);break;case 2:g.set(0,1,0),f[d+0]=1-Ri(g,l,"x","z",r,t),f[d+1]=Ri(g,l,"z","x",r,n);break;case 3:g.set(0,-1,0),f[d+0]=1-Ri(g,l,"x","z",r,t),f[d+1]=1-Ri(g,l,"z","x",r,n);break;case 4:g.set(0,0,1),f[d+0]=1-Ri(g,l,"x","y",r,t),f[d+1]=1-Ri(g,l,"y","x",r,e);break;case 5:g.set(0,0,-1),f[d+0]=Ri(g,l,"x","y",r,t),f[d+1]=1-Ri(g,l,"y","x",r,e);break}}};var $3=rn,ul=class i extends zr{constructor(t){super(t),this.defaultDPI=90,this.defaultUnit="px"}load(t,e,n,s){let r=this,o=new $a(r.manager);o.setPath(r.path),o.setRequestHeader(r.requestHeader),o.setWithCredentials(r.withCredentials),o.load(t,function(a){try{e(r.parse(a))}catch(l){s?s(l):console.error(l),r.manager.itemError(t)}},n,s)}parse(t){let e=this;function n(k,B){if(k.nodeType!==1)return;let N=M(k),T=!1,lt=null;switch(k.nodeName){case"svg":B=g(k,B);break;case"style":r(k);break;case"g":B=g(k,B);break;case"path":B=g(k,B),k.hasAttribute("d")&&(lt=s(k));break;case"rect":B=g(k,B),lt=l(k);break;case"polygon":B=g(k,B),lt=c(k);break;case"polyline":B=g(k,B),lt=h(k);break;case"circle":B=g(k,B),lt=u(k);break;case"ellipse":B=g(k,B),lt=f(k);break;case"line":B=g(k,B),lt=p(k);break;case"defs":T=!0;break;case"use":B=g(k,B);let st=(k.getAttributeNS("http://www.w3.org/1999/xlink","href")||"").substring(1),W=k.viewportElement.getElementById(st);W?n(W,B):console.warn("SVGLoader: 'use node' references non-existent node id: "+st);break;default:}lt&&(B.fill!==void 0&&B.fill!=="none"&&lt.color.setStyle(B.fill,$3),A(lt,Rt),z.push(lt),lt.userData={node:k,style:B});let tt=k.childNodes;for(let H=0;H<tt.length;H++){let st=tt[H];T&&st.nodeName!=="style"&&st.nodeName!=="defs"||n(st,B)}N&&($.pop(),$.length>0?Rt.copy($[$.length-1]):Rt.identity())}function s(k){let B=new Vi,N=new gt,T=new gt,lt=new gt,tt=!0,H=!1,st=k.getAttribute("d");if(st===""||st==="none")return null;let W=st.match(/[a-df-z][^a-df-z]*/ig);for(let V=0,b=W.length;V<b;V++){let et=W[V],q=et.charAt(0),nt=et.slice(1).trim();tt===!0&&(H=!0,tt=!1);let F;switch(q){case"M":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=2)N.x=F[O+0],N.y=F[O+1],T.x=N.x,T.y=N.y,O===0?B.moveTo(N.x,N.y):B.lineTo(N.x,N.y),O===0&&lt.copy(N);break;case"H":F=m(nt);for(let O=0,ht=F.length;O<ht;O++)N.x=F[O],T.x=N.x,T.y=N.y,B.lineTo(N.x,N.y),O===0&&H===!0&&lt.copy(N);break;case"V":F=m(nt);for(let O=0,ht=F.length;O<ht;O++)N.y=F[O],T.x=N.x,T.y=N.y,B.lineTo(N.x,N.y),O===0&&H===!0&&lt.copy(N);break;case"L":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=2)N.x=F[O+0],N.y=F[O+1],T.x=N.x,T.y=N.y,B.lineTo(N.x,N.y),O===0&&H===!0&&lt.copy(N);break;case"C":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=6)B.bezierCurveTo(F[O+0],F[O+1],F[O+2],F[O+3],F[O+4],F[O+5]),T.x=F[O+2],T.y=F[O+3],N.x=F[O+4],N.y=F[O+5],O===0&&H===!0&&lt.copy(N);break;case"S":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=4)B.bezierCurveTo(y(N.x,T.x),y(N.y,T.y),F[O+0],F[O+1],F[O+2],F[O+3]),T.x=F[O+0],T.y=F[O+1],N.x=F[O+2],N.y=F[O+3],O===0&&H===!0&&lt.copy(N);break;case"Q":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=4)B.quadraticCurveTo(F[O+0],F[O+1],F[O+2],F[O+3]),T.x=F[O+0],T.y=F[O+1],N.x=F[O+2],N.y=F[O+3],O===0&&H===!0&&lt.copy(N);break;case"T":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=2){let P=y(N.x,T.x),E=y(N.y,T.y);B.quadraticCurveTo(P,E,F[O+0],F[O+1]),T.x=P,T.y=E,N.x=F[O+0],N.y=F[O+1],O===0&&H===!0&&lt.copy(N)}break;case"A":F=m(nt,[3,4],7);for(let O=0,ht=F.length;O<ht;O+=7){if(F[O+5]==N.x&&F[O+6]==N.y)continue;let P=N.clone();N.x=F[O+5],N.y=F[O+6],T.x=N.x,T.y=N.y,o(B,F[O],F[O+1],F[O+2],F[O+3],F[O+4],P,N),O===0&&H===!0&&lt.copy(N)}break;case"m":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=2)N.x+=F[O+0],N.y+=F[O+1],T.x=N.x,T.y=N.y,O===0?B.moveTo(N.x,N.y):B.lineTo(N.x,N.y),O===0&&lt.copy(N);break;case"h":F=m(nt);for(let O=0,ht=F.length;O<ht;O++)N.x+=F[O],T.x=N.x,T.y=N.y,B.lineTo(N.x,N.y),O===0&&H===!0&&lt.copy(N);break;case"v":F=m(nt);for(let O=0,ht=F.length;O<ht;O++)N.y+=F[O],T.x=N.x,T.y=N.y,B.lineTo(N.x,N.y),O===0&&H===!0&&lt.copy(N);break;case"l":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=2)N.x+=F[O+0],N.y+=F[O+1],T.x=N.x,T.y=N.y,B.lineTo(N.x,N.y),O===0&&H===!0&&lt.copy(N);break;case"c":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=6)B.bezierCurveTo(N.x+F[O+0],N.y+F[O+1],N.x+F[O+2],N.y+F[O+3],N.x+F[O+4],N.y+F[O+5]),T.x=N.x+F[O+2],T.y=N.y+F[O+3],N.x+=F[O+4],N.y+=F[O+5],O===0&&H===!0&&lt.copy(N);break;case"s":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=4)B.bezierCurveTo(y(N.x,T.x),y(N.y,T.y),N.x+F[O+0],N.y+F[O+1],N.x+F[O+2],N.y+F[O+3]),T.x=N.x+F[O+0],T.y=N.y+F[O+1],N.x+=F[O+2],N.y+=F[O+3],O===0&&H===!0&&lt.copy(N);break;case"q":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=4)B.quadraticCurveTo(N.x+F[O+0],N.y+F[O+1],N.x+F[O+2],N.y+F[O+3]),T.x=N.x+F[O+0],T.y=N.y+F[O+1],N.x+=F[O+2],N.y+=F[O+3],O===0&&H===!0&&lt.copy(N);break;case"t":F=m(nt);for(let O=0,ht=F.length;O<ht;O+=2){let P=y(N.x,T.x),E=y(N.y,T.y);B.quadraticCurveTo(P,E,N.x+F[O+0],N.y+F[O+1]),T.x=P,T.y=E,N.x=N.x+F[O+0],N.y=N.y+F[O+1],O===0&&H===!0&&lt.copy(N)}break;case"a":F=m(nt,[3,4],7);for(let O=0,ht=F.length;O<ht;O+=7){if(F[O+5]==0&&F[O+6]==0)continue;let P=N.clone();N.x+=F[O+5],N.y+=F[O+6],T.x=N.x,T.y=N.y,o(B,F[O],F[O+1],F[O+2],F[O+3],F[O+4],P,N),O===0&&H===!0&&lt.copy(N)}break;case"Z":case"z":B.currentPath.autoClose=!0,B.currentPath.curves.length>0&&(N.copy(lt),B.currentPath.currentPoint.copy(N),tt=!0);break;default:console.warn(et)}H=!1}return B}function r(k){if(!(!k.sheet||!k.sheet.cssRules||!k.sheet.cssRules.length))for(let B=0;B<k.sheet.cssRules.length;B++){let N=k.sheet.cssRules[B];if(N.type!==1)continue;let T=N.selectorText.split(/,/gm).filter(Boolean).map(lt=>lt.trim());for(let lt=0;lt<T.length;lt++){let tt=Object.fromEntries(Object.entries(N.style).filter(([,H])=>H!==""));Z[T[lt]]=Object.assign(Z[T[lt]]||{},tt)}}}function o(k,B,N,T,lt,tt,H,st){if(B==0||N==0){k.lineTo(st.x,st.y);return}T=T*Math.PI/180,B=Math.abs(B),N=Math.abs(N);let W=(H.x-st.x)/2,V=(H.y-st.y)/2,b=Math.cos(T)*W+Math.sin(T)*V,et=-Math.sin(T)*W+Math.cos(T)*V,q=B*B,nt=N*N,F=b*b,O=et*et,ht=F/q+O/nt;if(ht>1){let le=Math.sqrt(ht);B=le*B,N=le*N,q=B*B,nt=N*N}let P=q*O+nt*F,E=(q*nt-P)/P,ot=Math.sqrt(Math.max(0,E));lt===tt&&(ot=-ot);let pt=ot*B*et/N,vt=-ot*N*b/B,mt=Math.cos(T)*pt-Math.sin(T)*vt+(H.x+st.x)/2,Bt=Math.sin(T)*pt+Math.cos(T)*vt+(H.y+st.y)/2,Pt=a(1,0,(b-pt)/B,(et-vt)/N),Xt=a((b-pt)/B,(et-vt)/N,(-b-pt)/B,(-et-vt)/N)%(Math.PI*2);k.currentPath.absellipse(mt,Bt,B,N,Pt,Pt+Xt,tt===0,T)}function a(k,B,N,T){let lt=k*N+B*T,tt=Math.sqrt(k*k+B*B)*Math.sqrt(N*N+T*T),H=Math.acos(Math.max(-1,Math.min(1,lt/tt)));return k*T-B*N<0&&(H=-H),H}function l(k){let B=_(k.getAttribute("x")||0),N=_(k.getAttribute("y")||0),T=_(k.getAttribute("rx")||k.getAttribute("ry")||0),lt=_(k.getAttribute("ry")||k.getAttribute("rx")||0),tt=_(k.getAttribute("width")),H=_(k.getAttribute("height")),st=1-.551915024494,W=new Vi;return W.moveTo(B+T,N),W.lineTo(B+tt-T,N),(T!==0||lt!==0)&&W.bezierCurveTo(B+tt-T*st,N,B+tt,N+lt*st,B+tt,N+lt),W.lineTo(B+tt,N+H-lt),(T!==0||lt!==0)&&W.bezierCurveTo(B+tt,N+H-lt*st,B+tt-T*st,N+H,B+tt-T,N+H),W.lineTo(B+T,N+H),(T!==0||lt!==0)&&W.bezierCurveTo(B+T*st,N+H,B,N+H-lt*st,B,N+H-lt),W.lineTo(B,N+lt),(T!==0||lt!==0)&&W.bezierCurveTo(B,N+lt*st,B+T*st,N,B+T,N),W}function c(k){function B(tt,H,st){let W=_(H),V=_(st);lt===0?T.moveTo(W,V):T.lineTo(W,V),lt++}let N=/([+-]?\d*\.?\d+(?:e[+-]?\d+)?)(?:,|\s)([+-]?\d*\.?\d+(?:e[+-]?\d+)?)/g,T=new Vi,lt=0;return k.getAttribute("points").replace(N,B),T.currentPath.autoClose=!0,T}function h(k){function B(tt,H,st){let W=_(H),V=_(st);lt===0?T.moveTo(W,V):T.lineTo(W,V),lt++}let N=/([+-]?\d*\.?\d+(?:e[+-]?\d+)?)(?:,|\s)([+-]?\d*\.?\d+(?:e[+-]?\d+)?)/g,T=new Vi,lt=0;return k.getAttribute("points").replace(N,B),T.currentPath.autoClose=!1,T}function u(k){let B=_(k.getAttribute("cx")||0),N=_(k.getAttribute("cy")||0),T=_(k.getAttribute("r")||0),lt=new vi;lt.absarc(B,N,T,0,Math.PI*2);let tt=new Vi;return tt.subPaths.push(lt),tt}function f(k){let B=_(k.getAttribute("cx")||0),N=_(k.getAttribute("cy")||0),T=_(k.getAttribute("rx")||0),lt=_(k.getAttribute("ry")||0),tt=new vi;tt.absellipse(B,N,T,lt,0,Math.PI*2);let H=new Vi;return H.subPaths.push(tt),H}function p(k){let B=_(k.getAttribute("x1")||0),N=_(k.getAttribute("y1")||0),T=_(k.getAttribute("x2")||0),lt=_(k.getAttribute("y2")||0),tt=new Vi;return tt.moveTo(B,N),tt.lineTo(T,lt),tt.currentPath.autoClose=!1,tt}function g(k,B){B=Object.assign({},B);let N={};if(k.hasAttribute("class")){let H=k.getAttribute("class").split(/\s/).filter(Boolean).map(st=>st.trim());for(let st=0;st<H.length;st++)N=Object.assign(N,Z["."+H[st]])}k.hasAttribute("id")&&(N=Object.assign(N,Z["#"+k.getAttribute("id")]));function T(H,st,W){W===void 0&&(W=function(b){return b.startsWith("url")&&console.warn("SVGLoader: url access in attributes is not implemented."),b}),k.hasAttribute(H)&&(B[st]=W(k.getAttribute(H))),N[H]&&(B[st]=W(N[H])),k.style&&k.style[H]!==""&&(B[st]=W(k.style[H]))}function lt(H){return Math.max(0,Math.min(1,_(H)))}function tt(H){return Math.max(0,_(H))}return T("fill","fill"),T("fill-opacity","fillOpacity",lt),T("fill-rule","fillRule"),T("opacity","opacity",lt),T("stroke","stroke"),T("stroke-opacity","strokeOpacity",lt),T("stroke-width","strokeWidth",tt),T("stroke-linejoin","strokeLineJoin"),T("stroke-linecap","strokeLineCap"),T("stroke-miterlimit","strokeMiterLimit",tt),T("visibility","visibility"),B}function y(k,B){return k-(B-k)}function m(k,B,N){if(typeof k!="string")throw new TypeError("Invalid input: "+typeof k);let T={SEPARATOR:/[ \t\r\n\,.\-+]/,WHITESPACE:/[ \t\r\n]/,DIGIT:/[\d]/,SIGN:/[-+]/,POINT:/\./,COMMA:/,/,EXP:/e/i,FLAGS:/[01]/},lt=0,tt=1,H=2,st=3,W=lt,V=!0,b="",et="",q=[];function nt(P,E,ot){let pt=new SyntaxError('Unexpected character "'+P+'" at index '+E+".");throw pt.partial=ot,pt}function F(){b!==""&&(et===""?q.push(Number(b)):q.push(Number(b)*Math.pow(10,Number(et)))),b="",et=""}let O,ht=k.length;for(let P=0;P<ht;P++){if(O=k[P],Array.isArray(B)&&B.includes(q.length%N)&&T.FLAGS.test(O)){W=tt,b=O,F();continue}if(W===lt){if(T.WHITESPACE.test(O))continue;if(T.DIGIT.test(O)||T.SIGN.test(O)){W=tt,b=O;continue}if(T.POINT.test(O)){W=H,b=O;continue}T.COMMA.test(O)&&(V&&nt(O,P,q),V=!0)}if(W===tt){if(T.DIGIT.test(O)){b+=O;continue}if(T.POINT.test(O)){b+=O,W=H;continue}if(T.EXP.test(O)){W=st;continue}T.SIGN.test(O)&&b.length===1&&T.SIGN.test(b[0])&&nt(O,P,q)}if(W===H){if(T.DIGIT.test(O)){b+=O;continue}if(T.EXP.test(O)){W=st;continue}T.POINT.test(O)&&b[b.length-1]==="."&&nt(O,P,q)}if(W===st){if(T.DIGIT.test(O)){et+=O;continue}if(T.SIGN.test(O)){if(et===""){et+=O;continue}et.length===1&&T.SIGN.test(et)&&nt(O,P,q)}}T.WHITESPACE.test(O)?(F(),W=lt,V=!1):T.COMMA.test(O)?(F(),W=lt,V=!0):T.SIGN.test(O)?(F(),W=tt,b=O):T.POINT.test(O)?(F(),W=H,b=O):nt(O,P,q)}return F(),q}let d=["mm","cm","in","pt","pc","px"],R={mm:{mm:1,cm:.1,in:1/25.4,pt:72/25.4,pc:6/25.4,px:-1},cm:{mm:10,cm:1,in:1/2.54,pt:72/2.54,pc:6/2.54,px:-1},in:{mm:25.4,cm:2.54,in:1,pt:72,pc:6,px:-1},pt:{mm:25.4/72,cm:2.54/72,in:1/72,pt:1,pc:6/72,px:-1},pc:{mm:25.4/6,cm:2.54/6,in:1/6,pt:72/6,pc:1,px:-1},px:{px:1}};function _(k){let B="px";if(typeof k=="string"||k instanceof String)for(let T=0,lt=d.length;T<lt;T++){let tt=d[T];if(k.endsWith(tt)){B=tt,k=k.substring(0,k.length-tt.length);break}}let N;return B==="px"&&e.defaultUnit!=="px"?N=R.in[e.defaultUnit]/e.defaultDPI:(N=R[B][e.defaultUnit],N<0&&(N=R[B].in*e.defaultDPI)),N*parseFloat(k)}function M(k){if(!(k.hasAttribute("transform")||k.nodeName==="use"&&(k.hasAttribute("x")||k.hasAttribute("y"))))return null;let B=C(k);return $.length>0&&B.premultiply($[$.length-1]),Rt.copy(B),$.push(B),B}function C(k){let B=new ae,N=at;if(k.nodeName==="use"&&(k.hasAttribute("x")||k.hasAttribute("y"))){let T=_(k.getAttribute("x")),lt=_(k.getAttribute("y"));B.translate(T,lt)}if(k.hasAttribute("transform")){let T=k.getAttribute("transform").split(")");for(let lt=T.length-1;lt>=0;lt--){let tt=T[lt].trim();if(tt==="")continue;let H=tt.indexOf("("),st=tt.length;if(H>0&&H<st){let W=tt.slice(0,H),V=m(tt.slice(H+1));switch(N.identity(),W){case"translate":if(V.length>=1){let b=V[0],et=0;V.length>=2&&(et=V[1]),N.translate(b,et)}break;case"rotate":if(V.length>=1){let b=0,et=0,q=0;b=V[0]*Math.PI/180,V.length>=3&&(et=V[1],q=V[2]),J.makeTranslation(-et,-q),dt.makeRotation(b),G.multiplyMatrices(dt,J),J.makeTranslation(et,q),N.multiplyMatrices(J,G)}break;case"scale":if(V.length>=1){let b=V[0],et=b;V.length>=2&&(et=V[1]),N.scale(b,et)}break;case"skewX":V.length===1&&N.set(1,Math.tan(V[0]*Math.PI/180),0,0,1,0,0,0,1);break;case"skewY":V.length===1&&N.set(1,0,0,Math.tan(V[0]*Math.PI/180),1,0,0,0,1);break;case"matrix":V.length===6&&N.set(V[0],V[2],V[4],V[1],V[3],V[5],0,0,1);break}}B.premultiply(N)}}return B}function A(k,B){function N(H){Tt.set(H.x,H.y,1).applyMatrix3(B),H.set(Tt.x,Tt.y)}function T(H){let st=H.xRadius,W=H.yRadius,V=Math.cos(H.aRotation),b=Math.sin(H.aRotation),et=new Q(st*V,st*b,0),q=new Q(-W*b,W*V,0),nt=et.applyMatrix3(B),F=q.applyMatrix3(B),O=at.set(nt.x,F.x,0,nt.y,F.y,0,0,0,1),ht=J.copy(O).invert(),ot=dt.copy(ht).transpose().multiply(ht).elements,pt=U(ot[0],ot[1],ot[4]),vt=Math.sqrt(pt.rt1),mt=Math.sqrt(pt.rt2);if(H.xRadius=1/vt,H.yRadius=1/mt,H.aRotation=Math.atan2(pt.sn,pt.cs),!((H.aEndAngle-H.aStartAngle)%(2*Math.PI)<Number.EPSILON)){let Pt=J.set(vt,0,0,0,mt,0,0,0,1),Xt=dt.set(pt.cs,pt.sn,0,-pt.sn,pt.cs,0,0,0,1),le=Pt.multiply(Xt).multiply(O),Ct=Vt=>{let{x:ee,y:kt}=new Q(Math.cos(Vt),Math.sin(Vt),0).applyMatrix3(le);return Math.atan2(kt,ee)};H.aStartAngle=Ct(H.aStartAngle),H.aEndAngle=Ct(H.aEndAngle),w(B)&&(H.aClockwise=!H.aClockwise)}}function lt(H){let st=v(B),W=x(B);H.xRadius*=st,H.yRadius*=W;let V=st>Number.EPSILON?Math.atan2(B.elements[1],B.elements[0]):Math.atan2(-B.elements[3],B.elements[4]);H.aRotation+=V,w(B)&&(H.aStartAngle*=-1,H.aEndAngle*=-1,H.aClockwise=!H.aClockwise)}let tt=k.subPaths;for(let H=0,st=tt.length;H<st;H++){let V=tt[H].curves;for(let b=0;b<V.length;b++){let et=V[b];et.isLineCurve?(N(et.v1),N(et.v2)):et.isCubicBezierCurve?(N(et.v0),N(et.v1),N(et.v2),N(et.v3)):et.isQuadraticBezierCurve?(N(et.v0),N(et.v1),N(et.v2)):et.isEllipseCurve&&(_t.set(et.aX,et.aY),N(_t),et.aX=_t.x,et.aY=_t.y,L(B)?T(et):lt(et))}}}function w(k){let B=k.elements;return B[0]*B[4]-B[1]*B[3]<0}function L(k){let B=k.elements,N=B[0]*B[3]+B[1]*B[4];if(N===0)return!1;let T=v(k),lt=x(k);return Math.abs(N/(T*lt))>Number.EPSILON}function v(k){let B=k.elements;return Math.sqrt(B[0]*B[0]+B[1]*B[1])}function x(k){let B=k.elements;return Math.sqrt(B[3]*B[3]+B[4]*B[4])}function U(k,B,N){let T,lt,tt,H,st,W=k+N,V=k-N,b=Math.sqrt(V*V+4*B*B);return W>0?(T=.5*(W+b),st=1/T,lt=k*st*N-B*st*B):W<0?lt=.5*(W-b):(T=.5*b,lt=-.5*b),V>0?tt=V+b:tt=V-b,Math.abs(tt)>2*Math.abs(B)?(st=-2*B/tt,H=1/Math.sqrt(1+st*st),tt=st*H):Math.abs(B)===0?(tt=1,H=0):(st=-.5*tt/B,tt=1/Math.sqrt(1+st*st),H=st*tt),V>0&&(st=tt,tt=-H,H=st),{rt1:T,rt2:lt,cs:tt,sn:H}}let z=[],Z={},$=[],at=new ae,J=new ae,dt=new ae,G=new ae,_t=new gt,Tt=new Q,Rt=new ae,Zt=new DOMParser().parseFromString(t,"image/svg+xml");return n(Zt.documentElement,{fill:"#000",fillOpacity:1,strokeOpacity:1,strokeWidth:1,strokeLineJoin:"miter",strokeLineCap:"butt",strokeMiterLimit:4}),{paths:z,xml:Zt.documentElement}}static createShapes(t){let n={ORIGIN:0,DESTINATION:1,BETWEEN:2,LEFT:3,RIGHT:4,BEHIND:5,BEYOND:6},s={loc:n.ORIGIN,t:0};function r(y,m,d,R){let _=y.x,M=m.x,C=d.x,A=R.x,w=y.y,L=m.y,v=d.y,x=R.y,U=(A-C)*(w-v)-(x-v)*(_-C),z=(M-_)*(w-v)-(L-w)*(_-C),Z=(x-v)*(M-_)-(A-C)*(L-w),$=U/Z,at=z/Z;if(Z===0&&U!==0||$<=0||$>=1||at<0||at>1)return null;if(U===0&&Z===0){for(let J=0;J<2;J++)if(o(J===0?d:R,y,m),s.loc==n.ORIGIN){let dt=J===0?d:R;return{x:dt.x,y:dt.y,t:s.t}}else if(s.loc==n.BETWEEN){let dt=+(_+s.t*(M-_)).toPrecision(10),G=+(w+s.t*(L-w)).toPrecision(10);return{x:dt,y:G,t:s.t}}return null}else{for(let G=0;G<2;G++)if(o(G===0?d:R,y,m),s.loc==n.ORIGIN){let _t=G===0?d:R;return{x:_t.x,y:_t.y,t:s.t}}let J=+(_+$*(M-_)).toPrecision(10),dt=+(w+$*(L-w)).toPrecision(10);return{x:J,y:dt,t:$}}}function o(y,m,d){let R=d.x-m.x,_=d.y-m.y,M=y.x-m.x,C=y.y-m.y,A=R*C-M*_;if(y.x===m.x&&y.y===m.y){s.loc=n.ORIGIN,s.t=0;return}if(y.x===d.x&&y.y===d.y){s.loc=n.DESTINATION,s.t=1;return}if(A<-Number.EPSILON){s.loc=n.LEFT;return}if(A>Number.EPSILON){s.loc=n.RIGHT;return}if(R*M<0||_*C<0){s.loc=n.BEHIND;return}if(Math.sqrt(R*R+_*_)<Math.sqrt(M*M+C*C)){s.loc=n.BEYOND;return}let w;R!==0?w=M/R:w=C/_,s.loc=n.BETWEEN,s.t=w}function a(y,m){let d=[],R=[];for(let _=1;_<y.length;_++){let M=y[_-1],C=y[_];for(let A=1;A<m.length;A++){let w=m[A-1],L=m[A],v=r(M,C,w,L);v!==null&&d.find(x=>x.t<=v.t+Number.EPSILON&&x.t>=v.t-Number.EPSILON)===void 0&&(d.push(v),R.push(new gt(v.x,v.y)))}}return R}function l(y,m,d){let R=new gt;m.getCenter(R);let _=[];return d.forEach(M=>{M.boundingBox.containsPoint(R)&&a(y,M.points).forEach(A=>{_.push({identifier:M.identifier,isCW:M.isCW,point:A})})}),_.sort((M,C)=>M.point.x-C.point.x),_}function c(y,m,d,R,_){(_==null||_==="")&&(_="nonzero");let M=new gt;y.boundingBox.getCenter(M);let C=[new gt(d,M.y),new gt(R,M.y)],A=l(C,y.boundingBox,m);A.sort((z,Z)=>z.point.x-Z.point.x);let w=[],L=[];A.forEach(z=>{z.identifier===y.identifier?w.push(z):L.push(z)});let v=w[0].point.x,x=[],U=0;for(;U<L.length&&L[U].point.x<v;)x.length>0&&x[x.length-1]===L[U].identifier?x.pop():x.push(L[U].identifier),U++;if(x.push(y.identifier),_==="evenodd"){let z=x.length%2===0,Z=x[x.length-2];return{identifier:y.identifier,isHole:z,for:Z}}else if(_==="nonzero"){let z=!0,Z=null,$=null;for(let at=0;at<x.length;at++){let J=x[at];z?($=m[J].isCW,z=!1,Z=J):$!==m[J].isCW&&($=m[J].isCW,z=!0)}return{identifier:y.identifier,isHole:z,for:Z}}else console.warn('fill-rule: "'+_+'" is currently not implemented.')}let h=999999999,u=-999999999,f=t.subPaths.map(y=>{let m=y.getPoints(),d=-999999999,R=999999999,_=-999999999,M=999999999;for(let C=0;C<m.length;C++){let A=m[C];A.y>d&&(d=A.y),A.y<R&&(R=A.y),A.x>_&&(_=A.x),A.x<M&&(M=A.x)}return u<=_&&(u=_+1),h>=M&&(h=M-1),{curves:y.curves,points:m,isCW:Ei.isClockWise(m),identifier:-1,boundingBox:new tl(new gt(M,R),new gt(_,d))}});f=f.filter(y=>y.points.length>1);for(let y=0;y<f.length;y++)f[y].identifier=y;let p=f.map(y=>c(y,f,h,u,t.userData?t.userData.style.fillRule:void 0)),g=[];return f.forEach(y=>{if(!p[y.identifier].isHole){let d=new Zn;d.curves=y.curves,p.filter(_=>_.isHole&&_.for===y.identifier).forEach(_=>{let M=f[_.identifier],C=new vi;C.curves=M.curves,d.holes.push(C)}),g.push(d)}}),g}static getStrokeStyle(t,e,n,s,r){return t=t!==void 0?t:1,e=e!==void 0?e:"#000",n=n!==void 0?n:"miter",s=s!==void 0?s:"butt",r=r!==void 0?r:4,{strokeColor:e,strokeWidth:t,strokeLineJoin:n,strokeLineCap:s,strokeMiterLimit:r}}static pointsToStroke(t,e,n,s){let r=[],o=[],a=[];if(i.pointsToStrokeWithBuffers(t,e,n,s,r,o,a)===0)return null;let l=new nn;return l.setAttribute("position",new Qe(r,3)),l.setAttribute("normal",new Qe(o,3)),l.setAttribute("uv",new Qe(a,2)),l}static pointsToStrokeWithBuffers(t,e,n,s,r,o,a,l){let c=new gt,h=new gt,u=new gt,f=new gt,p=new gt,g=new gt,y=new gt,m=new gt,d=new gt,R=new gt,_=new gt,M=new gt,C=new gt,A=new gt,w=new gt,L=new gt,v=new gt;n=n!==void 0?n:12,s=s!==void 0?s:.001,l=l!==void 0?l:0,t=V(t);let x=t.length;if(x<2)return 0;let U=t[0].equals(t[x-1]),z,Z=t[0],$,at=e.strokeWidth/2,J=1/(x-1),dt=0,G,_t,Tt,Rt,Zt=!1,se=0,k=l*3,B=l*2;N(t[0],t[1],c).multiplyScalar(at),m.copy(t[0]).sub(c),d.copy(t[0]).add(c),R.copy(m),_.copy(d);for(let b=1;b<x;b++){z=t[b],b===x-1?U?$=t[1]:$=void 0:$=t[b+1];let et=c;if(N(Z,z,et),u.copy(et).multiplyScalar(at),M.copy(z).sub(u),C.copy(z).add(u),G=dt+J,_t=!1,$!==void 0){N(z,$,h),u.copy(h).multiplyScalar(at),A.copy(z).sub(u),w.copy(z).add(u),Tt=!0,u.subVectors($,Z),et.dot(u)<0&&(Tt=!1),b===1&&(Zt=Tt),u.subVectors($,z),u.normalize();let q=Math.abs(et.dot(u));if(q>Number.EPSILON){let nt=at/q;u.multiplyScalar(-nt),f.subVectors(z,Z),p.copy(f).setLength(nt).add(u),L.copy(p).negate();let F=p.length(),O=f.length();f.divideScalar(O),g.subVectors($,z);let ht=g.length();switch(g.divideScalar(ht),f.dot(L)<O&&g.dot(L)<ht&&(_t=!0),v.copy(p).add(z),L.add(z),Rt=!1,_t?Tt?(w.copy(L),C.copy(L)):(A.copy(L),M.copy(L)):tt(),e.strokeLineJoin){case"bevel":H(Tt,_t,G);break;case"round":st(Tt,_t),Tt?lt(z,M,A,G,0):lt(z,w,C,G,1);break;default:let P=at*e.strokeMiterLimit/F;if(P<1)if(e.strokeLineJoin!=="miter-clip"){H(Tt,_t,G);break}else st(Tt,_t),Tt?(g.subVectors(v,M).multiplyScalar(P).add(M),y.subVectors(v,A).multiplyScalar(P).add(A),T(M,G,0),T(g,G,0),T(z,G,.5),T(z,G,.5),T(g,G,0),T(y,G,0),T(z,G,.5),T(y,G,0),T(A,G,0)):(g.subVectors(v,C).multiplyScalar(P).add(C),y.subVectors(v,w).multiplyScalar(P).add(w),T(C,G,1),T(g,G,1),T(z,G,.5),T(z,G,.5),T(g,G,1),T(y,G,1),T(z,G,.5),T(y,G,1),T(w,G,1));else _t?(Tt?(T(d,dt,1),T(m,dt,0),T(v,G,0),T(d,dt,1),T(v,G,0),T(L,G,1)):(T(d,dt,1),T(m,dt,0),T(v,G,1),T(m,dt,0),T(L,G,0),T(v,G,1)),Tt?A.copy(v):w.copy(v)):Tt?(T(M,G,0),T(v,G,0),T(z,G,.5),T(z,G,.5),T(v,G,0),T(A,G,0)):(T(C,G,1),T(v,G,1),T(z,G,.5),T(z,G,.5),T(v,G,1),T(w,G,1)),Rt=!0;break}}else tt()}else tt();!U&&b===x-1&&W(t[0],R,_,Tt,!0,dt),dt=G,Z=z,m.copy(A),d.copy(w)}if(!U)W(z,M,C,Tt,!1,G);else if(_t&&r){let b=v,et=L;Zt!==Tt&&(b=L,et=v),Tt?(Rt||Zt)&&(et.toArray(r,0),et.toArray(r,9),Rt&&b.toArray(r,3)):(Rt||!Zt)&&(et.toArray(r,3),et.toArray(r,9),Rt&&b.toArray(r,0))}return se;function N(b,et,q){return q.subVectors(et,b),q.set(-q.y,q.x).normalize()}function T(b,et,q){r&&(r[k]=b.x,r[k+1]=b.y,r[k+2]=0,o&&(o[k]=0,o[k+1]=0,o[k+2]=1),k+=3,a&&(a[B]=et,a[B+1]=q,B+=2)),se+=3}function lt(b,et,q,nt,F){c.copy(et).sub(b).normalize(),h.copy(q).sub(b).normalize();let O=Math.PI,ht=c.dot(h);Math.abs(ht)<1&&(O=Math.abs(Math.acos(ht))),O/=n,u.copy(et);for(let P=0,E=n-1;P<E;P++)f.copy(u).rotateAround(b,O),T(u,nt,F),T(f,nt,F),T(b,nt,.5),u.copy(f);T(f,nt,F),T(q,nt,F),T(b,nt,.5)}function tt(){T(d,dt,1),T(m,dt,0),T(M,G,0),T(d,dt,1),T(M,G,0),T(C,G,1)}function H(b,et,q){et?b?(T(d,dt,1),T(m,dt,0),T(M,G,0),T(d,dt,1),T(M,G,0),T(L,G,1),T(M,q,0),T(A,q,0),T(L,q,.5)):(T(d,dt,1),T(m,dt,0),T(C,G,1),T(m,dt,0),T(L,G,0),T(C,G,1),T(C,q,1),T(L,q,0),T(w,q,1)):b?(T(M,q,0),T(A,q,0),T(z,q,.5)):(T(C,q,1),T(w,q,0),T(z,q,.5))}function st(b,et){et&&(b?(T(d,dt,1),T(m,dt,0),T(M,G,0),T(d,dt,1),T(M,G,0),T(L,G,1),T(M,dt,0),T(z,G,.5),T(L,G,1),T(z,G,.5),T(A,dt,0),T(L,G,1)):(T(d,dt,1),T(m,dt,0),T(C,G,1),T(m,dt,0),T(L,G,0),T(C,G,1),T(C,dt,1),T(L,G,0),T(z,G,.5),T(z,G,.5),T(L,G,0),T(w,dt,1)))}function W(b,et,q,nt,F,O){switch(e.strokeLineCap){case"round":F?lt(b,q,et,O,.5):lt(b,et,q,O,.5);break;case"square":if(F)c.subVectors(et,b),h.set(c.y,-c.x),u.addVectors(c,h).add(b),f.subVectors(h,c).add(b),nt?(u.toArray(r,3),f.toArray(r,0),f.toArray(r,9)):(u.toArray(r,3),a[7]===1?f.toArray(r,9):u.toArray(r,9),f.toArray(r,0));else{c.subVectors(q,b),h.set(c.y,-c.x),u.addVectors(c,h).add(b),f.subVectors(h,c).add(b);let ht=r.length;nt?(u.toArray(r,ht-3),f.toArray(r,ht-6),f.toArray(r,ht-12)):(f.toArray(r,ht-6),u.toArray(r,ht-3),f.toArray(r,ht-12))}break;default:break}}function V(b){let et=!1;for(let nt=1,F=b.length-1;nt<F;nt++)if(b[nt].distanceTo(b[nt+1])<s){et=!0;break}if(!et)return b;let q=[];q.push(b[0]);for(let nt=1,F=b.length-1;nt<F;nt++)b[nt].distanceTo(b[nt+1])>=s&&q.push(b[nt]);return q.push(b[b.length-1]),q}}};function Gp(i,t=Math.PI/3){let e=Math.cos(t),n=(1+1e-10)*100,s=[new Q,new Q,new Q],r=new Q,o=new Q,a=new Q,l=new Q;function c(y){let m=~~(y.x*n),d=~~(y.y*n),R=~~(y.z*n);return`${m},${d},${R}`}let h=i.index?i.toNonIndexed():i,u=h.attributes.position,f={};for(let y=0,m=u.count/3;y<m;y++){let d=3*y,R=s[0].fromBufferAttribute(u,d+0),_=s[1].fromBufferAttribute(u,d+1),M=s[2].fromBufferAttribute(u,d+2);r.subVectors(M,_),o.subVectors(R,_);let C=new Q().crossVectors(r,o).normalize();for(let A=0;A<3;A++){let w=s[A],L=c(w);L in f||(f[L]=[]),f[L].push(C)}}let p=new Float32Array(u.count*3),g=new an(p,3,!1);for(let y=0,m=u.count/3;y<m;y++){let d=3*y,R=s[0].fromBufferAttribute(u,d+0),_=s[1].fromBufferAttribute(u,d+1),M=s[2].fromBufferAttribute(u,d+2);r.subVectors(M,_),o.subVectors(R,_),a.crossVectors(r,o).normalize();for(let C=0;C<3;C++){let A=s[C],w=c(A),L=f[w];l.set(0,0,0);for(let v=0,x=L.length;v<x;v++){let U=L[v];a.dot(U)>e&&l.add(U)}l.normalize(),g.setXYZ(d+C,l.x,l.y,l.z)}}return h.setAttribute("normal",g),h}var L0=class extends Ps{constructor(){super();let t=new ss;t.deleteAttribute("uv");let e=new Cn({side:On}),n=new Cn,s=new Vr(16777215,900,28,2);s.position.set(.418,16.199,.3),this.add(s);let r=new Yt(t,e);r.position.set(-.757,13.219,.717),r.scale.set(31.713,28.305,28.591),this.add(r);let o=new Yt(t,n);o.position.set(-10.906,2.009,1.846),o.rotation.set(0,-.195,0),o.scale.set(2.328,7.905,4.651),this.add(o);let a=new Yt(t,n);a.position.set(-5.607,-.754,-.758),a.rotation.set(0,.994,0),a.scale.set(1.97,1.534,3.955),this.add(a);let l=new Yt(t,n);l.position.set(6.167,.857,7.803),l.rotation.set(0,.561,0),l.scale.set(3.927,6.285,3.687),this.add(l);let c=new Yt(t,n);c.position.set(-2.017,.018,6.124),c.rotation.set(0,.333,0),c.scale.set(2.002,4.566,2.064),this.add(c);let h=new Yt(t,n);h.position.set(2.291,-.756,-2.621),h.rotation.set(0,-.286,0),h.scale.set(1.546,1.552,1.496),this.add(h);let u=new Yt(t,n);u.position.set(-2.193,-.369,-5.547),u.rotation.set(0,.516,0),u.scale.set(3.875,3.487,2.986),this.add(u);let f=new Yt(t,$o(50));f.position.set(-16.116,14.37,8.208),f.scale.set(.1,2.428,2.739),this.add(f);let p=new Yt(t,$o(50));p.position.set(-16.109,18.021,-8.207),p.scale.set(.1,2.425,2.751),this.add(p);let g=new Yt(t,$o(17));g.position.set(14.904,12.198,-1.832),g.scale.set(.15,4.265,6.331),this.add(g);let y=new Yt(t,$o(43));y.position.set(-.462,8.89,14.52),y.scale.set(4.38,5.441,.088),this.add(y);let m=new Yt(t,$o(20));m.position.set(3.235,11.486,-12.541),m.scale.set(2.5,2,.1),this.add(m);let d=new Yt(t,$o(100));d.position.set(0,20,0),d.scale.set(1,.1,1),this.add(d)}dispose(){let t=new Set;this.traverse(e=>{e.isMesh&&(t.add(e.geometry),t.add(e.material))});for(let e of t)e.dispose()}};function $o(i){let t=new ln;return t.color.setScalar(i),t}var Xu={g:{A:[.891,"M0.0087 0 0.3122 0.688H0.5788L0.8823 0H0.6284L0.5918 0.0932H0.2893L0.2533 0ZM0.3539 0.258H0.5276L0.485 0.3719Q0.4816 0.3813 0.4766 0.3961Q0.4716 0.4108 0.466 0.4286Q0.4603 0.4463 0.455 0.4638Q0.4497 0.4814 0.445 0.4954H0.4377Q0.4324 0.478 0.4249 0.4556Q0.4175 0.4333 0.4102 0.411Q0.4028 0.3888 0.3965 0.3719Z"],B:[.875,"M0.074 0V0.688H0.619Q0.674 0.688 0.7194 0.6665Q0.7647 0.645 0.7917 0.607Q0.8186 0.569 0.8186 0.519Q0.8186 0.469 0.802 0.437Q0.7854 0.405 0.7578 0.3865Q0.7302 0.368 0.6972 0.359V0.355Q0.7352 0.347 0.7663 0.3275Q0.7974 0.308 0.816 0.273Q0.8346 0.238 0.8346 0.183Q0.8346 0.128 0.8067 0.087Q0.7787 0.046 0.7312 0.023Q0.6836 0 0.625 0ZM0.3116 0.16H0.5347Q0.5605 0.16 0.5763 0.176Q0.5921 0.192 0.5921 0.224Q0.5921 0.239 0.5848 0.2515Q0.5775 0.264 0.5644 0.271Q0.5513 0.278 0.5347 0.278H0.3116ZM0.3116 0.42H0.5187Q0.5368 0.42 0.5493 0.4275Q0.5618 0.435 0.5689 0.449Q0.5761 0.463 0.5761 0.484Q0.5761 0.506 0.5593 0.5215Q0.5425 0.537 0.5187 0.537H0.3116Z"],C:[.881,"M0.4564 -0.012Q0.3189 -0.012 0.2276 0.0283Q0.1362 0.0686 0.0906 0.1478Q0.045 0.227 0.045 0.344Q0.045 0.5168 0.1499 0.6084Q0.2548 0.7 0.4577 0.7Q0.5705 0.7 0.6555 0.6639Q0.7406 0.6279 0.7883 0.5616Q0.836 0.4952 0.836 0.405H0.6065Q0.6065 0.4424 0.588 0.4708Q0.5695 0.4992 0.5357 0.5152Q0.5018 0.5312 0.4548 0.5312Q0.3969 0.5312 0.3601 0.5092Q0.3232 0.4873 0.3061 0.4494Q0.2889 0.4115 0.2889 0.3638V0.3248Q0.2889 0.2784 0.3063 0.2402Q0.3236 0.202 0.3593 0.1794Q0.395 0.1568 0.4508 0.1568Q0.5032 0.1568 0.5393 0.1718Q0.5755 0.1868 0.5945 0.2144Q0.6135 0.2419 0.6135 0.279H0.836Q0.836 0.1914 0.791 0.1258Q0.7459 0.0601 0.661 0.0241Q0.5761 -0.012 0.4564 -0.012Z"],D:[.877,"M0.074 0V0.688H0.4373Q0.5617 0.688 0.65 0.6491Q0.7383 0.6102 0.7853 0.5335Q0.8322 0.4569 0.8322 0.344Q0.8322 0.2315 0.7853 0.1547Q0.7383 0.0778 0.65 0.0389Q0.5617 0 0.4373 0ZM0.3116 0.1688H0.4262Q0.4654 0.1688 0.4955 0.1801Q0.5255 0.1914 0.5463 0.212Q0.5672 0.2326 0.5777 0.2616Q0.5883 0.2905 0.5883 0.3262V0.3631Q0.5883 0.3988 0.5777 0.4274Q0.5672 0.456 0.5463 0.4766Q0.5255 0.4972 0.4955 0.5082Q0.4654 0.5192 0.4262 0.5192H0.3116Z"],E:[.81,"M0.0751 0V0.688H0.7597V0.5192H0.3134V0.428H0.6974V0.2674H0.3134V0.1688H0.7673V0Z"],F:[.757,"M0.074 0V0.688H0.7196V0.5192H0.3116V0.4024H0.6668V0.2361H0.3116V0Z"],G:[.948,"M0.4366 -0.012Q0.241 -0.012 0.143 0.0767Q0.045 0.1654 0.045 0.344Q0.045 0.462 0.0964 0.541Q0.1477 0.62 0.2452 0.66Q0.3426 0.7 0.4802 0.7Q0.5624 0.7 0.6349 0.6835Q0.7073 0.667 0.7629 0.6345Q0.8184 0.602 0.8496 0.553Q0.8807 0.504 0.8807 0.439H0.6512Q0.6512 0.4604 0.6384 0.4777Q0.6257 0.4951 0.6032 0.5069Q0.5807 0.5188 0.5518 0.525Q0.5228 0.5312 0.4904 0.5312Q0.4399 0.5312 0.4019 0.52Q0.3639 0.5089 0.3387 0.4869Q0.3134 0.465 0.3008 0.434Q0.2883 0.4031 0.2883 0.3632V0.3248Q0.2883 0.269 0.3096 0.2316Q0.331 0.1942 0.3738 0.1755Q0.4167 0.1568 0.4808 0.1568Q0.5261 0.1568 0.5649 0.1664Q0.6036 0.1759 0.6271 0.195Q0.6505 0.214 0.6505 0.24V0.244H0.4606V0.384H0.8814V0H0.7507L0.7287 0.0731Q0.692 0.0452 0.6479 0.0259Q0.6039 0.0066 0.5516 -0.0027Q0.4992 -0.012 0.4366 -0.012Z"],H:[.946,"M0.074 0V0.688H0.3116V0.4415H0.634V0.688H0.8716V0H0.634V0.2572H0.3116V0Z"],I:[.386,"M0.074 0V0.688H0.3116V0Z"],J:[.729,"M0.34 -0.012Q0.2388 -0.012 0.1678 0.0146Q0.0968 0.0413 0.0596 0.0987Q0.0224 0.1561 0.0224 0.2467V0.2602H0.246V0.2451Q0.246 0.1971 0.2678 0.177Q0.2897 0.1568 0.3317 0.1568Q0.3782 0.1568 0.4004 0.1795Q0.4226 0.2022 0.4226 0.2566V0.688H0.6608V0.2608Q0.6608 0.1651 0.6224 0.1048Q0.5839 0.0445 0.5122 0.0162Q0.4405 -0.012 0.34 -0.012Z"],K:[.932,"M0.074 0V0.688H0.3116V0.3876L0.613 0.688H0.9074L0.624 0.4063L0.9144 0H0.6278L0.4517 0.2583L0.3116 0.1382V0Z"],L:[.743,"M0.074 0V0.688H0.3116V0.1843H0.7242V0Z"],M:[1.104,"M0.074 0V0.688H0.4332L0.5103 0.4396Q0.5168 0.4215 0.5247 0.3931Q0.5325 0.3647 0.5403 0.3345Q0.5482 0.3043 0.5539 0.2807H0.5613Q0.5663 0.3008 0.5738 0.3284Q0.5813 0.356 0.5896 0.3858Q0.5979 0.4155 0.6052 0.4396L0.6823 0.688H1.0298V0H0.7958V0.2813Q0.7958 0.3117 0.7963 0.3462Q0.7968 0.3807 0.7976 0.4129Q0.7984 0.4452 0.7984 0.4676H0.7904Q0.7849 0.4457 0.7768 0.4164Q0.7688 0.3872 0.7605 0.3588Q0.7523 0.3304 0.745 0.3097L0.6438 0H0.4443L0.3428 0.3097Q0.3339 0.3374 0.3249 0.3671Q0.3158 0.3968 0.3089 0.4235Q0.302 0.4502 0.2973 0.4672H0.2893Q0.2903 0.448 0.291 0.4174Q0.2917 0.3867 0.2922 0.3514Q0.2927 0.3162 0.2927 0.2813V0Z"],N:[.944,"M0.074 0V0.688H0.2793L0.5739 0.4154Q0.581 0.4086 0.5934 0.3954Q0.6059 0.3821 0.6191 0.3681Q0.6324 0.354 0.6417 0.3439L0.6499 0.3446Q0.6495 0.3637 0.6495 0.3886Q0.6495 0.4136 0.6495 0.4327V0.688H0.8704V0H0.6667L0.3732 0.2724Q0.3537 0.2905 0.3343 0.3099Q0.315 0.3293 0.302 0.343L0.2945 0.3423Q0.2948 0.3265 0.2948 0.3033Q0.2948 0.2802 0.2948 0.2603V0Z"],O:[.945,"M0.4721 -0.012Q0.3403 -0.012 0.2443 0.0299Q0.1484 0.0718 0.0967 0.1513Q0.045 0.2308 0.045 0.3437Q0.045 0.4575 0.0967 0.5372Q0.1484 0.6168 0.2443 0.6584Q0.3403 0.7 0.4721 0.7Q0.6057 0.7 0.7012 0.6584Q0.7966 0.6168 0.8483 0.5372Q0.9 0.4575 0.9 0.3437Q0.9 0.2308 0.8483 0.1513Q0.7966 0.0718 0.7012 0.0299Q0.6057 -0.012 0.4721 -0.012ZM0.4723 0.1568Q0.5154 0.1568 0.5496 0.169Q0.5838 0.1811 0.6077 0.2037Q0.6317 0.2263 0.6439 0.2575Q0.6561 0.2886 0.6561 0.3254V0.3638Q0.6561 0.4005 0.6439 0.4314Q0.6317 0.4623 0.6077 0.4846Q0.5838 0.5069 0.5496 0.519Q0.5154 0.5312 0.4723 0.5312Q0.4293 0.5312 0.3951 0.519Q0.3608 0.5069 0.3371 0.4846Q0.3133 0.4623 0.3011 0.4314Q0.2889 0.4005 0.2889 0.3638V0.3254Q0.2889 0.2886 0.3011 0.2575Q0.3133 0.2263 0.3371 0.2037Q0.3608 0.1811 0.3951 0.169Q0.4293 0.1568 0.4723 0.1568Z"],P:[.814,"M0.074 0V0.688H0.5741Q0.641 0.688 0.6921 0.6579Q0.7432 0.6277 0.7718 0.5741Q0.8005 0.5205 0.8005 0.4502Q0.8005 0.378 0.7713 0.3239Q0.7422 0.2698 0.6911 0.2401Q0.64 0.2105 0.5741 0.2105H0.3116V0ZM0.3116 0.3779H0.5033Q0.5404 0.3779 0.5584 0.3959Q0.5765 0.414 0.5765 0.4489Q0.5765 0.4729 0.5683 0.4884Q0.5602 0.5039 0.544 0.5119Q0.5279 0.5199 0.5033 0.5199H0.3116Z"],Q:[.945,"M0.5786 -0.131 0.4581 -0.0099Q0.456 -0.0103 0.4525 -0.0105Q0.4489 -0.0106 0.4439 -0.0106Q0.3244 -0.0106 0.2347 0.0315Q0.1449 0.0736 0.095 0.1531Q0.045 0.2326 0.045 0.344Q0.045 0.4575 0.0967 0.5372Q0.1484 0.6168 0.2442 0.6584Q0.34 0.7 0.4723 0.7Q0.6057 0.7 0.7012 0.6584Q0.7966 0.6168 0.8483 0.5372Q0.9 0.4575 0.9 0.344Q0.9 0.2296 0.847 0.1496Q0.7941 0.0696 0.6974 0.028L0.8761 -0.131ZM0.4723 0.1568Q0.5154 0.1568 0.5496 0.169Q0.5838 0.1811 0.6077 0.2037Q0.6317 0.2263 0.6439 0.2574Q0.6561 0.2885 0.6561 0.3254V0.3638Q0.6561 0.4008 0.6439 0.4315Q0.6317 0.4623 0.6077 0.4846Q0.5838 0.5069 0.5496 0.519Q0.5154 0.5312 0.4723 0.5312Q0.4293 0.5312 0.3951 0.519Q0.3608 0.5069 0.3371 0.4846Q0.3133 0.4623 0.3011 0.4315Q0.2889 0.4008 0.2889 0.3638V0.3254Q0.2889 0.2885 0.3011 0.2574Q0.3133 0.2263 0.3371 0.2037Q0.3608 0.1811 0.3951 0.169Q0.4293 0.1568 0.4723 0.1568Z"],R:[.884,"M0.074 0V0.688H0.6106Q0.6876 0.688 0.7391 0.6564Q0.7906 0.6247 0.8166 0.5734Q0.8426 0.5222 0.8426 0.4629Q0.8426 0.395 0.8119 0.3422Q0.7812 0.2894 0.7244 0.2578L0.86 0H0.5922L0.4878 0.2208H0.3116V0ZM0.3116 0.3853H0.5351Q0.5624 0.3853 0.581 0.4039Q0.5997 0.4224 0.5997 0.4545Q0.5997 0.4755 0.591 0.4906Q0.5824 0.5056 0.5681 0.5138Q0.5538 0.522 0.5351 0.522H0.3116Z"],S:[.824,"M0.4374 -0.012Q0.3549 -0.012 0.2835 -0.0015Q0.212 0.009 0.1582 0.0345Q0.1043 0.06 0.0737 0.1055Q0.043 0.151 0.043 0.22Q0.043 0.222 0.043 0.2255Q0.043 0.229 0.044 0.233H0.2735Q0.2725 0.229 0.2725 0.2255Q0.2725 0.222 0.2725 0.219Q0.2725 0.189 0.2903 0.173Q0.3082 0.157 0.3404 0.1515Q0.3726 0.146 0.4142 0.146Q0.4307 0.146 0.4487 0.1465Q0.4666 0.147 0.4836 0.1495Q0.5006 0.152 0.5143 0.157Q0.528 0.162 0.5362 0.1705Q0.5445 0.179 0.5445 0.192Q0.5445 0.2104 0.524 0.2207Q0.5034 0.2311 0.4684 0.2375Q0.4333 0.2439 0.3899 0.2496Q0.3466 0.2553 0.2999 0.2639Q0.2532 0.2724 0.2098 0.2871Q0.1665 0.3018 0.1314 0.3262Q0.0963 0.3507 0.0758 0.3884Q0.0553 0.4262 0.0553 0.48Q0.0553 0.54 0.0844 0.582Q0.1136 0.624 0.1638 0.65Q0.214 0.676 0.2788 0.688Q0.3436 0.7 0.4142 0.7Q0.4864 0.7 0.5499 0.6881Q0.6134 0.6763 0.6621 0.6509Q0.7108 0.6256 0.7386 0.5852Q0.7665 0.5449 0.7668 0.488V0.476H0.5394V0.48Q0.5394 0.4993 0.5278 0.515Q0.5162 0.5306 0.4907 0.5403Q0.4651 0.55 0.4235 0.55Q0.382 0.55 0.3541 0.544Q0.3262 0.538 0.3127 0.5275Q0.2992 0.517 0.2992 0.505Q0.2992 0.4866 0.3197 0.4759Q0.3402 0.4652 0.3753 0.4588Q0.4104 0.4524 0.4538 0.4467Q0.4971 0.441 0.5438 0.4331Q0.5905 0.4252 0.6338 0.4116Q0.6772 0.3979 0.7123 0.3744Q0.7474 0.351 0.7679 0.3154Q0.7884 0.2798 0.7884 0.228Q0.7884 0.143 0.7425 0.09Q0.6966 0.037 0.6172 0.0125Q0.5378 -0.012 0.4374 -0.012Z"],T:[.821,"M0.2912 0V0.5037H0.023V0.688H0.7968V0.5037H0.5289V0Z"],U:[.933,"M0.4663 -0.012Q0.3365 -0.012 0.2495 0.025Q0.1624 0.062 0.1182 0.1341Q0.074 0.2063 0.074 0.3116V0.688H0.3116V0.3197Q0.3116 0.2448 0.3516 0.2012Q0.3915 0.1575 0.4659 0.1575Q0.541 0.1575 0.5811 0.2012Q0.6212 0.2448 0.6212 0.3197V0.688H0.8588V0.3116Q0.8588 0.2063 0.8148 0.1341Q0.7708 0.062 0.6834 0.025Q0.596 -0.012 0.4663 -0.012Z"],V:[.88,"M0.3135 0 0.0112 0.688H0.2716L0.3864 0.3886Q0.3923 0.3743 0.4019 0.347Q0.4114 0.3198 0.4222 0.2896Q0.4329 0.2593 0.4408 0.2344H0.4482Q0.4555 0.2567 0.4654 0.2856Q0.4753 0.3145 0.4854 0.3423Q0.4954 0.37 0.5026 0.3886L0.6191 0.688H0.8688L0.5669 0Z"],W:[1.147,"M0.1922 0 0.005 0.688H0.2491L0.3232 0.387Q0.3284 0.3687 0.3326 0.3481Q0.3369 0.3274 0.3409 0.3085Q0.3449 0.2897 0.3473 0.2769H0.3532Q0.3552 0.2872 0.358 0.3013Q0.3608 0.3154 0.3637 0.3303Q0.3665 0.3452 0.3699 0.3601Q0.3734 0.375 0.376 0.387L0.4472 0.688H0.7183L0.7903 0.387Q0.7942 0.3718 0.7983 0.352Q0.8025 0.3321 0.8065 0.312Q0.8105 0.2919 0.8135 0.2769H0.8194Q0.8214 0.2882 0.8245 0.3023Q0.8277 0.3164 0.8306 0.3313Q0.8336 0.3462 0.8371 0.3606Q0.8405 0.375 0.8432 0.387L0.9164 0.688H1.1422L0.955 0H0.6857L0.5979 0.3636Q0.5946 0.3792 0.5903 0.3963Q0.586 0.4135 0.5826 0.429Q0.5792 0.4444 0.5769 0.4542H0.571Q0.568 0.4422 0.5641 0.4257Q0.5603 0.4091 0.5566 0.3929Q0.553 0.3767 0.55 0.3636L0.4615 0Z"],X:[.895,"M0.0091 0 0.3076 0.3582 0.037 0.688H0.3372L0.4611 0.5203H0.4676L0.5976 0.688H0.8734L0.6011 0.3643L0.899 0H0.599L0.4483 0.2012H0.4411L0.2866 0Z"],Y:[.898,"M0.3312 0V0.2696L0.0134 0.688H0.2898L0.4519 0.4571H0.4578L0.6199 0.688H0.8846L0.5688 0.2696V0Z"],Z:[.821,"M0.024 0V0.071L0.3942 0.5192H0.0518V0.688H0.7809V0.617L0.4101 0.1688H0.7902V0Z"],"0":[.759,"M0.3801 -0.012Q0.2823 -0.012 0.2166 0.0141Q0.151 0.0403 0.1126 0.0879Q0.0741 0.1356 0.0576 0.2007Q0.041 0.2659 0.041 0.344Q0.041 0.4221 0.0576 0.4873Q0.0741 0.5524 0.1122 0.6001Q0.1504 0.6477 0.216 0.6739Q0.2816 0.7 0.3794 0.7Q0.4776 0.7 0.5431 0.6739Q0.6085 0.6477 0.6468 0.6001Q0.685 0.5524 0.7016 0.4873Q0.7182 0.4221 0.7182 0.344Q0.7182 0.2659 0.7016 0.2007Q0.685 0.1356 0.6471 0.0879Q0.6092 0.0403 0.5437 0.0141Q0.4782 -0.012 0.3801 -0.012ZM0.3801 0.1268Q0.4253 0.1268 0.4514 0.1468Q0.4776 0.1667 0.4885 0.2079Q0.4994 0.2491 0.4994 0.3123V0.378Q0.4994 0.4416 0.4885 0.4823Q0.4776 0.523 0.4514 0.5424Q0.4253 0.5618 0.3801 0.5618Q0.3355 0.5618 0.309 0.5424Q0.2826 0.523 0.2712 0.4823Q0.2598 0.4416 0.2598 0.378V0.3123Q0.2598 0.2491 0.2712 0.2079Q0.2826 0.1667 0.309 0.1468Q0.3355 0.1268 0.3801 0.1268Z"],"1":[.708,"M0.0826 0V0.163H0.2808V0.465H0.0826V0.581Q0.1373 0.584 0.1994 0.6Q0.2616 0.616 0.3209 0.64Q0.3802 0.664 0.4256 0.689H0.4958V0.163H0.6797V0Z"],"2":[.758,"M0.049 0V0.0486Q0.049 0.0951 0.0718 0.1342Q0.0946 0.1733 0.1325 0.2068Q0.1703 0.2403 0.215 0.2705Q0.2597 0.3007 0.3044 0.3303Q0.3496 0.3603 0.3894 0.3847Q0.4292 0.409 0.454 0.4334Q0.4789 0.4578 0.4789 0.486Q0.4789 0.5056 0.468 0.5218Q0.4571 0.538 0.4338 0.5475Q0.4105 0.5571 0.3712 0.5571Q0.335 0.5571 0.3097 0.5451Q0.2844 0.5331 0.2709 0.5122Q0.2575 0.4914 0.2575 0.465V0.445H0.052Q0.051 0.451 0.051 0.4565Q0.051 0.462 0.051 0.467Q0.051 0.538 0.0889 0.59Q0.1269 0.642 0.2029 0.671Q0.279 0.7 0.3934 0.7Q0.4646 0.7 0.5213 0.6865Q0.578 0.6729 0.6182 0.6464Q0.6585 0.6198 0.6799 0.5812Q0.7012 0.5426 0.7012 0.493Q0.7012 0.4457 0.6778 0.4068Q0.6544 0.3679 0.6151 0.3349Q0.5758 0.302 0.5288 0.2736Q0.4817 0.2452 0.4334 0.2193Q0.4158 0.2097 0.3996 0.2008Q0.3833 0.1919 0.3705 0.1853Q0.3578 0.1787 0.35 0.1741H0.7099V0Z"],"3":[.76,"M0.3817 -0.012Q0.2657 -0.012 0.1902 0.0153Q0.1146 0.0426 0.0783 0.0883Q0.042 0.1339 0.042 0.1886V0.2096H0.2449V0.1906Q0.2449 0.1633 0.2749 0.1454Q0.3048 0.1276 0.3668 0.1276Q0.4382 0.1276 0.4673 0.1523Q0.4964 0.177 0.4964 0.217Q0.4964 0.2407 0.4847 0.2559Q0.4729 0.2711 0.4539 0.2788Q0.4349 0.2864 0.4117 0.2864H0.3214V0.4146H0.3931Q0.4163 0.4146 0.4353 0.4222Q0.4544 0.4299 0.4661 0.4453Q0.4778 0.4606 0.4778 0.484Q0.4778 0.505 0.4656 0.5227Q0.4534 0.5404 0.4287 0.551Q0.4041 0.5617 0.3668 0.5617Q0.338 0.5617 0.3141 0.5525Q0.2902 0.5434 0.2763 0.5287Q0.2624 0.514 0.2624 0.497V0.4844H0.0678V0.512Q0.0678 0.564 0.105 0.6065Q0.1421 0.649 0.2132 0.6745Q0.2843 0.7 0.3864 0.7Q0.4867 0.7 0.5555 0.6751Q0.6243 0.6503 0.6598 0.6081Q0.6952 0.5659 0.6952 0.513Q0.6952 0.4771 0.6805 0.4464Q0.6658 0.4157 0.6397 0.3939Q0.6137 0.372 0.5792 0.361V0.357Q0.6452 0.3416 0.6818 0.2971Q0.7184 0.2526 0.7184 0.187Q0.7177 0.132 0.6814 0.087Q0.6451 0.042 0.5709 0.015Q0.4967 -0.012 0.3817 -0.012Z"],"4":[.764,"M0.413 0V0.1384H0.023V0.2951Q0.0611 0.3425 0.1027 0.4073Q0.1443 0.4722 0.1821 0.5477Q0.2199 0.6233 0.2457 0.7H0.4699Q0.4652 0.6676 0.445 0.6256Q0.4248 0.5836 0.3946 0.537Q0.3644 0.4903 0.3288 0.4448Q0.2933 0.3993 0.2575 0.3594Q0.2216 0.3196 0.1894 0.2906H0.413V0.4304Q0.428 0.4484 0.4457 0.4744Q0.4634 0.5004 0.4807 0.5292Q0.498 0.558 0.5116 0.5855Q0.5252 0.613 0.5321 0.634H0.6261V0.2906H0.7413V0.1384H0.6261V0Z"],"5":[.76,"M0.3916 -0.012Q0.2756 -0.012 0.1973 0.0175Q0.1189 0.047 0.0789 0.0995Q0.039 0.152 0.039 0.222H0.2419Q0.2432 0.1934 0.2584 0.1721Q0.2736 0.1507 0.3017 0.1393Q0.3299 0.1279 0.3694 0.1279Q0.4101 0.1279 0.4387 0.1401Q0.4674 0.1524 0.4826 0.175Q0.4978 0.1977 0.4978 0.2293Q0.4978 0.2612 0.4826 0.2839Q0.4674 0.3066 0.4387 0.3188Q0.4101 0.331 0.3697 0.331Q0.3386 0.331 0.3158 0.3239Q0.293 0.3168 0.278 0.3056Q0.2631 0.2944 0.2539 0.281L0.0735 0.303L0.107 0.688H0.6591V0.5161H0.2707L0.2608 0.4134Q0.271 0.4198 0.2962 0.4304Q0.3214 0.4411 0.3585 0.4501Q0.3957 0.459 0.441 0.459Q0.5262 0.459 0.5883 0.4316Q0.6505 0.4043 0.6845 0.3521Q0.7184 0.2999 0.7184 0.225Q0.7184 0.1581 0.6785 0.1044Q0.6386 0.0507 0.5653 0.0194Q0.4921 -0.012 0.3916 -0.012Z"],"6":[.762,"M0.387 -0.012Q0.3011 -0.012 0.2365 0.0085Q0.1718 0.029 0.1284 0.0705Q0.085 0.112 0.063 0.176Q0.041 0.24 0.041 0.327Q0.041 0.427 0.063 0.498Q0.085 0.569 0.1284 0.6135Q0.1718 0.658 0.2365 0.679Q0.3011 0.7 0.387 0.7Q0.4818 0.7 0.5532 0.6735Q0.6246 0.647 0.6651 0.5955Q0.7055 0.544 0.7055 0.468H0.5019Q0.5019 0.4997 0.4879 0.5206Q0.4738 0.5414 0.4486 0.5516Q0.4235 0.5618 0.39 0.5618Q0.3391 0.5618 0.3117 0.5428Q0.2842 0.5239 0.274 0.4853Q0.2638 0.4468 0.2638 0.387Q0.2899 0.4066 0.3211 0.418Q0.3524 0.4293 0.3845 0.4341Q0.4166 0.439 0.4427 0.439Q0.5216 0.439 0.5857 0.415Q0.6498 0.391 0.6878 0.344Q0.7257 0.297 0.7257 0.228Q0.7257 0.151 0.684 0.0975Q0.6422 0.044 0.5661 0.016Q0.4901 -0.012 0.387 -0.012ZM0.3857 0.1268Q0.4241 0.1268 0.4516 0.1375Q0.479 0.1482 0.4937 0.1691Q0.5084 0.1899 0.5084 0.2203Q0.5084 0.2516 0.4937 0.2724Q0.479 0.2931 0.4517 0.3041Q0.4245 0.3152 0.3861 0.3152Q0.3487 0.3152 0.3212 0.3043Q0.2938 0.2934 0.2791 0.2729Q0.2644 0.2524 0.2644 0.221Q0.2644 0.1906 0.2789 0.1696Q0.2934 0.1486 0.3209 0.1377Q0.3483 0.1268 0.3857 0.1268Z"],"7":[.723,"M0.1689 0Q0.1689 0.071 0.1878 0.1397Q0.2066 0.2084 0.2406 0.2732Q0.2746 0.3381 0.3208 0.3983Q0.367 0.4584 0.4211 0.5134H0.029V0.688H0.7018V0.5944Q0.658 0.5474 0.6163 0.4979Q0.5745 0.4484 0.5384 0.3966Q0.5023 0.3447 0.4753 0.29Q0.4482 0.2354 0.433 0.1777Q0.4178 0.12 0.4178 0.059V0Z"],"8":[.77,"M0.3845 -0.012Q0.2795 -0.012 0.2018 0.011Q0.1242 0.034 0.0816 0.079Q0.0391 0.124 0.0391 0.189Q0.0391 0.251 0.0742 0.2873Q0.1093 0.3236 0.166 0.349Q0.1077 0.3864 0.0881 0.4202Q0.0686 0.454 0.0686 0.497Q0.0686 0.563 0.1108 0.608Q0.153 0.653 0.225 0.6765Q0.297 0.7 0.3845 0.7Q0.4726 0.7 0.5444 0.6765Q0.6163 0.653 0.6587 0.608Q0.7011 0.563 0.7011 0.497Q0.7011 0.4533 0.6814 0.4195Q0.6616 0.3857 0.6037 0.349Q0.6614 0.3236 0.6962 0.2873Q0.731 0.251 0.731 0.189Q0.731 0.124 0.6881 0.079Q0.6452 0.034 0.5676 0.011Q0.4901 -0.012 0.3845 -0.012ZM0.3845 0.1268Q0.444 0.1268 0.4765 0.1472Q0.5089 0.1676 0.5089 0.2056Q0.5089 0.2441 0.4759 0.2643Q0.443 0.2844 0.3845 0.2844Q0.3264 0.2844 0.2941 0.2643Q0.2618 0.2441 0.2618 0.2056Q0.2618 0.1676 0.2935 0.1472Q0.3253 0.1268 0.3845 0.1268ZM0.3845 0.4166Q0.443 0.4166 0.4759 0.435Q0.5089 0.4535 0.5089 0.489Q0.5089 0.5249 0.4765 0.5433Q0.444 0.5618 0.3845 0.5618Q0.3253 0.5618 0.2935 0.5433Q0.2618 0.5249 0.2618 0.489Q0.2618 0.4535 0.2941 0.435Q0.3264 0.4166 0.3845 0.4166Z"],"9":[.762,"M0.3747 -0.012Q0.2809 -0.012 0.209 0.0145Q0.1371 0.041 0.0966 0.0925Q0.0562 0.144 0.0562 0.22H0.2598Q0.2598 0.1886 0.2739 0.1676Q0.2879 0.1466 0.3133 0.1364Q0.3386 0.1262 0.3717 0.1262Q0.423 0.1262 0.4502 0.1453Q0.4775 0.1645 0.4877 0.2032Q0.498 0.2418 0.498 0.301Q0.4728 0.2817 0.4411 0.2702Q0.4093 0.2587 0.3777 0.2539Q0.3462 0.249 0.319 0.249Q0.2402 0.249 0.176 0.273Q0.1119 0.297 0.0739 0.3445Q0.036 0.392 0.036 0.46Q0.036 0.537 0.0778 0.5905Q0.1195 0.644 0.1956 0.672Q0.2716 0.7 0.3747 0.7Q0.4606 0.7 0.5252 0.6795Q0.5899 0.659 0.6333 0.6175Q0.6767 0.576 0.6987 0.512Q0.7207 0.448 0.7207 0.361Q0.7207 0.261 0.6987 0.19Q0.6767 0.119 0.6333 0.0745Q0.5899 0.03 0.5252 0.009Q0.4606 -0.012 0.3747 -0.012ZM0.3753 0.3728Q0.4137 0.3728 0.4408 0.3835Q0.4679 0.3942 0.4826 0.4151Q0.4973 0.4359 0.4973 0.4663Q0.4973 0.4976 0.4826 0.5184Q0.4679 0.5391 0.441 0.5501Q0.414 0.5612 0.3756 0.5612Q0.3382 0.5612 0.3105 0.5503Q0.2827 0.5394 0.268 0.5189Q0.2533 0.4984 0.2533 0.467Q0.2533 0.4366 0.2678 0.4156Q0.2824 0.3946 0.3098 0.3837Q0.3372 0.3728 0.3753 0.3728Z"],".":[.364,"M0.0604 0V0.2035H0.3037V0Z"],",":[.364,"M0.0604 -0.1971V-0.107Q0.0873 -0.105 0.1133 -0.0905Q0.1394 -0.076 0.1565 -0.052Q0.1736 -0.028 0.1736 0H0.0604V0.2035H0.3037V0.023Q0.3037 -0.0501 0.2697 -0.0971Q0.2358 -0.144 0.1802 -0.1681Q0.1247 -0.1921 0.0604 -0.1971Z"],"!":[.37,"M0.1037 0.2626 0.0614 0.688H0.309L0.2664 0.2626ZM0.0661 0V0.1984H0.3044V0Z"],"?":[.695,"M0.249 0.2588V0.3037Q0.249 0.321 0.261 0.3364Q0.2731 0.3518 0.2921 0.3661Q0.311 0.3805 0.3322 0.3948Q0.3534 0.4092 0.3723 0.4241Q0.3913 0.4389 0.4034 0.4558Q0.4154 0.4726 0.4154 0.492Q0.4154 0.5066 0.4098 0.5188Q0.4042 0.531 0.3937 0.5394Q0.3831 0.5478 0.3676 0.5523Q0.3522 0.5569 0.332 0.5569Q0.303 0.5569 0.2844 0.5502Q0.2658 0.5435 0.2557 0.5322Q0.2456 0.5208 0.2417 0.5068Q0.2377 0.4927 0.2377 0.478Q0.2377 0.471 0.238 0.4645Q0.2384 0.458 0.2394 0.451H0.0387Q0.0371 0.461 0.0361 0.47Q0.0351 0.479 0.0351 0.489Q0.0351 0.528 0.0503 0.561Q0.0656 0.594 0.0939 0.6195Q0.1222 0.645 0.1617 0.663Q0.2011 0.681 0.249 0.6905Q0.2969 0.7 0.3516 0.7Q0.4046 0.7 0.4505 0.6915Q0.4964 0.6829 0.5327 0.6667Q0.569 0.6505 0.5949 0.6264Q0.6207 0.6024 0.6346 0.5712Q0.6486 0.54 0.6486 0.5024Q0.6486 0.4684 0.6345 0.4422Q0.6204 0.416 0.598 0.395Q0.5756 0.374 0.5509 0.3575Q0.5262 0.341 0.5038 0.3274Q0.4814 0.3137 0.4673 0.3007Q0.4532 0.2877 0.4532 0.2747V0.2588ZM0.2338 0V0.1984H0.4721V0Z"],"&":[1.002,"M0.4723 -0.012Q0.3321 -0.012 0.2426 0.0137Q0.1531 0.0394 0.1109 0.0851Q0.0686 0.1308 0.0686 0.192Q0.0686 0.253 0.1044 0.297Q0.1403 0.3409 0.2027 0.357V0.361Q0.1562 0.3757 0.124 0.4149Q0.0918 0.454 0.0918 0.503Q0.0918 0.5592 0.1336 0.6039Q0.1753 0.6486 0.2583 0.6743Q0.3414 0.7 0.4656 0.7Q0.5873 0.7 0.6739 0.6758Q0.7606 0.6516 0.8063 0.6094Q0.852 0.5672 0.852 0.512V0.487H0.6456L0.6452 0.4991Q0.6442 0.5161 0.6262 0.5291Q0.6081 0.5421 0.573 0.5493Q0.5379 0.5564 0.4842 0.5564Q0.439 0.5564 0.4064 0.5504Q0.3739 0.5444 0.3534 0.5333Q0.3329 0.5223 0.323 0.5076Q0.3131 0.4929 0.3131 0.475Q0.3131 0.4543 0.3247 0.4406Q0.3363 0.4269 0.3553 0.4207Q0.3744 0.4146 0.3956 0.4146H0.5316V0.2864H0.3704Q0.3482 0.2864 0.3296 0.2788Q0.3111 0.2711 0.3 0.2559Q0.2889 0.2407 0.2889 0.217Q0.2889 0.1907 0.3067 0.1717Q0.3246 0.1526 0.3649 0.1421Q0.4052 0.1316 0.4713 0.1316Q0.5392 0.1316 0.5772 0.1432Q0.6151 0.1549 0.6304 0.1748Q0.6456 0.1946 0.6456 0.218V0.4146H0.9994V0.2864H0.8528V0.222Q0.8528 0.151 0.8143 0.098Q0.7759 0.045 0.6922 0.0165Q0.6085 -0.012 0.4723 -0.012Z"],"\xB0":[.4,"M0.1996 0.3994Q0.1587 0.3994 0.1246 0.4194Q0.0906 0.4394 0.0705 0.474Q0.0504 0.5085 0.05 0.5495Q0.05 0.5907 0.07 0.6249Q0.09 0.659 0.1246 0.6795Q0.1592 0.7 0.2 0.7Q0.2419 0.7 0.2757 0.6794Q0.3096 0.6589 0.3301 0.625Q0.3506 0.5911 0.3506 0.5492Q0.3506 0.5084 0.3301 0.4739Q0.3095 0.4394 0.2755 0.4194Q0.2416 0.3994 0.1996 0.3994ZM0.1995 0.4883Q0.2253 0.4883 0.2432 0.506Q0.261 0.5238 0.261 0.5488Q0.261 0.5747 0.2428 0.5925Q0.2247 0.6104 0.1992 0.6104Q0.1746 0.6104 0.1568 0.5926Q0.1389 0.5748 0.1389 0.549Q0.1389 0.524 0.1567 0.5061Q0.1744 0.4883 0.1995 0.4883Z"],"%":[1.106,"M0.2552 0 0.7369 0.687H0.853L0.3732 0ZM0.2574 0.342Q0.1841 0.342 0.1388 0.3651Q0.0935 0.3883 0.0722 0.4289Q0.051 0.4696 0.051 0.5206Q0.051 0.5727 0.0722 0.6132Q0.0935 0.6537 0.1388 0.6769Q0.1841 0.7 0.2574 0.7Q0.3307 0.7 0.3763 0.6769Q0.422 0.6537 0.4427 0.6132Q0.4634 0.5727 0.4634 0.5206Q0.4634 0.4696 0.4427 0.4289Q0.422 0.3883 0.3763 0.3651Q0.3307 0.342 0.2574 0.342ZM0.2574 0.4231Q0.2962 0.4231 0.312 0.4478Q0.3279 0.4725 0.3279 0.5088V0.5332Q0.3279 0.5575 0.3211 0.577Q0.3144 0.5965 0.2988 0.6077Q0.2832 0.6189 0.2574 0.6189Q0.219 0.6189 0.2028 0.5944Q0.1865 0.5699 0.1865 0.5332V0.5088Q0.1865 0.4725 0.2028 0.4478Q0.219 0.4231 0.2574 0.4231ZM0.8502 -0.012Q0.7769 -0.012 0.7316 0.0111Q0.6863 0.0343 0.665 0.0749Q0.6438 0.1156 0.6438 0.1666Q0.6438 0.2187 0.665 0.2592Q0.6863 0.2997 0.7319 0.3229Q0.7775 0.346 0.8508 0.346Q0.9242 0.346 0.9695 0.3229Q1.0148 0.2997 1.0355 0.2592Q1.0562 0.2187 1.0562 0.1666Q1.0562 0.1156 1.0355 0.0749Q1.0148 0.0343 0.9691 0.0111Q0.9235 -0.012 0.8502 -0.012ZM0.8502 0.0691Q0.889 0.0691 0.9048 0.0938Q0.9207 0.1185 0.9207 0.1548V0.1792Q0.9207 0.2035 0.9139 0.2227Q0.9072 0.2419 0.8916 0.2534Q0.876 0.2649 0.8502 0.2649Q0.8118 0.2649 0.7956 0.2404Q0.7793 0.2159 0.7793 0.1792V0.1548Q0.7793 0.1185 0.7956 0.0938Q0.8118 0.0691 0.8502 0.0691Z"],"-":[.386,"M0.0464 0.1915V0.3585H0.3397V0.1915Z"],"+":[.718,"M0.2928 0V0.207H0.0769V0.339H0.2928V0.5459H0.4248V0.339H0.6407V0.207H0.4248V0Z"],"/":[.308,"M0 -0.048 0.1805 0.736H0.3079L0.1274 -0.048Z"]},n:{A:[.556,"M0.0011 0 0.1501 0.688H0.4062L0.5552 0H0.3578L0.3423 0.1006H0.2077L0.1931 0ZM0.2314 0.2528H0.3196L0.2974 0.4022Q0.2961 0.4115 0.2942 0.4267Q0.2923 0.4419 0.29 0.4604Q0.2877 0.479 0.2849 0.4975Q0.2822 0.516 0.28 0.5309H0.2711Q0.2688 0.512 0.2659 0.4886Q0.263 0.4651 0.26 0.4424Q0.2571 0.4197 0.2536 0.4022Z"],B:[.527,"M0.0436 0V0.688H0.3217Q0.3755 0.688 0.4163 0.6687Q0.4571 0.6495 0.4799 0.6128Q0.5028 0.5762 0.5028 0.5217Q0.5028 0.4779 0.4895 0.4464Q0.4762 0.4148 0.4533 0.3937Q0.4304 0.3725 0.4012 0.359V0.355Q0.4327 0.3443 0.4582 0.3262Q0.4837 0.308 0.499 0.2766Q0.5143 0.2452 0.5143 0.1955Q0.5143 0.1361 0.4882 0.0919Q0.4621 0.0478 0.4162 0.0239Q0.3703 0 0.3116 0ZM0.227 0.16H0.2876Q0.3053 0.16 0.3166 0.176Q0.3279 0.192 0.3279 0.224Q0.3279 0.239 0.3227 0.2515Q0.3176 0.264 0.3083 0.271Q0.2991 0.278 0.2876 0.278H0.227ZM0.227 0.42H0.2806Q0.293 0.42 0.3022 0.4275Q0.3114 0.435 0.3161 0.449Q0.3208 0.463 0.3208 0.484Q0.3208 0.506 0.3094 0.5215Q0.298 0.537 0.2806 0.537H0.227Z"],C:[.541,"M0.2857 -0.012Q0.1973 -0.012 0.1411 0.0262Q0.0848 0.0644 0.0582 0.1435Q0.0316 0.2225 0.0316 0.3449Q0.0316 0.5272 0.0966 0.614Q0.1616 0.7009 0.2893 0.7009Q0.3615 0.7009 0.4114 0.6719Q0.4613 0.6428 0.4876 0.5777Q0.5138 0.5126 0.5138 0.405H0.3341Q0.3341 0.4495 0.3304 0.4803Q0.3267 0.5111 0.315 0.5266Q0.3032 0.5422 0.2802 0.5422Q0.2556 0.5422 0.2427 0.5275Q0.2299 0.5129 0.2258 0.4841Q0.2218 0.4552 0.2218 0.4118V0.2762Q0.2218 0.2319 0.2263 0.2031Q0.2309 0.1742 0.2437 0.16Q0.2565 0.1458 0.2809 0.1458Q0.3043 0.1458 0.3167 0.1608Q0.3291 0.1758 0.3338 0.2057Q0.3384 0.2355 0.3384 0.279H0.5138Q0.5138 0.1752 0.4878 0.1111Q0.4617 0.0469 0.411 0.0175Q0.3603 -0.012 0.2857 -0.012Z"],D:[.537,"M0.0436 0V0.688H0.2772Q0.3647 0.688 0.4143 0.6514Q0.4639 0.6149 0.4848 0.5398Q0.5057 0.4647 0.5057 0.3467Q0.5057 0.2297 0.4839 0.1527Q0.4621 0.0758 0.4116 0.0379Q0.3612 0 0.2736 0ZM0.2306 0.1587H0.2633Q0.2805 0.1587 0.2914 0.1656Q0.3022 0.1725 0.3071 0.1874Q0.3121 0.2024 0.3138 0.2255Q0.3155 0.2486 0.3155 0.28V0.3946Q0.3155 0.4269 0.3138 0.4518Q0.3121 0.4766 0.3071 0.4938Q0.3022 0.5111 0.2914 0.5202Q0.2805 0.5293 0.2633 0.5293H0.2306Z"],E:[.489,"M0.0439 0V0.688H0.46V0.5293H0.2309V0.428H0.4221V0.27H0.2309V0.1587H0.4652V0Z"],F:[.43,"M0.0436 0V0.688H0.4215V0.5293H0.2306V0.3996H0.3844V0.2398H0.2306V0Z"],G:[.574,"M0.2699 -0.012Q0.1561 -0.012 0.0938 0.0758Q0.0316 0.1635 0.0316 0.344Q0.0316 0.4665 0.0617 0.545Q0.0918 0.6236 0.1503 0.6618Q0.2088 0.7 0.2947 0.7Q0.3533 0.7 0.398 0.6839Q0.4427 0.6679 0.4733 0.6354Q0.504 0.6029 0.5198 0.5539Q0.5356 0.5049 0.5356 0.439H0.3559Q0.3559 0.4601 0.3535 0.4786Q0.351 0.497 0.3437 0.5113Q0.3365 0.5256 0.3242 0.5339Q0.3118 0.5422 0.2912 0.5422Q0.2692 0.5422 0.2553 0.5339Q0.2414 0.5256 0.234 0.5096Q0.2266 0.4935 0.2242 0.4689Q0.2218 0.4444 0.2218 0.4118V0.2762Q0.2218 0.2316 0.2272 0.2028Q0.2326 0.174 0.248 0.1599Q0.2634 0.1458 0.293 0.1458Q0.3182 0.1458 0.3325 0.159Q0.3467 0.1722 0.3531 0.1936Q0.3595 0.2149 0.3595 0.2391V0.244H0.2831V0.384H0.5356V0H0.4395L0.4282 0.0644Q0.4142 0.0429 0.3933 0.0258Q0.3724 0.0087 0.3423 -0.0017Q0.3122 -0.012 0.2699 -0.012Z"],H:[.547,"M0.0436 0V0.688H0.2306V0.4281H0.3161V0.688H0.5031V0H0.3161V0.2691H0.2306V0Z"],I:[.274,"M0.0436 0V0.688H0.2306V0Z"],J:[.476,"M0.2185 -0.012Q0.1564 -0.012 0.1085 0.0082Q0.0606 0.0284 0.0337 0.074Q0.0069 0.1197 0.0069 0.1952V0.2426H0.1871V0.2042Q0.1871 0.1768 0.1934 0.1613Q0.1998 0.1458 0.2205 0.1458Q0.2421 0.1458 0.2484 0.1613Q0.2548 0.1768 0.2548 0.2042V0.688H0.4418V0.1961Q0.4418 0.1206 0.4123 0.0745Q0.3827 0.0284 0.3322 0.0082Q0.2816 -0.012 0.2185 -0.012Z"],K:[.544,"M0.0436 0V0.688H0.2306V0.4092L0.3441 0.688H0.542L0.4077 0.3871L0.547 0H0.3406L0.2805 0.223L0.2306 0.1619V0Z"],L:[.457,"M0.0436 0V0.688H0.2306V0.1599H0.4458V0Z"],M:[.733,"M0.0436 0V0.688H0.3015L0.3412 0.4451Q0.3443 0.4258 0.3487 0.3967Q0.3531 0.3676 0.358 0.3376Q0.3629 0.3075 0.3663 0.2837H0.3761Q0.3793 0.3031 0.3837 0.3313Q0.3881 0.3596 0.3925 0.3893Q0.3969 0.4191 0.4002 0.4442L0.4382 0.688H0.6895V0H0.5125V0.2033Q0.5125 0.2558 0.5144 0.3005Q0.5162 0.3453 0.5181 0.3783Q0.5199 0.4114 0.5199 0.4266H0.511Q0.5089 0.4137 0.5056 0.3961Q0.5024 0.3785 0.4995 0.3623Q0.4966 0.3461 0.4942 0.3351L0.4365 0H0.2948L0.237 0.3351Q0.2356 0.3461 0.2322 0.3623Q0.2288 0.3785 0.2261 0.3961Q0.2233 0.4137 0.2211 0.4265H0.2122Q0.2141 0.4015 0.2156 0.3639Q0.217 0.3264 0.2179 0.2844Q0.2189 0.2424 0.2189 0.2033V0Z"],N:[.551,"M0.0436 0V0.688H0.2208L0.298 0.4768Q0.3016 0.4659 0.3063 0.4541Q0.311 0.4422 0.3158 0.429Q0.3205 0.4157 0.3241 0.4019L0.3291 0.4022Q0.329 0.4212 0.329 0.4402Q0.329 0.4592 0.329 0.4768V0.688H0.5076V0H0.3295L0.2505 0.2151Q0.2433 0.2351 0.2376 0.2556Q0.2318 0.2761 0.2262 0.2956L0.2212 0.2954Q0.2213 0.2755 0.2213 0.2547Q0.2213 0.2339 0.2213 0.2151V0Z"],O:[.583,"M0.2916 -0.012Q0.2042 -0.012 0.1467 0.0244Q0.0892 0.0608 0.0604 0.1394Q0.0316 0.2181 0.0316 0.344Q0.0316 0.4701 0.0604 0.5486Q0.0892 0.6272 0.1467 0.6636Q0.2042 0.7 0.2916 0.7Q0.3792 0.7 0.4372 0.6636Q0.4951 0.6272 0.5235 0.5486Q0.5518 0.4701 0.5518 0.344Q0.5518 0.2181 0.5235 0.1394Q0.4951 0.0608 0.4372 0.0244Q0.3792 -0.012 0.2916 -0.012ZM0.2916 0.1458Q0.3142 0.1458 0.3278 0.1551Q0.3415 0.1644 0.3488 0.1813Q0.3561 0.1983 0.3588 0.2224Q0.3616 0.2466 0.3616 0.2762V0.4118Q0.3616 0.4414 0.3588 0.4651Q0.3561 0.4888 0.3488 0.5062Q0.3415 0.5236 0.3278 0.5329Q0.3142 0.5422 0.2916 0.5422Q0.2691 0.5422 0.2554 0.5329Q0.2418 0.5236 0.2345 0.5062Q0.2273 0.4888 0.2245 0.4651Q0.2218 0.4414 0.2218 0.4118V0.2762Q0.2218 0.2466 0.2245 0.2224Q0.2273 0.1983 0.2345 0.1813Q0.2418 0.1644 0.2554 0.1551Q0.2691 0.1458 0.2916 0.1458Z"],P:[.51,"M0.0436 0V0.688H0.3198Q0.3848 0.688 0.4254 0.6594Q0.466 0.6308 0.4846 0.5788Q0.5032 0.5268 0.5032 0.4569Q0.5032 0.385 0.4832 0.3307Q0.4632 0.2764 0.4222 0.2456Q0.3812 0.2148 0.3172 0.2148H0.2306V0ZM0.2306 0.3651H0.2754Q0.2987 0.3651 0.3068 0.3898Q0.315 0.4145 0.315 0.4513Q0.315 0.4762 0.3119 0.4953Q0.3089 0.5144 0.3001 0.5251Q0.2913 0.5357 0.2754 0.5357H0.2306Z"],Q:[.583,"M0.3662 -0.131 0.2941 -0.0116Q0.2927 -0.0117 0.2913 -0.0117Q0.2898 -0.0118 0.2884 -0.0118Q0.2021 -0.0118 0.1453 0.0248Q0.0885 0.0614 0.0601 0.14Q0.0316 0.2186 0.0316 0.344Q0.0316 0.4701 0.0604 0.5486Q0.0892 0.6272 0.1467 0.6636Q0.2042 0.7 0.2916 0.7Q0.3792 0.7 0.4372 0.6636Q0.4951 0.6272 0.5235 0.5486Q0.5518 0.4701 0.5518 0.344Q0.5518 0.227 0.527 0.1516Q0.5023 0.0762 0.4525 0.0361L0.5567 -0.131ZM0.2916 0.1458Q0.3142 0.1458 0.3278 0.1551Q0.3415 0.1644 0.3488 0.1813Q0.3561 0.1983 0.3588 0.2224Q0.3616 0.2466 0.3616 0.2762V0.4118Q0.3616 0.4414 0.3588 0.4651Q0.3561 0.4888 0.3488 0.5062Q0.3415 0.5236 0.3278 0.5329Q0.3142 0.5422 0.2916 0.5422Q0.2691 0.5422 0.2554 0.5329Q0.2418 0.5236 0.2345 0.5062Q0.2273 0.4888 0.2245 0.4651Q0.2218 0.4414 0.2218 0.4118V0.2762Q0.2218 0.2466 0.2245 0.2224Q0.2273 0.1983 0.2345 0.1813Q0.2418 0.1644 0.2554 0.1551Q0.2691 0.1458 0.2916 0.1458Z"],R:[.537,"M0.0436 0V0.688H0.3117Q0.3887 0.688 0.4326 0.6597Q0.4765 0.6314 0.4949 0.5832Q0.5133 0.5349 0.5133 0.4761Q0.5133 0.4208 0.5002 0.3729Q0.4871 0.3249 0.4511 0.2904L0.5333 0H0.3381L0.285 0.231H0.2306V0ZM0.2306 0.3768H0.2845Q0.3087 0.3768 0.3173 0.4018Q0.3259 0.4268 0.3259 0.459Q0.3259 0.4809 0.3219 0.4982Q0.318 0.5156 0.3093 0.5264Q0.3007 0.5373 0.2845 0.5373H0.2306Z"],S:[.496,"M0.2568 -0.012Q0.2091 -0.012 0.1677 -0.0028Q0.1264 0.0063 0.0946 0.03Q0.0629 0.0537 0.0449 0.0961Q0.0269 0.1385 0.0269 0.2057Q0.0269 0.2077 0.0269 0.2148Q0.0269 0.2218 0.0279 0.2258H0.2056Q0.2055 0.2209 0.2055 0.2157Q0.2055 0.2104 0.2055 0.2056Q0.2055 0.1792 0.2114 0.1658Q0.2174 0.1525 0.2272 0.1479Q0.2371 0.1433 0.2494 0.1433Q0.2569 0.1433 0.2628 0.1452Q0.2687 0.147 0.2736 0.1508Q0.2785 0.1547 0.2818 0.1606Q0.2852 0.1665 0.2867 0.1745Q0.2882 0.1826 0.2882 0.192Q0.2882 0.211 0.2775 0.2238Q0.2667 0.2366 0.2489 0.2464Q0.2311 0.2562 0.2085 0.2654Q0.186 0.2746 0.1617 0.2855Q0.1375 0.2963 0.1149 0.3118Q0.0923 0.3272 0.0745 0.3503Q0.0567 0.3733 0.0459 0.4057Q0.0352 0.4381 0.0352 0.4827Q0.0352 0.5427 0.0531 0.5842Q0.0709 0.6258 0.1023 0.6513Q0.1337 0.6769 0.1731 0.6889Q0.2125 0.7009 0.2556 0.7009Q0.2988 0.7009 0.3368 0.6906Q0.3747 0.6804 0.4033 0.6579Q0.4319 0.6355 0.4483 0.5982Q0.4647 0.5609 0.4648 0.5068V0.4796H0.2891V0.4907Q0.2891 0.5078 0.2868 0.5198Q0.2845 0.5318 0.278 0.5382Q0.2715 0.5446 0.2574 0.5446Q0.2453 0.5446 0.2377 0.5395Q0.2302 0.5344 0.2274 0.5257Q0.2245 0.517 0.2245 0.505Q0.2245 0.4842 0.2353 0.4695Q0.246 0.4548 0.2643 0.4446Q0.2825 0.4344 0.3051 0.4251Q0.3277 0.4159 0.3515 0.4052Q0.3753 0.3944 0.3978 0.3795Q0.4204 0.3646 0.4387 0.3426Q0.457 0.3205 0.4677 0.2893Q0.4784 0.2581 0.4784 0.2146Q0.4784 0.1385 0.4515 0.0882Q0.4245 0.0379 0.3752 0.0129Q0.326 -0.012 0.2568 -0.012Z"],T:[.501,"M0.1577 0V0.5281H0.0158V0.688H0.4847V0.5281H0.3447V0Z"],U:[.538,"M0.2694 -0.012Q0.1981 -0.012 0.1462 0.0116Q0.0943 0.0351 0.0667 0.0893Q0.0391 0.1435 0.0391 0.2349V0.688H0.2261V0.2263Q0.2261 0.1892 0.2337 0.1671Q0.2414 0.1449 0.2675 0.1449Q0.2945 0.1449 0.3031 0.1671Q0.3116 0.1892 0.3116 0.2263V0.688H0.4986V0.2349Q0.4986 0.1435 0.4711 0.0893Q0.4436 0.0351 0.3926 0.0116Q0.3416 -0.012 0.2694 -0.012Z"],V:[.52,"M0.1322 0 0.0018 0.688H0.1993L0.2442 0.3405Q0.2464 0.323 0.249 0.298Q0.2515 0.273 0.2542 0.2481Q0.2568 0.2233 0.2584 0.2038H0.2673Q0.2697 0.2231 0.2719 0.2478Q0.2741 0.2726 0.2766 0.2976Q0.2792 0.3227 0.2814 0.3405L0.3264 0.688H0.5184L0.3882 0Z"],W:[.758,"M0.115 0 0.0023 0.688H0.1947L0.2198 0.3761Q0.2209 0.3681 0.2222 0.3498Q0.2234 0.3315 0.2251 0.3098Q0.2269 0.2881 0.2281 0.2694H0.2366Q0.2377 0.2828 0.2393 0.2985Q0.2409 0.3141 0.2425 0.3293Q0.2441 0.3446 0.2453 0.3571Q0.2464 0.3697 0.2466 0.3761L0.286 0.688H0.487L0.5195 0.3761Q0.5206 0.3661 0.5223 0.3473Q0.5241 0.3285 0.5258 0.3073Q0.5276 0.2862 0.5288 0.2694H0.5373Q0.5375 0.2812 0.5386 0.2963Q0.5398 0.3115 0.5405 0.3263Q0.5411 0.3411 0.5423 0.3541Q0.5434 0.367 0.5445 0.3761L0.5764 0.688H0.7552L0.6425 0H0.4326L0.3933 0.3148Q0.3922 0.3287 0.3904 0.348Q0.3886 0.3673 0.3869 0.3871Q0.3851 0.4069 0.3839 0.4217H0.3754Q0.3742 0.4052 0.3721 0.3841Q0.3699 0.3631 0.3677 0.3442Q0.3655 0.3254 0.3643 0.3148L0.3249 0Z"],X:[.529,"M-0.0067 0 0.1417 0.3631 0.0101 0.688H0.2118L0.2684 0.5057H0.2724L0.3291 0.688H0.5206L0.3897 0.363L0.5364 0H0.3337L0.2622 0.2203H0.2582L0.1858 0Z"],Y:[.512,"M0.1628 0V0.2625L-0.0118 0.688H0.1841L0.2552 0.4581H0.261L0.3366 0.688H0.5213L0.3498 0.2625V0Z"],Z:[.501,"M0.0159 0V0.071L0.2338 0.5293H0.0328V0.688H0.479V0.617L0.2611 0.1587H0.4843V0Z"],"0":[.467,"M0.232 -0.012Q0.1667 -0.012 0.1267 0.0122Q0.0867 0.0363 0.0653 0.0824Q0.0439 0.1285 0.0362 0.1945Q0.0285 0.2604 0.0285 0.344Q0.0285 0.4276 0.0367 0.4935Q0.0448 0.5595 0.0671 0.6056Q0.0894 0.6517 0.1303 0.6758Q0.1712 0.7 0.2365 0.7Q0.3019 0.7 0.3418 0.6758Q0.3818 0.6517 0.4027 0.6056Q0.4235 0.5595 0.4313 0.4935Q0.439 0.4276 0.439 0.344Q0.439 0.2604 0.4308 0.1945Q0.4226 0.1285 0.4004 0.0824Q0.3782 0.0363 0.3378 0.0122Q0.2974 -0.012 0.232 -0.012ZM0.2338 0.1212Q0.25 0.1212 0.2585 0.1334Q0.267 0.1456 0.2701 0.1764Q0.2733 0.2073 0.2733 0.2619V0.4271Q0.2733 0.4827 0.2701 0.5126Q0.267 0.5425 0.2585 0.5547Q0.25 0.5668 0.2338 0.5668Q0.2185 0.5668 0.2096 0.5547Q0.2006 0.5425 0.1974 0.5126Q0.1942 0.4827 0.1942 0.4271V0.2619Q0.1942 0.2073 0.1974 0.1764Q0.2006 0.1456 0.2096 0.1334Q0.2185 0.1212 0.2338 0.1212Z"],"1":[.402,"M0.0298 0V0.1361H0.1284V0.4659H0.0298V0.5811Q0.0625 0.584 0.0999 0.6Q0.1373 0.616 0.1736 0.64Q0.2098 0.664 0.2363 0.689H0.2954V0.1361H0.3932V0Z"],"2":[.452,"M0.0275 0V0.048Q0.0275 0.0909 0.0388 0.1275Q0.0501 0.1641 0.069 0.1967Q0.0878 0.2293 0.111 0.2585Q0.1341 0.2876 0.157 0.3148Q0.1863 0.3493 0.2083 0.3783Q0.2303 0.4074 0.2434 0.4374Q0.2564 0.4674 0.2564 0.5039Q0.2564 0.522 0.2537 0.5358Q0.251 0.5496 0.2441 0.5579Q0.2372 0.5662 0.2223 0.5662Q0.2092 0.5662 0.2011 0.5577Q0.1931 0.5493 0.1892 0.5318Q0.1853 0.5144 0.1853 0.4865V0.445H0.0314Q0.0304 0.4528 0.03 0.4641Q0.0295 0.4754 0.0295 0.4831Q0.0295 0.5496 0.0522 0.5981Q0.0748 0.6465 0.1202 0.6732Q0.1656 0.7 0.2351 0.7Q0.2782 0.7 0.3124 0.6877Q0.3466 0.6755 0.3713 0.6511Q0.396 0.6267 0.4091 0.591Q0.4222 0.5552 0.4222 0.5091Q0.4222 0.464 0.4133 0.4274Q0.4043 0.3909 0.3876 0.3593Q0.371 0.3278 0.3462 0.2969Q0.3214 0.266 0.2896 0.2314Q0.2736 0.2154 0.2604 0.2Q0.2472 0.1846 0.2366 0.1697Q0.2261 0.1549 0.2178 0.1395H0.4275V0Z"],"3":[.464,"M0.2232 -0.012Q0.1527 -0.012 0.1078 0.0128Q0.0629 0.0375 0.0417 0.0821Q0.0205 0.1266 0.0205 0.1851V0.2052H0.1813V0.1889Q0.1813 0.1602 0.1903 0.1413Q0.1992 0.1223 0.2245 0.1223Q0.2512 0.1223 0.2598 0.1438Q0.2685 0.1654 0.2685 0.2107Q0.2685 0.2348 0.2644 0.2508Q0.2603 0.2667 0.251 0.2752Q0.2418 0.2836 0.2263 0.2836H0.1765V0.412H0.2201Q0.2347 0.412 0.2422 0.4213Q0.2496 0.4307 0.2524 0.4498Q0.2552 0.4689 0.2552 0.4992Q0.2552 0.5202 0.2528 0.5351Q0.2504 0.5499 0.2435 0.5583Q0.2365 0.5666 0.2227 0.5666Q0.2093 0.5666 0.2017 0.5589Q0.1942 0.5512 0.1911 0.5379Q0.1881 0.5247 0.1881 0.5077V0.4959H0.0354V0.5147Q0.0354 0.5685 0.058 0.6105Q0.0806 0.6526 0.1246 0.6763Q0.1687 0.7 0.2343 0.7Q0.297 0.7 0.3395 0.6763Q0.382 0.6526 0.4031 0.6114Q0.4243 0.5703 0.4243 0.5157Q0.4243 0.4727 0.4127 0.4422Q0.4011 0.4116 0.3844 0.3923Q0.3677 0.3729 0.3502 0.3628V0.357Q0.3884 0.339 0.4132 0.3003Q0.438 0.2616 0.438 0.1968Q0.4378 0.1365 0.4152 0.0892Q0.3927 0.042 0.3453 0.015Q0.298 -0.012 0.2232 -0.012Z"],"4":[.459,"M0.2292 0V0.1374H0.0114V0.2748Q0.0345 0.3228 0.0548 0.3883Q0.0751 0.4538 0.0911 0.533Q0.1071 0.6122 0.1148 0.7H0.2848Q0.2808 0.667 0.2696 0.6232Q0.2583 0.5794 0.242 0.5302Q0.2257 0.4809 0.2067 0.4332Q0.1877 0.3855 0.1678 0.3436Q0.1478 0.3018 0.1287 0.2728H0.2292V0.3415Q0.2386 0.3613 0.2518 0.3931Q0.2651 0.4249 0.2793 0.4637Q0.2935 0.5025 0.306 0.5426Q0.3184 0.5826 0.3252 0.617H0.3941V0.2728H0.4481V0.1374H0.3941V0Z"],"5":[.461,"M0.2347 -0.012Q0.1669 -0.012 0.1196 0.0126Q0.0722 0.0372 0.0476 0.0874Q0.0229 0.1377 0.0229 0.2148H0.1837Q0.1837 0.1897 0.1872 0.1686Q0.1907 0.1475 0.2004 0.1345Q0.2101 0.1215 0.2281 0.1215Q0.2461 0.1215 0.2552 0.1359Q0.2644 0.1503 0.2679 0.1742Q0.2714 0.1981 0.2714 0.228Q0.2714 0.258 0.2684 0.281Q0.2653 0.304 0.2566 0.3175Q0.2478 0.331 0.2299 0.331Q0.2157 0.331 0.207 0.3223Q0.1983 0.3137 0.1942 0.3022Q0.1901 0.2907 0.1876 0.2819L0.0475 0.303L0.0676 0.688H0.4013V0.5484H0.2014L0.1943 0.4292Q0.2023 0.4355 0.2144 0.4424Q0.2266 0.4494 0.2426 0.4542Q0.2586 0.459 0.2786 0.459Q0.3311 0.459 0.3662 0.435Q0.4014 0.4111 0.4192 0.3594Q0.4371 0.3078 0.4371 0.225Q0.4371 0.1537 0.4125 0.1002Q0.3878 0.0466 0.3427 0.0173Q0.2976 -0.012 0.2347 -0.012Z"],"6":[.468,"M0.2379 -0.012Q0.1853 -0.012 0.1458 0.0049Q0.1064 0.0218 0.0806 0.0611Q0.0547 0.1004 0.0416 0.1657Q0.0285 0.2311 0.0285 0.327Q0.0285 0.4342 0.0421 0.5061Q0.0556 0.5779 0.0823 0.6207Q0.1091 0.6634 0.1485 0.6817Q0.1879 0.7 0.2406 0.7Q0.2975 0.7 0.3393 0.6771Q0.3812 0.6542 0.4041 0.6031Q0.427 0.5521 0.427 0.468H0.2758Q0.2758 0.5055 0.272 0.527Q0.2681 0.5485 0.2591 0.5576Q0.2502 0.5668 0.2364 0.5668Q0.2188 0.5668 0.2093 0.551Q0.1998 0.5353 0.1968 0.4967Q0.1937 0.4581 0.1937 0.3888Q0.2031 0.4042 0.2183 0.4152Q0.2335 0.4262 0.2528 0.4326Q0.2721 0.439 0.2913 0.439Q0.3378 0.439 0.3718 0.4172Q0.4058 0.3955 0.4245 0.3498Q0.4431 0.3042 0.4431 0.2325Q0.4431 0.1438 0.4178 0.0899Q0.3926 0.0359 0.3468 0.012Q0.301 -0.012 0.2379 -0.012ZM0.2379 0.1212Q0.2556 0.1212 0.2655 0.1309Q0.2754 0.1405 0.2793 0.162Q0.2832 0.1835 0.2832 0.2199Q0.2832 0.2519 0.2793 0.2717Q0.2754 0.2914 0.266 0.3007Q0.2566 0.3101 0.2389 0.3101Q0.2213 0.3101 0.2114 0.3008Q0.2015 0.2915 0.1976 0.2723Q0.1937 0.253 0.1937 0.2219Q0.1937 0.1846 0.1971 0.1626Q0.2005 0.1406 0.2104 0.1309Q0.2203 0.1212 0.2379 0.1212Z"],"7":[.425,"M0.0748 0Q0.0748 0.0799 0.0868 0.1548Q0.0987 0.2296 0.1206 0.2991Q0.1425 0.3686 0.1713 0.4309Q0.2001 0.4932 0.2327 0.5482H0.0092V0.688H0.4156V0.597Q0.3893 0.55 0.364 0.5005Q0.3387 0.451 0.3171 0.3985Q0.2955 0.346 0.2796 0.291Q0.2637 0.236 0.2548 0.178Q0.2458 0.12 0.2458 0.059V0Z"],"8":[.457,"M0.2282 -0.012Q0.1634 -0.012 0.1162 0.0101Q0.0691 0.0322 0.0438 0.0772Q0.0186 0.1222 0.0186 0.1899Q0.0186 0.2519 0.0424 0.2914Q0.0661 0.3308 0.1017 0.349Q0.0633 0.3774 0.0454 0.417Q0.0275 0.4567 0.0275 0.4997Q0.0275 0.5684 0.0536 0.6129Q0.0797 0.6575 0.1255 0.6787Q0.1712 0.7 0.2282 0.7Q0.2861 0.7 0.3315 0.6787Q0.3768 0.6575 0.403 0.6129Q0.4291 0.5684 0.4291 0.4997Q0.4291 0.4565 0.4116 0.4168Q0.3941 0.3772 0.355 0.349Q0.3906 0.3308 0.4144 0.2914Q0.4381 0.2519 0.4381 0.1899Q0.4381 0.1222 0.4128 0.0772Q0.3875 0.0322 0.3403 0.0101Q0.2931 -0.012 0.2282 -0.012ZM0.2282 0.1194Q0.2549 0.1194 0.2622 0.1427Q0.2695 0.1659 0.2695 0.2059Q0.2695 0.2469 0.2621 0.2683Q0.2546 0.2897 0.2282 0.2897Q0.2019 0.2897 0.1946 0.2683Q0.1872 0.2469 0.1872 0.2059Q0.1872 0.1659 0.1944 0.1427Q0.2016 0.1194 0.2282 0.1194ZM0.2282 0.4113Q0.2528 0.4113 0.2603 0.4306Q0.2677 0.4499 0.2677 0.4899Q0.2677 0.5309 0.2604 0.5497Q0.2531 0.5686 0.2282 0.5686Q0.2034 0.5686 0.1962 0.5497Q0.189 0.5309 0.189 0.4899Q0.189 0.4499 0.1964 0.4306Q0.2037 0.4113 0.2282 0.4113Z"],"9":[.468,"M0.2269 -0.012Q0.1709 -0.012 0.1286 0.0109Q0.0863 0.0338 0.0634 0.0849Q0.0405 0.1359 0.0405 0.22H0.1916Q0.1916 0.1835 0.196 0.1615Q0.2003 0.1395 0.2088 0.1304Q0.2174 0.1212 0.2311 0.1212Q0.2497 0.1212 0.2587 0.137Q0.2676 0.1528 0.2707 0.1914Q0.2738 0.2299 0.2738 0.2992Q0.2654 0.2848 0.2497 0.2733Q0.234 0.2618 0.2148 0.2554Q0.1955 0.249 0.1762 0.249Q0.1306 0.249 0.0961 0.2708Q0.0616 0.2925 0.043 0.3387Q0.0244 0.3848 0.0244 0.4555Q0.0244 0.5451 0.0496 0.5986Q0.0749 0.6521 0.1212 0.676Q0.1674 0.7 0.2296 0.7Q0.2822 0.7 0.3217 0.6831Q0.3611 0.6662 0.3869 0.6269Q0.4127 0.5876 0.4259 0.5227Q0.439 0.4578 0.439 0.361Q0.439 0.2538 0.4254 0.1819Q0.4118 0.1101 0.3851 0.0673Q0.3584 0.0246 0.319 0.0063Q0.2795 -0.012 0.2269 -0.012ZM0.2285 0.3779Q0.2471 0.3779 0.2565 0.3872Q0.266 0.3964 0.2699 0.4156Q0.2738 0.4349 0.2738 0.4659Q0.2738 0.5033 0.2703 0.5253Q0.2669 0.5473 0.2575 0.557Q0.2481 0.5668 0.2295 0.5668Q0.2119 0.5668 0.202 0.5571Q0.1921 0.5474 0.1882 0.5259Q0.1843 0.5044 0.1843 0.4679Q0.1843 0.436 0.1881 0.4162Q0.1919 0.3965 0.2014 0.3872Q0.2109 0.3779 0.2285 0.3779Z"],".":[.234,"M0.0422 0V0.1811H0.1916V0Z"],",":[.234,"M0.0431 -0.192V-0.107Q0.0592 -0.105 0.0737 -0.0905Q0.0883 -0.076 0.0975 -0.052Q0.1067 -0.028 0.1067 0H0.0431V0.1811H0.1925V0.023Q0.1925 -0.045 0.1715 -0.091Q0.1505 -0.137 0.1167 -0.162Q0.083 -0.187 0.0431 -0.192Z"],"!":[.273,"M0.0871 0.2388 0.0425 0.688H0.2306L0.1843 0.2388ZM0.0626 0V0.1796H0.2105V0Z"],"?":[.444,"M0.1596 0.2388V0.2888Q0.1596 0.3086 0.1659 0.326Q0.1723 0.3433 0.1823 0.3597Q0.1924 0.376 0.204 0.3923Q0.2156 0.4087 0.2257 0.4255Q0.2357 0.4424 0.2421 0.4617Q0.2484 0.4809 0.2484 0.5027Q0.2484 0.5203 0.2462 0.5328Q0.244 0.5453 0.24 0.5531Q0.2361 0.5608 0.2304 0.5641Q0.2248 0.5674 0.2169 0.5674Q0.2066 0.5674 0.1998 0.5613Q0.193 0.5552 0.1891 0.5436Q0.1852 0.5321 0.1839 0.5153Q0.1827 0.4985 0.1827 0.478Q0.1827 0.471 0.1827 0.4645Q0.1827 0.458 0.1828 0.451H0.0239Q0.0229 0.4592 0.0223 0.4691Q0.0218 0.479 0.0218 0.489Q0.0218 0.528 0.0299 0.561Q0.0379 0.594 0.0548 0.6195Q0.0717 0.645 0.0959 0.663Q0.1201 0.681 0.1526 0.6905Q0.1852 0.7 0.2259 0.7Q0.2594 0.7 0.289 0.6918Q0.3187 0.6837 0.343 0.668Q0.3674 0.6523 0.3849 0.6295Q0.4024 0.6067 0.4117 0.5784Q0.4211 0.55 0.4211 0.5157Q0.4211 0.4781 0.4121 0.4485Q0.4032 0.4188 0.3891 0.3956Q0.375 0.3724 0.3588 0.3536Q0.3427 0.3349 0.3286 0.3191Q0.3144 0.3033 0.3055 0.289Q0.2966 0.2746 0.2966 0.2598V0.2388ZM0.1538 0V0.1796H0.3017V0Z"],"&":[.6,"M0.2628 -0.012Q0.1785 -0.012 0.1252 0.0154Q0.0719 0.0429 0.0466 0.0893Q0.0213 0.1358 0.0213 0.192Q0.0213 0.253 0.0488 0.296Q0.0764 0.339 0.1234 0.357V0.361Q0.0859 0.377 0.0605 0.4155Q0.0351 0.454 0.0351 0.503Q0.0351 0.556 0.0612 0.601Q0.0874 0.646 0.1396 0.673Q0.1919 0.7 0.2703 0.7Q0.344 0.7 0.3956 0.6758Q0.4473 0.6517 0.4747 0.6096Q0.5021 0.5676 0.5021 0.512V0.487H0.3519L0.3518 0.4992Q0.3517 0.5225 0.3433 0.5373Q0.335 0.5521 0.3198 0.5591Q0.3045 0.5662 0.2818 0.5662Q0.2611 0.5662 0.2468 0.5605Q0.2325 0.5548 0.2232 0.5442Q0.2139 0.5335 0.2095 0.519Q0.2051 0.5044 0.2051 0.4875Q0.2051 0.4664 0.211 0.4493Q0.217 0.4322 0.2308 0.4221Q0.2446 0.412 0.268 0.412H0.3013V0.289H0.2585Q0.2395 0.289 0.224 0.281Q0.2084 0.273 0.1994 0.2544Q0.1903 0.2357 0.1903 0.2045Q0.1903 0.1795 0.1994 0.1608Q0.2085 0.1422 0.2266 0.132Q0.2447 0.1218 0.2708 0.1218Q0.2994 0.1218 0.3171 0.1316Q0.3348 0.1414 0.3434 0.161Q0.3519 0.1806 0.3519 0.2091V0.412H0.5999V0.289H0.5041V0.222Q0.5041 0.1492 0.4805 0.0967Q0.4568 0.0441 0.404 0.0161Q0.3512 -0.012 0.2628 -0.012Z"],"\xB0":[.4,"M0.1995 0.4Q0.1587 0.4 0.1248 0.42Q0.091 0.44 0.071 0.4745Q0.051 0.509 0.05 0.55Q0.05 0.591 0.07 0.625Q0.09 0.659 0.1245 0.6795Q0.159 0.7 0.1997 0.7Q0.2415 0.7 0.2752 0.6795Q0.309 0.659 0.3295 0.6252Q0.35 0.5915 0.35 0.5497Q0.35 0.509 0.3295 0.4745Q0.309 0.44 0.2752 0.42Q0.2413 0.4 0.1995 0.4ZM0.1989 0.487Q0.225 0.487 0.243 0.5053Q0.261 0.5237 0.261 0.5489Q0.261 0.575 0.2425 0.593Q0.224 0.611 0.198 0.611Q0.174 0.611 0.1555 0.5931Q0.137 0.5752 0.137 0.5492Q0.137 0.524 0.1553 0.5055Q0.1737 0.487 0.1989 0.487Z"],"%":[.769,"M0.1895 0 0.4832 0.6879H0.5779L0.2853 0ZM0.1795 0.342Q0.1306 0.342 0.1 0.3623Q0.0693 0.3825 0.0552 0.4221Q0.0412 0.4616 0.0412 0.52Q0.0412 0.5785 0.0552 0.6185Q0.0693 0.6586 0.1 0.6793Q0.1306 0.7 0.1795 0.7Q0.2284 0.7 0.2586 0.6793Q0.2888 0.6586 0.3029 0.6185Q0.3169 0.5785 0.3169 0.52Q0.3169 0.4616 0.3029 0.4221Q0.2888 0.3825 0.2586 0.3623Q0.2284 0.342 0.1795 0.342ZM0.1795 0.418Q0.2036 0.418 0.2099 0.4381Q0.2162 0.4582 0.2162 0.4871V0.5549Q0.2162 0.5745 0.2138 0.59Q0.2114 0.6055 0.2038 0.6147Q0.1962 0.624 0.1795 0.624Q0.1556 0.624 0.1487 0.6044Q0.1419 0.5848 0.1419 0.5549V0.4871Q0.1419 0.4582 0.1487 0.4381Q0.1556 0.418 0.1795 0.418ZM0.5907 -0.012Q0.5418 -0.012 0.5112 0.0083Q0.4805 0.0285 0.4665 0.0681Q0.4524 0.1076 0.4524 0.166Q0.4524 0.2245 0.4665 0.2645Q0.4805 0.3046 0.5112 0.3253Q0.5418 0.346 0.5907 0.346Q0.6396 0.346 0.6698 0.3253Q0.7001 0.3046 0.7141 0.2645Q0.7281 0.2245 0.7281 0.166Q0.7281 0.1076 0.7141 0.0681Q0.7001 0.0285 0.6698 0.0083Q0.6396 -0.012 0.5907 -0.012ZM0.5907 0.064Q0.6148 0.064 0.6211 0.0841Q0.6274 0.1042 0.6274 0.1331V0.2009Q0.6274 0.2205 0.625 0.236Q0.6226 0.2515 0.615 0.2607Q0.6074 0.27 0.5907 0.27Q0.5668 0.27 0.56 0.2504Q0.5531 0.2308 0.5531 0.2009V0.1331Q0.5531 0.1042 0.56 0.0841Q0.5668 0.064 0.5907 0.064Z"],"-":[.25,"M0.0311 0.2049V0.3451H0.2187V0.2049Z"],"+":[.542,"M0.2049 0.0179V0.198H0.0427V0.33H0.2049V0.5101H0.3369V0.33H0.4992V0.198H0.3369V0.0179Z"],"/":[.281,"M0 -0.048 0.1599 0.736H0.2809L0.1219 -0.048Z"]},cap:.686};var Wp=26,Xp=100,jr=12,qu="varying vec2 vUv;void main(){vUv=position.xy*.5+.5;gl_Position=vec4(position.xy,0.,1.);}",J3=i=>new ce(i),j3=`
precision highp float;varying vec2 vUv;
uniform vec3 a[4],b[4],c[4];uniform float la,lb,lc,wipe,t,asp,dim;uniform vec3 ring;uniform vec2 ptr;
vec3 liquid(vec2 p,vec3 k[4],float l){
  vec2 q=p*vec2(asp,1.)*1.15;q+=(ptr-.5)*.12;
  q+=.42*vec2(sin(q.y*2.1+t*.16),cos(q.x*1.7-t*.13));
  q+=.26*vec2(sin(q.y*3.3-t*.21+1.7),cos(q.x*3.1+t*.17+.6));
  q+=.12*vec2(sin(q.y*6.1+t*.3),cos(q.x*5.7-t*.26));
  float m=.5+.5*sin(q.x*1.9+q.y*2.6),n=.5+.5*sin(q.x*2.7-q.y*1.5+2.2),o=.5+.5*sin(q.y*3.7+q.x*.8+4.);
  vec3 r=mix(k[0],k[1],smoothstep(.12,.88,m));r=mix(r,k[2],smoothstep(.5,1.,n)*.6);float z=smoothstep(.55,.95,o)*smoothstep(.15,.7,1.-m);r=mix(r,k[2],smoothstep(0.,.5,z));r=mix(r,k[3],smoothstep(.38,1.,z));
  float ridge=pow(1.-abs(2.*m-1.),7.)*.10+pow(1.-abs(2.*n-1.),9.)*.08;
  return mix(k[0],r*(1.+ridge*2.6)+ridge*.12,l);
}
void main(){
  vec3 col=liquid(vUv,a,la)*dim;
  // a slap throws a new colour out in a ring
  if(ring.z>0.){float d=length((vUv-ring.xy)*vec2(asp,1.));float an=atan(vUv.y-ring.y,(vUv.x-ring.x)*asp);
    d+=.03*sin(an*9.+t*3.)*smoothstep(0.,.5,ring.z)+.02*sin(an*17.);col=mix(col,liquid(vUv,c,lc),1.-smoothstep(-.002,.002,d-ring.z));}
  // the next floor rises like a liquid
  float edge=wipe*1.24-.12+.045*sin(vUv.x*7.+t*1.1)*sin(wipe*3.1416)+.03*sin(vUv.x*15.-t*1.6)*sin(wipe*3.1416);
  float w=1.-smoothstep(-.0012,.0012,vUv.y-edge);if(wipe<=0.)w=0.;
  if(w>0.)col=mix(col,liquid(vUv,b,lb),w);
  gl_FragColor=vec4(col,1.);
}`,t_=`
precision highp float;varying vec2 vUv;uniform sampler2D src;uniform vec2 res;uniform float t,dpr;
uniform vec4 g[${jr}],h[${jr}];uniform int n;uniform vec4 shock;
float box(vec2 p,vec2 b,float r){vec2 q=abs(p)-b+r;return min(max(q.x,q.y),0.)+length(max(q,0.))-r;}
float smin(float a,float b,float k){float x=max(k-abs(a-b),0.)/k;return min(a,b)-x*x*k*.25;}
float field(vec2 p){float d=1e5;for(int i=0;i<${jr};i++){if(i>=n)break;d=smin(d,box(p-g[i].xy,g[i].zw,h[i].x),34.*dpr);}return d;}
vec3 tone(vec3 c){c=max(c,0.);c=mix(c,.78+.22*tanh((c-.78)/.22),step(.78,c));return mix(c*12.92,1.055*pow(c,vec3(1./2.4))-.055,step(.0031308,c));}
float hash(vec2 p){return fract(sin(dot(p,vec2(12.9898,78.233)))*43758.5453);}
void main(){
  vec2 p=vUv*res;vec2 uv=vUv;
  if(shock.z>0.){vec2 q=(vUv-shock.xy)*vec2(res.x/res.y,1.);float d=length(q),r=shock.z*1.7,w=exp(-pow((d-r)*9.,2.))*shock.w*(1.-shock.z);uv-=normalize(q+1e-5)*w*vec2(res.y/res.x,1.)*.11;}
  float d=field(p);vec3 col;
  if(d>42.*dpr||n==0){col=textureLod(src,uv,0.).rgb;}
  else{
    float e=1.5*dpr;vec2 nr=vec2(field(p+vec2(e,0.))-field(p-vec2(e,0.)),field(p+vec2(0.,e))-field(p-vec2(0.,e)));nr/=max(length(nr),1e-4);
    // which shape are we in: its tint, its frost, its lens
    vec3 look=vec3(0.);float sum=0.;float bev=22.*dpr;vec2 c0=p;float bw=0.;
    for(int i=0;i<${jr};i++){if(i>=n)break;float di=box(p-g[i].xy,g[i].zw,h[i].x);float w=exp(-max(di,0.)/(9.*dpr)-(di<0.?0.:.0));look+=h[i].yzw*w;sum+=w;if(w>bw){bw=w;c0=g[i].xy;bev=clamp(min(g[i].z,g[i].w)*.62,9.*dpr,34.*dpr);}}
    look/=max(sum,1e-4);
    float a=1.-smoothstep(-.75*dpr,.75*dpr,d);
    vec3 under=textureLod(src,uv,0.).rgb;
    float sh=exp(-max(d,0.)/(13.*dpr))*.20*smoothstep(-1.,1.,p.y>0.?1.:0.);
    under*=1.-sh*(1.-a);
    float k=clamp(1.+d/bev,0.,1.);float lens=1.-sqrt(max(1.-k*k,0.));
    float zoom=look.z;vec2 mag=(c0-p)*zoom*(1.-k*k)*.32;
    vec2 off=-nr*lens*bev*1.55+mag;float lod=look.y;
    vec3 gl;gl.r=textureLod(src,uv+off*1.10/res,lod).r;gl.g=textureLod(src,uv+off/res,lod).g;gl.b=textureLod(src,uv+off*.90/res,lod).b;
    // tint: above zero milky, below zero smoky
    float ti=look.x;gl=ti>0.?mix(gl,vec3(1.),ti):mix(gl,vec3(.012,.013,.015),-ti);
    float up=dot(nr,normalize(vec2(-.45,.9)));
    float line=smoothstep(-2.6*dpr,-.6*dpr,d)*(1.-smoothstep(-.6*dpr,.6*dpr,d));
    gl+=line*(pow(max(up,0.),1.6)*.85+pow(max(-up,0.),3.)*.5+.10);
    gl+=pow(k,5.)*max(up,0.)*.16;gl*=1.-pow(k,4.)*max(-up,0.)*.10;
    col=mix(under,gl,a);
  }
  col=tone(col);col+=(hash(floor(p/max(dpr*.75,1.))+floor(t*24.)*.37)-.5)*.042;gl_FragColor=vec4(col,1.);
}`,e_="varying vec3 vN,vP;varying vec4 vC;void main(){vN=normalize(normalMatrix*normal);vec4 m=modelViewMatrix*vec4(position,1.);vP=position;vC=projectionMatrix*m;gl_Position=vC;}",n_=`
precision highp float;varying vec3 vN,vP;varying vec4 vC;uniform sampler2D src;uniform float t,seed,press;uniform vec2 res;
void main(){
  vec3 n=normalize(vN);vec2 uv=vC.xy/vC.w*.5+.5;
  // the face is not quite flat: poured, not cut
  vec2 q=vP.xy*5.+seed*3.7;vec2 wv=vec2(sin(q.y*1.6+t*.5)+.6*sin(q.x*2.3-t*.4),cos(q.x*1.5-t*.45)+.6*cos(q.y*2.1+t*.35));
  vec3 m=normalize(n+vec3(wv*.10*n.z*n.z,0.));
  float f=pow(1.-clamp(n.z,0.,1.),2.2);
  vec2 off=m.xy*(.075+.05*press)*vec2(res.y/res.x,1.)*-1.;float lod=.6+f*2.2;
  vec3 c;c.r=textureLod(src,uv+off*1.22,lod).r;c.g=textureLod(src,uv+off,lod).g;c.b=textureLod(src,uv+off*.78,lod).b;
  c=mix(c,vec3(1.,.985,.96),.30+.12*press);
  // a bright room above and behind, a dark floor under
  vec3 r=reflect(vec3(0.,0.,-1.),m);float sky=smoothstep(.05,.95,r.y);float strip=smoothstep(.55,.62,r.y)*(1.-smoothstep(.80,.88,r.y));
  c+=vec3(1.,.985,.96)*(strip*.9+sky*.18)*(.25+f);c+=vec3(1.)*pow(max(dot(m,normalize(vec3(-.5,.72,.5))),0.),46.)*1.25;c+=vec3(1.,.86,.7)*pow(max(dot(m,normalize(vec3(.7,-.5,.5))),0.),24.)*.32;
  c*=1.-f*.55*smoothstep(.25,-.7,r.y);
  gl_FragColor=vec4(min(c,vec3(1.25)),1.);
}`,qp=Xu,Us="g",i_={},s_={},Yp=i=>i_[Us+i]??=(()=>{let t=qp[Us][i]?.[1];if(!t)return[];let e=[];for(let n of new ul().parse(`<svg xmlns="http://www.w3.org/2000/svg"><path d="${t}"/></svg>`).paths)e.push(...ul.createShapes(n));return e})(),Zu=i=>s_[Us+i]??=new Kn(Yp(i),14),Ns=i=>i===" "?.24:qp[Us][i]?.[0]??.5,r_=-.035,ur=Xu.cap,Wi=(i,t,e,n,s=190,r=15)=>{i.v[t]+=((e-i[t])*s-i.v[t]*r)*n,i[t]+=i.v[t]*n},fl={x:0,y:0,r:0,sx:1,sy:1},D0=class{constructor(t,e="#fff"){this.stage=t,this.root=new on,this.mat=new ln({color:e,depthTest:!1,depthWrite:!1,side:li}),this.letters=[],this.text=null,this.state="off",this.shift=0,this.opt={},this.order=-500,t.words.add(this.root),this.root.visible=!1,t.wordList.push(this)}set(t,e=this.opt){this.opt={w:.94,h:.5,x:0,y:0,...e},this.text=t,this.root.clear(),this.letters=[];for(let n of t){if(n===" "){this.letters.push({gap:!0,ch:n});continue}let s=new Yt(Zu(n),this.mat);s.renderOrder=this.order,s.frustumCulled=!1,this.root.add(s),this.letters.push({ch:n,m:s,x:0,y:0,r:0,sx:1,sy:1,v:{x:0,y:0,r:0,sx:0,sy:0},to:{...fl},wait:0,press:0})}return this.layout(),this}layout(){if(!this.letters.length)return;let{asp:t}=this.stage,e=this.opt,n=0;this.letters.forEach((o,a)=>{o.ax=n,n+=Ns(o.ch)+(a<this.letters.length-1?r_:0)}),this.em=Math.min(e.w/n,e.h/t/ur),this.width=n*this.em;let s=(e.x||0)-this.width/2,r=(e.y||0)/t-ur*this.em/2;for(let o of this.letters)o.gap||(o.bx=s+(o.ax+Ns(o.ch)/2)*this.em,o.by=r)}color(t){return this.mat.color.set(t),this}enter(t="rise",e=.045){this.state="on",this.root.visible=!0;let n=1/this.stage.asp;return this.letters.filter(s=>!s.gap).forEach((s,r,o)=>{let a={...fl},l=Math.random()-.5,c=r-(o.length-1)/2;t==="rise"&&(a.y=-n*1.1,a.r=l*.8),t==="drop"&&(a.y=n*1.2,a.r=l*1.4),t==="squash"&&(a.sy=0,a.sx=1.5),t==="slam"&&(a.x=c<0?-1.2:1.2,a.sx=1.6),t==="wide"&&(a.sx=0),(t==="fromRight"||t==="fromLeft")&&(a.x=t==="fromRight"?1.25:-1.25,a.sx=1.25),Object.assign(s,a,{v:{x:0,y:0,r:0,sx:0,sy:0},to:{...fl},wait:r*e})}),this}leave(t=1){if(this.state!=="on")return;this.state="out";let e=1/this.stage.asp;this.letters.forEach((n,s)=>{!n.gap&&typeof t=="string"?(n.wait=(t==="left"?s:this.letters.length-1-s)*.03,n.to={...fl,x:t==="left"?-1.5:1.5,sx:1.2}):n.gap||(n.wait=s*.02,n.to={...fl,y:t*e*1.25,r:(Math.random()-.5)*.9})})}hide(){this.state="off",this.root.visible=!1}kick(t,e,n=1){for(let s of this.letters)if(!s.gap){let r=s.bx-t,o=s.by-e,a=Math.hypot(r,o)+.12;s.v.x+=r/a*n*1.1/(.5+a),s.v.y+=(.5+Math.random()*.8)*n*1.5,s.v.r+=(Math.random()-.5)*n*26,s.v.sy+=(Math.random()-.5)*8*n}}step(t,e){if(this.state==="off")return;let n=!0,s=this.em;for(let r of this.letters){if(r.gap)continue;if(r.wait>0)r.wait-=t,n=!1;else{let f=e&&this.state==="on"?Math.max(0,1-Math.hypot(e.x-r.bx,(e.y-r.by-this.shift-ur*s*.5)*.8)/(s*.75)):0;r.press+=(f-r.press)*Math.min(1,t*12),Wi(r,"x",r.to.x,t),Wi(r,"y",r.to.y,t),Wi(r,"r",r.to.r,t,150,11),Wi(r,"sx",r.to.sx+r.press*.05,t,320,17),Wi(r,"sy",r.to.sy-r.press*.2,t,320,15),this.state==="out"&&Math.abs(r.y)+Math.abs(r.x)<(Math.abs(r.to.y)+Math.abs(r.to.x))*.9&&(n=!1)}let o=r.m,a=Ns(r.ch),l=Math.cos(r.r),c=Math.sin(r.r),h=-a/2*s*r.sx,u=-ur*s/2*Math.max(.2,r.sy);o.position.set(r.bx+r.x+h*l-u*c,r.by+r.y+this.shift+ur*s/2*Math.max(.2,r.sy)+h*c+u*l,0),o.rotation.z=r.r,o.scale.set(s*r.sx,s*Math.max(1e-4,r.sy),1)}this.state==="out"&&n&&this.hide()}},Yu=class{constructor(t,e){this.stage=t,this.root=new on,this.text=e,this.open=0,t.glass.add(this.root),this.build()}build(){let t=this.stage.letterU;this.cut=Us,this.root.clear(),this.letters=[],[...this.text].forEach((e,n)=>{let s=new sr(Yp(e),{depth:.1,bevelEnabled:!0,bevelThickness:.075,bevelSize:.034,bevelOffset:-.02,bevelSegments:9,curveSegments:16});s.translate(-Ns(e)/2,-ur/2,-.05),s=Gp(s,.7);let r=new Rn({vertexShader:e_,fragmentShader:n_,uniforms:{...t,seed:{value:n},press:{value:0}}}),o=new Yt(s,r);o.frustumCulled=!1,this.root.add(o),this.letters.push({ch:e,m:o,x:0,y:-1,z:0,rx:0,ry:0,r:0,p:0,v:{x:0,y:0,z:0,rx:0,ry:0,r:0,p:0},wait:.25+n*.07})})}layout(t){this.cut!==Us&&this.build(),this.o=t;let{asp:e}=this.stage,n=0;this.letters.forEach((s,r)=>{s.ax=n,n+=Ns(s.ch)+(r<this.letters.length-1?.015:0)}),this.em=Math.min(t.w/n,t.h/e/ur);for(let s of this.letters)s.bx=(s.ax+Ns(s.ch)/2-n/2)*this.em,s.by=t.y/e}hit(t){for(let[e,n]of this.letters.entries())if(Math.abs(t.x-n.bx)<Ns(n.ch)*this.em*.5&&Math.abs(t.y-n.by)<ur*this.em*.6)return e;return-1}tap(t){this.letters.forEach((e,n)=>{let s=Math.abs(t-n);setTimeout(()=>{e.v.z-=1.5/(1+s*.5),e.v.rx+=(n===t?9:5)/(1+s*.4)},s*55)})}step(t,e,n){let s=this.letters.length,r=this.open,o=this.em;this.letters.forEach((a,l)=>{if(a.wait>0){a.wait-=t,a.m.visible=!1;return}a.m.visible=!0;let c=n?Math.max(0,1-Math.hypot(n.x-a.bx,n.y-a.by)/(o*.95)):0,h=(l-(s-1)/2)/(s/2),u=n?(n.x-a.bx)/o:0,f=n?(n.y-a.by)/o:0;Wi(a,"x",h*r*.75,t,120,13),Wi(a,"y",Math.sin(e*.8+l*.7)*.004-Math.abs(h)*r*.12-r*.1,t,130,12),Wi(a,"z",-c*.085+r*.35,t,260,13),Wi(a,"rx",f*c*.55+r*.5*(l%2?1:-1),t,200,11),Wi(a,"ry",-u*c*.6-h*r*1.2+Math.sin(e*.5+l)*.035,t,200,11),Wi(a,"r",h*r*-.7,t,120,12),a.p+=(c-a.p)*Math.min(1,t*10),a.m.material.uniforms.press.value=a.p,a.m.position.set(a.bx+a.x,a.by+a.y,a.z),a.m.rotation.set(a.rx,a.ry,a.r),a.m.scale.setScalar(o)})}},N0=class{constructor(t){let e=this.r=new C0({canvas:t,antialias:!1,alpha:!1,powerPreference:"high-performance",stencil:!1});e.toneMapping=Qi,e.autoClear=!1,e.info.autoReset=!1,this.scene=new Ps,this.glass=new Ps,this.post=new Ps,this.cam=new Fn(Wp,1,10,260),this.cam.position.z=Xp,this.flatCam=new Or,this.scene.environment=new Yo(e).fromScene(new L0,.04).texture,this.scene.environmentIntensity=.62;let n=this.key=new Qo(16777215,1.5);n.position.set(-30,50,45);let s=this.rim=new Qo(16777215,1.2);s.position.set(40,12,-40),this.scene.add(n,s),this.words=new on,this.scene.add(this.words),this.wordList=[];let r=()=>({value:[0,0,0,0].map(()=>new ce(0))});this.f={a:r(),b:r(),c:r(),la:{value:1},lb:{value:1},lc:{value:1},wipe:{value:0},t:{value:0},asp:{value:1},dim:{value:1},ring:{value:new Q},ptr:{value:new gt(.5,.5)}};let o=new nn;o.setAttribute("position",new an(new Float32Array([-1,-1,0,3,-1,0,-1,3,0]),3));let a=new Yt(o,new Rn({vertexShader:qu,fragmentShader:j3,uniforms:this.f,depthTest:!1,depthWrite:!1}));a.frustumCulled=!1,a.renderOrder=-1e3,this.scene.add(a);let l=u=>new wi(4,4,{type:lr,samples:u,generateMipmaps:!0,minFilter:os});this.A=l(4),this.B=l(4),this.u={src:{value:null},res:{value:new gt},t:{value:0},dpr:{value:1},n:{value:0},shock:{value:new Ne},g:{value:Array.from({length:jr},()=>new Ne)},h:{value:Array.from({length:jr},()=>new Ne)}};let c=new Yt(o,new Rn({vertexShader:qu,fragmentShader:t_,uniforms:this.u,depthTest:!1,depthWrite:!1}));c.frustumCulled=!1,this.post.add(c),this.letterU={src:{value:this.A.texture},t:this.f.t,res:this.u.res};let h=new Yt(o,new Rn({vertexShader:qu,fragmentShader:"varying vec2 vUv;uniform sampler2D src;void main(){gl_FragColor=textureLod(src,vUv,0.);}",uniforms:{src:{value:this.A.texture}},depthTest:!1,depthWrite:!1}));h.frustumCulled=!1,h.renderOrder=-1,this.glass.add(h),this.title=new Yu(this,"TACTILE"),this.quality=1,this.slow=0}floor(t,e,n=1){e.forEach((s,r)=>this.f[t].value[r].copy(J3(s))),this.f["l"+t].value=n}resize(){let t=this.w=document.documentElement.clientWidth,e=this.h=innerHeight,n=this.dpr=Math.min(devicePixelRatio||1,2)*this.quality;this.r.setPixelRatio(n),this.r.setSize(t,e,!0);let s=Math.floor(t*n),r=Math.floor(e*n);this.A.setSize(s,r),this.B.setSize(s,r),this.asp=t/e;let o=Us;Us=this.asp<.8?"n":"g",this.cam.aspect=this.asp,this.cam.updateProjectionMatrix(),this.cam.updateMatrixWorld(),this.vh=2*Xp*Math.tan(Eu.degToRad(Wp/2)),this.vw=this.vh*this.asp,this.words.scale.setScalar(this.vw),this.title.root.scale.setScalar(this.vw),this.u.res.value.set(s,r),this.u.dpr.value=n,this.f.asp.value=this.asp,this.wordList.forEach(a=>{a.text&&(o!==Us?a.set(a.text):a.layout())})}size(t){return t*Math.min(this.vw,this.vh*1.62)/31.26}shapes(t){let e=this.dpr,n=Math.min(t.length,jr);this.u.n.value=n;for(let s=0;s<n;s++){let r=t[s];this.u.g.value[s].set((r.x+r.w/2)*e,(this.h-r.y-r.h/2)*e,r.w/2*e,r.h/2*e),this.u.h.value[s].set(Math.min(r.r,r.w/2,r.h/2)*e,r.tint||0,r.frost??1,r.zoom||0)}}project(t){return t.project(this.cam),{x:(t.x*.5+.5)*this.w,y:(.5-t.y*.5)*this.h}}render(t,e){this.f.t.value=t,this.u.t.value=t;let n=this.r;n.setRenderTarget(this.A),n.clear(),n.render(this.scene,this.cam),e&&(n.setRenderTarget(this.B),n.clear(),n.render(this.glass,this.cam)),this.u.src.value=(e?this.B:this.A).texture,n.setRenderTarget(null),n.render(this.post,this.flatCam),n.info.reset()}};var Pn={W:31.26,D:22.12,T:1.02,LH:21.67,SW:30.52,SH:19.82,CHIN:1.32};function Jp(){return{alu:new kr({color:12172480,metalness:1,roughness:.3,clearcoat:.3,clearcoatRoughness:.35}),well:new Cn({color:328966,metalness:0,roughness:.85,envMapIntensity:.1}),pad:new kr({color:13027789,metalness:1,roughness:.24,clearcoat:.6,clearcoatRoughness:.2}),key:new Cn({color:16777215,metalness:0,roughness:.7,envMapIntensity:.12}),hinge:new Cn({color:5593182,metalness:.9,roughness:.4}),glass:new kr({color:263173,metalness:0,roughness:.1,clearcoat:1,clearcoatRoughness:.04}),lens:new Cn({color:1318970,metalness:.6,roughness:.15}),port:new Cn({color:789518,roughness:.6}),mirror:new Cn({color:16777215,metalness:1,roughness:.03}),cut:new Cn({color:5067095,metalness:.9,roughness:.55}),feet:new Cn({color:1710620,roughness:.9})}}function Pi(i,t,e,n=0,s=0,r=e){let o=new Zn,a=n-i/2,l=s-t/2;return e=Math.max(e,.001),r=Math.max(r,.001),o.moveTo(a+r,l),o.lineTo(a+i-r,l),o.absarc(a+i-r,l+r,r,-Math.PI/2,0),o.lineTo(a+i,l+t-e),o.absarc(a+i-e,l+t-e,e,0,Math.PI/2),o.lineTo(a+e,l+t),o.absarc(a+e,l+t-e,e,Math.PI/2,Math.PI),o.lineTo(a,l+r),o.absarc(a+r,l+r,r,Math.PI,Math.PI*1.5),o}function o_(i,t,e,n=e){let s=new Kn(Pi(i,t,e,0,0,n),12),r=s.attributes.position,o=s.attributes.uv;for(let a=0;a<r.count;a++)o.setXY(a,r.getX(a)/i+.5,r.getY(a)/t+.5);return o.needsUpdate=!0,s}var a_=["\u263C","\u2600","\u25A4","\u2315","\u25C9","\u263E","\u25C0\u25C0","\u25B6\u2016","\u25B6\u25B6","\u25C1","\u25C1)","\u25C1))"],l_=[[[1.5,{text:"esc"}],...a_.map((i,t)=>[1,{ic:i,fn:`F${t+1}`}]),[1,{touch:!0}]],[[1,{t:"~",b:"`"}],..."1!2@3#4$5%6^7&8*9(0)".match(/../g).map(i=>[1,{t:i[1],b:i[0]}]),[1,{t:"_",b:"-"}],[1,{t:"+",b:"="}],[1.5,{r:"del"}]],[[1.5,{l:"tab"}],..."QWERTYUIOP".split("").map(i=>[1,{c:i}]),[1,{t:"{",b:"["}],[1,{t:"}",b:"]"}],[1,{t:"|",b:"\\"}]],[[1.8,{l:"caps",led:!0}],..."ASDFGHJKL".split("").map(i=>[1,{c:i}]),[1,{t:":",b:";"}],[1,{t:'"',b:"'"}],[1.7,{r:"ret"}]],[[2.3,{l:"shift"}],..."ZXCVBNM".split("").map(i=>[1,{c:i}]),[1,{t:"<",b:","}],[1,{t:">",b:"."}],[1,{t:"?",b:"/"}],[2.2,{r:"shift"}]],[[1,{globe:!0}],[1,{sign:"\u2303",word:"control"}],[1,{sign:"\u2325",word:"option"}],[1.25,{sign:"\u2318",word:"command"}],[5,{}],[1.25,{sign:"\u2318",word:"command",end:!0}],[1,{sign:"\u2325",word:"option",end:!0}],[3,{arrows:!0}]]],Jn=1.88,_i=.2,jp=Jn,U0=.2,Ci=14.5*Jn+U0*2-_i,ci=jp+5*Jn+U0*2-_i;function c_(){let i=[],t=U0;return l_.forEach((e,n)=>{let s=n===0?jp:Jn,r=s-_i,o=U0;for(let[a,l]of e){if(l.arrows){let c=(r-.08)/2;i.push({x:o+Jn/2-_i/2,z:t+r-c/2,w:Jn-_i,d:c,lg:{c:"\u25C0",small:!0}}),i.push({x:o+Jn*1.5-_i/2,z:t+c/2,w:Jn-_i,d:c,lg:{c:"\u25B2",small:!0}}),i.push({x:o+Jn*1.5-_i/2,z:t+r-c/2,w:Jn-_i,d:c,lg:{c:"\u25BC",small:!0}}),i.push({x:o+Jn*2.5-_i/2,z:t+r-c/2,w:Jn-_i,d:c,lg:{c:"\u25B6",small:!0}})}else i.push({x:o+(a*Jn-_i)/2,z:t+r/2,w:a*Jn-_i,d:r,lg:l});o+=a*Jn}t+=s}),i}var h_={tab:"M2 12h16.500M12 5.500L18.500 12 12 18.500M21.500 5.500v13",shift:"M12 3.500L3.500 12.500H8V20h8v-7.500h4.500z",caps:"M12 2L3.500 10.500H8V16h8v-5.500h4.500zM8 19h8v3H8z",ret:"M20.500 5.500v5a3 3 0 0 1-3 3H4M8.500 8.500l-5 5 5 5",del:"M8 5.500h14v13H8L2 12zM12 9l6 6M18 9l-6 6",dim:"M12 8.700a3.300 3.300 0 1 0 .01 0zM12 3.500v.6M12 19.900v.6M3.500 12h.6M19.900 12h.6M6 6l.4.4M17.600 17.600l.4.4M18 6l-.4.4M6.400 17.600l-.4.4",bright:"M12 8a4 4 0 1 0 .01 0zM12 2v2.500M12 19.500V22M2 12h2.500M19.500 12H22M5 5l1.700 1.700M17.300 17.300L19 19M19 5l-1.700 1.700M6.700 17.300L5 19",mission:"M2 5h9v6H2zM2 14h9v5H2zM14.500 5H22v14h-7.500z",search:"M10 3.500a6.500 6.500 0 1 0 .01 0zM15 15l6 6",mic:"M12 2.500a3 3 0 0 1 3 3v6a3 3 0 0 1-6 0v-6a3 3 0 0 1 3-3zM5.500 11a6.500 6.500 0 0 0 13 0M12 17.500V22M8.500 22h7",moon:"M9 3.500A9 9 0 1 0 20.500 15 8 8 0 0 1 9 3.500z",rew:"M12 6v12L2.500 12zM22 6v12l-9.500-6z",play:"M2.500 5.500v13L13 12zM16.500 5.500v13M21 5.500v13",ff:"M12 6v12l9.500-6zM2 6v12l9.500-6z",mute:"M3 9.500h4L12 5v14l-5-4.500H3zM3 3l18 18",low:"M5 9.500h4L14 5v14l-5-4.500H5zM17.500 9.500a4 4 0 0 1 0 5",loud:"M1.500 9.500h4L10.500 5v14l-5-4.500h-4zM14 9.500a4 4 0 0 1 0 5M17 7.500a7.500 7.500 0 0 1 0 9M20 5.500a11 11 0 0 1 0 13"},u_=["dim","bright","mission","search","mic","moon","rew","play","ff","mute","low","loud"];function f_(i){let e=document.createElement("canvas");e.width=Math.round(Ci*80),e.height=Math.round(ci*80);let n=e.getContext("2d");n.fillStyle=n.strokeStyle="#fff",n.textBaseline="middle",n.lineJoin=n.lineCap="round";let s=(l,c,h,u,f=500,p="center")=>{n.font=`${f} ${u}px -apple-system, "SF Pro Text", "Helvetica Neue", Arial, sans-serif`,n.textAlign=p,n.fillText(l,c,h)},r=(l,c,h,u=34,f=2)=>{n.save(),n.translate(c-u/2,h-u/2),n.scale(u/24,u/24),n.lineWidth=f,n.stroke(new Path2D(h_[l])),n.restore()},o=0;for(let{x:l,z:c,w:h,d:u,lg:f}of i){let p=l*80,g=c*80,y=h*80/2,m=u*80/2,d=p-y+13,R=p+y-13;if(f.c&&f.small){let[_,M]={"\u25C0":[-1,0],"\u25B2":[0,-1],"\u25BC":[0,1],"\u25B6":[1,0]}[f.c],C=9;n.beginPath(),n.moveTo(p+_*C,g+M*C),n.lineTo(p-_*C+M*C,g-M*C+_*C),n.lineTo(p-_*C-M*C,g-M*C-_*C),n.fill()}else f.c&&s(f.c,p,g+2,43,400);if(f.t){let _=/[0-9`]/.test(f.b);s(f.t,p,g-(_?32:28),_?31:35,480),s(f.b,p,g+(_?20:26),_?41:35,450)}if(f.word){s(f.word,p,g+33,33,560);let _=n.measureText(f.word).width/2,M=38,C=f.end?p+_-M/2:p-_+M/2;if(n.lineWidth=2.6,n.save(),n.translate(C,g-32),n.scale(1.36,1.36),n.translate(-C,32-g),f.sign==="\u2303")n.beginPath(),n.moveTo(C-10,g-27),n.lineTo(C,g-38),n.lineTo(C+10,g-27),n.stroke();else if(f.sign==="\u2325")n.beginPath(),n.moveTo(C-14,g-43),n.lineTo(C-5,g-43),n.lineTo(C+5,g-22),n.lineTo(C+14,g-22),n.moveTo(C+4,g-43),n.lineTo(C+14,g-43),n.stroke();else{let L=g-32;n.beginPath(),n.rect(C-5,L-5,10,10);for(let[v,x]of[[-1,-1],[1,-1],[1,1],[-1,1]])n.moveTo(C+v*5,L+x*5),n.lineTo(C+v*5,L+x*9),n.arc(C+v*9,L+x*9,4,v<0?0:Math.PI,(v<0?0:Math.PI)+v*x*-1.5*Math.PI*-1,!(v*x>0)),n.lineTo(C+v*5,L+x*5);n.stroke()}n.restore()}if(f.text&&s(f.text,d,g+31,34,560,"left"),f.l&&r(f.l,d+20,g+28,43,2.1),f.r&&r(f.r,R-20,g+28,43,2.1),f.led&&(n.beginPath(),n.arc(d+5,g-34,5,0,7),n.fill()),f.fn&&(r(u_[o++],p,g-22,48,2),s(f.fn,p,g+33,26,650)),f.globe){let _=p-34,M=g+30,C=18;s("fn",p+27,g+32,34,560),n.lineWidth=2.2,n.beginPath(),n.arc(_,M,C,0,Math.PI*2),n.stroke(),n.beginPath(),n.ellipse(_,M,C*.45,C,0,0,Math.PI*2),n.moveTo(_-C,M),n.lineTo(_+C,M),n.moveTo(_,M-C),n.lineTo(_,M+C),n.moveTo(_-13,M-7),n.lineTo(_+13,M-7),n.moveTo(_-13,M+7),n.lineTo(_+13,M+7),n.stroke()}f.touch&&(n.lineWidth=2,n.globalAlpha=.35,n.beginPath(),n.arc(p,g,Math.min(y,m)-.12*80,0,Math.PI*2),n.stroke(),n.globalAlpha=1)}let a=new gi(e);return a.colorSpace=rn,a.anisotropy=8,a}function d_(i,t){let e=document.createElement("canvas");e.width=Math.round(i/.125)*8,e.height=Math.round(t/.125)*8;let n=e.getContext("2d");n.fillStyle="#000";for(let r=4;r<e.height;r+=8)for(let o=4;o<e.width-2;o+=8)n.beginPath(),n.arc(o,r,2,0,Math.PI*2),n.fill();let s=new gi(e);return s.anisotropy=16,s}function Zp(i,t,e,n,s,r=.045,o=null){let a=Pi(i-r*2,t-r*2,e-r,0,0,n-r);o&&a.holes.push(o);let l=new sr(a,{depth:s-r*2,bevelEnabled:!0,bevelThickness:r,bevelSize:r,bevelSegments:3,curveSegments:20});return l.translate(0,0,r),l}var $p=.006,Kp=-.15,p_=.15,cs="Escape F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12 Power Backquote Digit1 Digit2 Digit3 Digit4 Digit5 Digit6 Digit7 Digit8 Digit9 Digit0 Minus Equal Backspace Tab KeyQ KeyW KeyE KeyR KeyT KeyY KeyU KeyI KeyO KeyP BracketLeft BracketRight Backslash CapsLock KeyA KeyS KeyD KeyF KeyG KeyH KeyJ KeyK KeyL Semicolon Quote Enter ShiftLeft KeyZ KeyX KeyC KeyV KeyB KeyN KeyM Comma Period Slash ShiftRight Fn ControlLeft AltLeft MetaLeft Space MetaRight AltRight ArrowLeft ArrowUp ArrowDown ArrowRight".split(" ");function m_(){let i=h=>h-276,t=h=>268-h,e=Math.PI,n=new Zn,s=i(362),r=t(172),o=36;n.moveTo(i(116),t(116)),n.lineTo(i(310.6),t(116)),n.absarc(s,r,76,Math.atan2(56,-51.4),Math.atan2(-62,-44)+2*e,!1),n.lineTo(i(318),t(384)),n.absarc(i(282),t(384),o,0,-e/2,!0),n.lineTo(i(230),t(420)),n.absarc(i(230),t(384),o,-e/2,-e,!0),n.lineTo(i(194),t(232)),n.lineTo(i(116),t(232)),n.absarc(i(116),t(196),o,-e/2,-e,!0),n.lineTo(i(80),t(152)),n.absarc(i(116),t(152),o,e,e/2,!0);let a=new Zn;a.absarc(s,r,52,0,2*e,!1);let l=.96,c=new Zn;return c.absarc(s,r,110,-l,l,!1),c.absarc(s+98*Math.cos(l),r+98*Math.sin(l),12,l,l+e,!1),c.absarc(s,r,86,l,-l,!0),c.absarc(s+98*Math.cos(l),r-98*Math.sin(l),12,e-l,2*e-l,!1),[n,a,c]}function tm(i,t){let{W:e,D:n,T:s,LH:r,SW:o,SH:a,CHIN:l}=Pn,c=new on,h=s+.003,u=-n/2+1+ci/2,f=.36,p=.06,y=Zp(e,n,1,1,s,.045,new vi(Pi(Ci+p*2,ci+p*2,.4).getPoints(10).map(q=>new gt(q.x,q.y-u)).reverse()));y.rotateX(-Math.PI/2);let m=new Yt(y,i.alu);c.add(m);let d=(q,nt,F,O,ht=s*.5)=>{let P=new Yt(new Ds(.04,O,F,2,Math.min(O,F)*.45),i.port);P.position.set(q*(e/2+.003),ht,nt),c.add(P)};d(-1,-8.4,1.6,.3),d(-1,-6.4,.86,.28),d(-1,-5.1,.86,.28),d(-1,-3.7,.36,.36),d(1,-8.4,1.45,.36),d(1,-6.4,.86,.28),d(1,-4,2.3,.12);let R=new Yt(new Kn(Pi(6.2,.34,.17),8),i.well);R.position.set(0,s-.2,n/2+.003),R.material=i.hinge,c.add(R);for(let q of[-1,1])for(let nt of[-1,1]){let F=new Yt(new Vo(.62,.62,.1,28),i.feet);F.position.set(q*(e/2-2),-.05,nt*(n/2-2)),c.add(F)}let _=new Kn(Pi(Ci+p*2,ci+p*2,.4),8),M=new Yt(_,i.well);M.rotation.x=-Math.PI/2,M.position.set(0,s,u),M.visible=!1;let C=new Yt(_,i.well);C.rotation.x=-Math.PI/2,C.position.set(0,s-f,u);let A=new Yt(new sr((()=>{let q=Pi(Ci+p*2+.2,ci+p*2+.2,.5);return q.holes.push(new vi(Pi(Ci+.02,ci+.02,.36).getPoints(10).reverse())),q})(),{depth:f-.07,bevelEnabled:!1,curveSegments:10}),i.well);A.rotation.x=-Math.PI/2,A.position.set(0,s-f,u);let w=new Yt(new Kn(Pi(Ci+p*2+.01,ci+p*2+.01,.4),10),i.alu);w.rotation.x=Math.PI/2,w.position.set(0,-.001,u),c.add(M,C,A,w);let L=c_(),v=new Oa(new Ds(1,.3,1,2,.05),i.key,L.length),x=new fn;L.forEach((q,nt)=>{x.position.set(q.x-Ci/2,s+Kp,u-ci/2+q.z),x.scale.set(q.w,1,q.d),x.updateMatrix(),v.setMatrixAt(nt,x.matrix)}),c.add(v);let U=new Float32Array(L.length*12),z=new Float32Array(L.length*8),Z=[];L.forEach((q,nt)=>{[[-1,-1],[1,-1],[1,1],[-1,1]].forEach(([F,O],ht)=>{let P=q.x+F*q.w/2,E=q.z+O*q.d/2;U.set([P-Ci/2,h+$p,u-ci/2+E],nt*12+ht*3),z.set([P/Ci,1-E/ci],nt*8+ht*2)}),Z.push(nt*4,nt*4+2,nt*4+1,nt*4,nt*4+3,nt*4+2)});let $=new nn;$.setAttribute("position",new an(U,3)),$.setAttribute("uv",new an(z,2)),$.setIndex(Z);let at=new Yt($,new ln({map:f_(L),color:15921908,transparent:!0,depthWrite:!1,toneMapped:!1}));at.frustumCulled=!1,c.add(at);let J=Ci/2+p+.14,dt=e/2-.3,G=ci+p*2,_t=d_(dt-J,G);for(let q of[-1,1]){let nt=new Yt(new ai(dt-J,G),new ln({map:_t,transparent:!0,opacity:.55,depthWrite:!1}));nt.rotation.x=-Math.PI/2,nt.position.set(q*(J+dt)/2,h+.012,u),c.add(nt)}let Tt=u+ci/2+.5+4.25,Rt=new Yt(new Kn(Pi(15.06,8.56,.58),8),i.hinge);Rt.rotation.x=-Math.PI/2,Rt.position.set(0,h,Tt),c.add(Rt);let Zt=new Yt(new Kn(Pi(15,8.5,.55),8),i.pad);Zt.rotation.x=-Math.PI/2,Zt.position.set(0,h+.015,Tt),c.add(Zt);let se=new Yt(new Vo(.36,.36,e-6,24),i.hinge);se.rotation.z=Math.PI/2,se.position.set(0,s-.3,-n/2+.12),c.add(se);let k=new on;k.position.set(0,s+.02,-n/2+.45),k.rotation.x=-.2;let B=Zp(e,n,1,1,.48,.035);B.translate(0,n/2-.45,-.48),k.add(new Yt(B,i.alu));let N=new Yt(new Kn(Pi(e-.12,r-.12,.9,0,0,.26),12),i.glass);N.position.set(0,r/2,.01),k.add(N);let T=new Yt(o_(o,a,.55,.08),t);T.position.set(0,l+a/2,.03),k.add(T);let lt=new Yt(new Kn(Pi(2.6,.62,0,0,0,.16),6),new ln({color:0}));lt.position.set(0,l+a-.18,.05),k.add(lt);let tt=new Yt(new Ga(.075,20),i.lens);tt.position.set(0,l+a-.1,.06),k.add(tt),c.add(k);let H=new Yt(new Kn(m_(),24),i.mirror);H.scale.setScalar(.0135),H.rotation.y=Math.PI,H.position.set(0,n/2-.45,-.492);let st=new Yt(H.geometry,i.port);st.scale.copy(H.scale),st.rotation.copy(H.rotation),st.position.set(.025,H.position.y+.05,-.489),k.add(H,st);let W=new Float32Array(L.length),V=new fn,b=(q,nt)=>{if(W[q]===nt)return;W[q]=nt;let F=L[q],O=-nt*p_;V.position.set(F.x-Ci/2,s+Kp+O,u-ci/2+F.z),V.scale.set(F.w*(1-nt*.05),1,F.d*(1-nt*.05)),V.updateMatrix(),v.setMatrixAt(q,V.matrix),v.instanceMatrix.needsUpdate=!0;for(let ht=0;ht<4;ht++)U[q*12+ht*3+1]=h+$p+O;$.attributes.position.needsUpdate=!0},et=(q,nt)=>L.findIndex(F=>Math.abs(q-F.x+Ci/2)<F.w/2+.1&&Math.abs(nt-u+ci/2-F.z)<F.d/2+.1);return Object.assign(c.userData,{well:M,setKey:b,keyAt:et,lid:k,screen:T,pad:Zt,keys:v,caps:L,padZ:Tt,padY:h+.015,padW:15,padD:8.5}),c}var to='-apple-system,"SF Pro Text","Helvetica Neue",Arial,sans-serif',em=["#ff5a1f","#ffb020","#ffe7c4","#6cc4ff"];function $u(i,t,e,n=em,s=0){i.fillStyle=n[0],i.fillRect(0,0,t,e);let r=(o,a,l,c,h=1,u=0)=>{i.save(),i.translate(o*t,a*e),i.rotate(u),i.scale(h,1);let f=i.createRadialGradient(0,0,0,0,0,l*t);f.addColorStop(0,c),f.addColorStop(.55,c+"b0"),f.addColorStop(1,c+"00"),i.fillStyle=f,i.fillRect(-t*2,-e*2,t*4,e*4),i.restore()};r(.9,.02,.42,n[3],1.5,-.5),r(.72,.3,.3,n[2],1.9,-.6),r(.2,.92,.5,n[1],1.7,-.35),r(.46,.55,.16,n[2],3.2,-.62),r(.02,.1,.4,n[0],1.2,.3)}var dr=class{constructor(t=1536,e=998){let n=this.c=document.createElement("canvas");n.width=t,n.height=e,this.x=n.getContext("2d"),this.W=t,this.H=e,this.tex=new gi(n),this.tex.colorSpace=rn,this.tex.anisotropy=8,this.mat=new ln({map:this.tex}),this.key=null,this.bg=null}wall(t=em){let e=t.join();this.wk!==e&&(this.wk=e,this.bg=document.createElement("canvas"),this.bg.width=this.W,this.bg.height=this.H,$u(this.bg.getContext("2d"),this.W,this.H,t)),this.x.drawImage(this.bg,0,0)}draw(t,e){this.key!==t&&(this.key=t,this.x.save(),e(this.x,this.W,this.H),this.x.restore(),this.tex.needsUpdate=!0)}bar(t,e,n="Finder",s=!0){let r=e/1512;t.fillStyle="rgba(255,255,255,.96)",t.textBaseline="middle",t.textAlign="left";let o=24*r;for(let[a,l]of[n,"File","Edit","View","Window"].entries())t.font=`${a?500:700} ${15*r}px ${to}`,t.fillText(l,o,18*r),o+=t.measureText(l).width+22*r;s&&(t.textAlign="right",t.font=`600 ${15*r}px ${to}`,t.fillText(new Date().toLocaleTimeString([],{hour:"numeric",minute:"2-digit"}),e-22*r,18*r),t.textAlign="left")}},Ko=(i,t,e,n,s,r)=>{i.beginPath(),i.roundRect(t,e,n,s,r)},F0={play:i=>{i.beginPath(),i.moveTo(-15,-14),i.lineTo(4,0),i.lineTo(-15,14),i.closePath(),i.fill(),i.fillRect(8,-14,5,28),i.fillRect(17,-14,5,28)},mission:i=>{i.strokeRect(-20,-15,17,13),i.strokeRect(3,-15,17,13),i.strokeRect(-20,4,17,13),i.strokeRect(3,4,17,13)},shot:i=>{i.beginPath();for(let[t,e]of[[-1,-1],[1,-1],[1,1],[-1,1]])i.moveTo(t*18,e*8),i.lineTo(t*18,e*16),i.lineTo(t*9,e*16);i.stroke(),i.beginPath(),i.arc(0,0,6,0,7),i.stroke()},mute:i=>{i.beginPath(),i.moveTo(-18,-6),i.lineTo(-10,-6),i.lineTo(0,-14),i.lineTo(0,14),i.lineTo(-10,6),i.lineTo(-18,6),i.closePath(),i.fill(),i.beginPath(),i.moveTo(8,-6),i.lineTo(20,6),i.moveTo(20,-6),i.lineTo(8,6),i.stroke()},desk:i=>{i.strokeRect(-19,-14,38,25),i.fillRect(-10,16,20,3)},grid:i=>{for(let t=-1;t<2;t++)for(let e=-1;e<2;e++)i.fillRect(t*13-4,e*13-4,8,8)}},O0=[["play","Play"],["mission","Mission Control"],["shot","Screenshot"],["mute","Mute"],["desk","Desktop"],["grid","Apps"]],In=.115,bn=.18,B0={top:["Track",.5,bn/2],left:["Brightness",In/2,.5],right:["Volume",1-In/2,.5],bottom:["Seek",.5,1-bn/2]},k0=(i,t)=>{let e=[["left",i/In],["right",(1-i)/In],["top",t/bn],["bottom",(1-t)/bn]].sort((n,s)=>n[1]-s[1])[0];return e[1]<1?e[0]:null},Ii=i=>[In+(i%3+.5)/3*(1-2*In),bn+((i/3|0)+.5)/2*(1-2*bn)],H0=(i,t)=>{let e=(n,s)=>Math.min(s-1,Math.max(0,n*s|0));return e((t-bn)/(1-2*bn),2)*3+e((i-In)/(1-2*In),3)},fr={sun:i=>{i.beginPath(),i.arc(0,0,6,0,7),i.fill(),i.beginPath();for(let t=0;t<8;t++){let e=t*Math.PI/4;i.moveTo(Math.cos(e)*10,Math.sin(e)*10),i.lineTo(Math.cos(e)*14,Math.sin(e)*14)}i.stroke()},vol:i=>{i.beginPath(),i.moveTo(-13,-5),i.lineTo(-7,-5),i.lineTo(1,-11),i.lineTo(1,11),i.lineTo(-7,5),i.lineTo(-13,5),i.closePath(),i.fill(),i.beginPath(),i.arc(1,0,8,-.9,.9),i.stroke(),i.beginPath(),i.arc(1,0,14,-.9,.9),i.stroke()},skip:(i,t)=>{i.save(),i.scale(t,1),i.beginPath(),i.moveTo(-12,-9),i.lineTo(0,0),i.lineTo(-12,9),i.closePath(),i.moveTo(0,-9),i.lineTo(12,0),i.lineTo(0,9),i.closePath(),i.fill(),i.fillRect(12,-9,3,18),i.restore()}};function dl(i,t,e,n,s,r){let o=n/1044,a=7*o,l="#0b0c0d",c="#1a0d05",h=n*(1-2*In)/3,u=s*(1-2*bn)/2;i.textBaseline="middle",i.lineJoin=i.lineCap="round",O0.forEach(([C,A],w)=>{let L=r.hot===w&&!r.edge,v=r.tapped===w?.93:1,[x,U]=Ii(w),z=t+x*n,Z=e+U*s,$=(h-a*2)*v,at=(u-a*2)*v;Ko(i,z-$/2,Z-at/2,$,at,36*o),i.fillStyle=L?l:"rgba(255,255,255,.40)",i.fill(),i.save(),i.translate(z,Z-18*o),i.scale(1.7*o,1.7*o),i.fillStyle=i.strokeStyle=L?"#ffb020":c,i.lineWidth=3,F0[C](i),i.restore(),i.fillStyle=L?"#fff":c,i.font=`650 ${23*o}px ${to}`,i.textAlign="center",i.fillText(A,z,Z+46*o)});let f=(C,A,w,L,v,x)=>{let U=r.edge===C;return i.save(),Ko(i,A,w,L,v,Math.min(L,v)/2),i.clip(),i.fillStyle=U?l:"rgba(11,12,13,.24)",i.fillRect(A,w,L,v),x!=null&&(i.fillStyle=U?"#ff5a1f":"rgba(255,255,255,.72)",v>L?i.fillRect(A,w+v*(1-x),L,v):i.fillRect(A,w,L*x,v)),i.restore(),U},p=a*1.7,g=In*n-p*2,y=s*(1-2*bn)-a*2,m=n*(1-2*In)-a*2,d=bn*s-p*2,R=e+bn*s+a,_=t+In*n+a,M=(C,A,w,L,v)=>{i.save(),i.translate(C,A),i.scale(w*o,w*o),i.fillStyle=i.strokeStyle=L,i.lineWidth=3,v(i),i.restore()};for(let[C,A,w,L]of[["left",t+p,r.light,fr.sun],["right",t+n-p-g,r.vol,fr.vol]]){let v=f(C,A,R,g,y,w),x=A+g/2;M(x,R+y-40*o,1.5,v?"#fff":c,L),i.textAlign="center",i.fillStyle=v||w<.88?"#fff":c,i.font=`850 ${(v?36:26)*o}px Archivo,${to}`,i.fillText(String(Math.round(w*100)),x,R+36*o)}{let C=e+p,A=f("top",_,C,m,d),w=A?"#fff":c,L=C+d/2;M(_+46*o,L,1.35,w,v=>fr.skip(v,-1)),M(_+m-46*o,L,1.35,A?"#ffb020":w,v=>fr.skip(v,1)),i.textAlign="center",i.fillStyle=w,i.font=`700 ${25*o}px ${to}`,i.fillText(r.song||"Dawn",_+m/2,L)}{let C=e+s-p-d,A=f("bottom",_,C,m,d,r.seek),w=C+d/2,L=Math.round(r.seek*214),v=x=>`${x/60|0}:${String(x%60).padStart(2,"0")}`;i.fillStyle=A?"#fff":c,i.font=`700 ${25*o}px ${to}`,i.textAlign="left",i.fillText(v(L),_+34*o,w),i.textAlign="right",i.fillStyle=A||r.seek<.86?"#fff":c,i.fillText("-"+v(214-L),_+m-34*o,w)}}function nm(i,t){let e=["pad",t.act,t.hot,t.edge,t.tapped,Math.round(t.vol*60),Math.round(t.light*60),Math.round(t.seek*90),t.song,t.trail.length,t.done,t.x?.toFixed(2),t.y?.toFixed(2)].join("|");i.draw(e,(n,s,r)=>{i.wall(),t.tapped,i.bar(n,s);let o=s*.68,a=o*.567,l=(s-o)/2,c=(r-a)/2+16;n.save(),n.shadowColor="rgba(80,20,0,.35)",n.shadowBlur=70,n.shadowOffsetY=26,Ko(n,l,c,o,a,60),n.fillStyle="rgba(255,255,255,.30)",n.fill(),n.restore(),Ko(n,l,c,o,a,60);let h=n.createLinearGradient(0,c,0,c+a);h.addColorStop(0,"rgba(255,255,255,.42)"),h.addColorStop(1,"rgba(255,255,255,.12)"),n.fillStyle=h,n.fill(),n.lineWidth=3,n.strokeStyle="rgba(255,255,255,.75)",n.stroke();let u=p=>l+p*o,f=p=>c+p*a;if(t.act===0&&dl(n,l,c,o,a,t),t.light<1&&(n.fillStyle=`rgba(0,0,0,${(1-t.light)*.5})`,n.fillRect(0,0,s,r)),t.act===1&&t.trail.length>1){n.lineJoin=n.lineCap="round";let p=()=>{n.beginPath(),t.trail.forEach(([g,y],m)=>m?n.lineTo(u(g),f(y)):n.moveTo(u(g),f(y)))};p(),n.lineWidth=34,n.strokeStyle="#0b0c0d",n.stroke(),p(),n.lineWidth=12,n.strokeStyle="#ffb020",n.stroke(),t.done&&(n.save(),n.translate(l+o/2,c+a/2),n.scale(3,3),n.fillStyle=n.strokeStyle="#0b0c0d",n.lineWidth=3.4,F0.shot(n),n.restore())}t.x!=null&&t.act!==1&&(n.beginPath(),n.arc(u(t.x),f(t.y),15,0,7),n.fillStyle="#fff",n.fill(),n.lineWidth=5,n.strokeStyle="#0b0c0d",n.stroke()),t.done&&t.act===1&&t.flash>0&&(n.fillStyle=`rgba(255,255,255,${t.flash})`,n.fillRect(0,0,s,r))})}function im(i,t){let e=[t.act,t.hot,t.edge,t.tapped,Math.round(t.vol*40),Math.round(t.light*40),Math.round(t.seek*60),t.trail.length,t.done].join("|");i.draw(e,(n,s,r)=>{let o=n.createLinearGradient(0,0,s,r);o.addColorStop(0,"#e2a25c"),o.addColorStop(.5,"#d68f48"),o.addColorStop(1,"#cb803c"),n.fillStyle=o,n.fillRect(0,0,s,r),n.lineJoin=n.lineCap="round",n.textAlign="center",n.textBaseline="middle";let a="#fffaf0",l="rgba(255,240,214,.34)",c=7,h=s*(1-2*In)/3,u=r*(1-2*bn)/2,f=A=>{n.shadowColor=A?"#fff2d0":"transparent",n.shadowBlur=A?44:0};if(t.act===1){n.fillStyle="rgba(255,240,214,.4)";for(let A=1;A<16;A++)for(let w=1;w<9;w++)n.beginPath(),n.arc(A*s/16,w*r/9,4,0,7),n.fill();t.trail.length>1&&(f(!0),n.strokeStyle=a,n.lineWidth=26,n.beginPath(),t.trail.forEach(([A,w],L)=>L?n.lineTo(A*s,w*r):n.moveTo(A*s,w*r)),n.stroke(),t.done&&(n.save(),n.translate(s/2,r/2),n.scale(4,4),n.lineWidth=3.4,n.fillStyle=a,F0.shot(n),n.restore()));return}O0.forEach(([A,w],L)=>{let v=t.hot===L&&!t.edge,[x,U]=Ii(L),z=x*s,Z=U*r,$=t.tapped===L?.92:1,at=(h-c*2)*$,J=(u-c*2)*$;f(v),Ko(n,z-at/2,Z-J/2,at,J,40),n.fillStyle=v?a:l,n.fill(),f(!1),n.fillStyle=n.strokeStyle=v?"#ff4a12":"#fff8ea",n.save(),n.translate(z,Z-22),n.scale(2.2,2.2),n.lineWidth=3.2,F0[A](n),n.restore(),n.font=`750 30px ${to}`,n.fillText(w.split(" ")[0],z,Z+56)});let p=c*1.7,g=In*s-p*2,y=r*(1-2*bn)-c*2,m=s*(1-2*In)-c*2,d=bn*r-p*2,R=bn*r+c,_=In*s+c,M=(A,w,L,v,x,U)=>{let z=t.edge===A;f(z),Ko(n,w,L,v,x,Math.min(v,x)/2),n.fillStyle=z?"rgba(255,240,214,.5)":"rgba(255,240,214,.24)",n.fill(),f(!1),U!=null&&(n.save(),n.clip(),n.fillStyle=z?a:"rgba(255,244,224,.62)",x>v?n.fillRect(w,L+x*(1-U),v,x):n.fillRect(w,L,v*U,x),n.restore())},C=(A,w,L,v)=>{n.save(),n.translate(A,w),n.scale(1.9,1.9),n.lineWidth=3,n.fillStyle=n.strokeStyle=L,v(n),n.restore()};M("left",p,R,g,y,t.light),M("right",s-p-g,R,g,y,t.vol),M("top",_,p,m,d,null),M("bottom",_,r-p-d,m,d,t.seek),C(p+g/2,R+y-46,"#ff4a12",fr.sun),C(s-p-g/2,R+y-46,"#ff4a12",fr.vol),C(_+64,p+d/2,"#fff8ea",A=>fr.skip(A,-1)),C(_+m-64,p+d/2,"#fff8ea",A=>fr.skip(A,1))})}var eo="#ff5a1f",no="#f59a00",pr="#2a9df0",pl="#26292c",Ku="#7d868d",ml="#e8321c",dn=[["TOUCH","Your trackpad is a control pad",eo,"M4 5h16v14H4zM9 5v14M15 5v14M4 12h16"],["NOTCH","It finally does something",pl,"M3 5h18v14H3zM8 5v3.500h8V5"],["FIND","One box finds everything",eo,"M10.500 4a6.500 6.500 0 1 0 0 13 6.500 6.500 0 0 0 0-13zM15.500 15.500L20.500 20.500"],["SWITCHER","Every window, one Tab away",no,"M8 8h12v11H8zM4 15V4h12M8 12h12"],["SLAP","Slap it. Things happen",ml,"M7 12V6.500a1.500 1.500 0 0 1 3 0V11M10 10V4.500a1.500 1.500 0 0 1 3 0V11M13 10V6a1.500 1.500 0 0 1 3 0v6M16 10a1.500 1.500 0 0 1 3 0v4a6 6 0 0 1-6 6c-4 0-5.500-2-8-6.500 1-1 2.300-.8 3 .5"],["KNOCK","A secret rhythm runs an action",no,"M5 12h.01M10 12h.01M17 12h.01M5 7v-.01M5 17v.01M10 7v-.01M10 17v.01M17 7v-.01M17 17v.01"],["HINGE","The lid is a dial",pr,"M4 19h16M5 19L9 5h11"],["CLEAN","Swipe big files away",eo,"M4 13h16v6H4zM6 13l2-8h8l2 8M16.500 16.200h.01"],["SNAP","Windows that know their place",pr,"M4 5h16v14H4zM12 5v14M12 12h8"],["SCROLL","Your mouse, your direction",Ku,"M7 8a5 5 0 0 1 10 0v8a5 5 0 0 1-10 0zM12 7v4"],["MIX","Every app gets its own volume",pr,"M6 4v16M12 4v16M18 4v16M4 9h4M10 15h4M16 7h4"],["TUNE","Ten bands. Drag the curve",ml,"M3 15c3 0 3-8 6-8s3 9 6 9 3-6 6-6"],["COPY","Every copy, remembered",eo,"M8 8h11v12H8zM5 16V4h11"],["STATS","CPU, memory and more, up top",pl,"M4 20V12M9 20V5M14 20v-9M19 20V8"],["FANS","Your curve, not a guess",pr,"M12 12c0-4 1-8 4-8s3 5-4 8zM12 12c4 0 8 1 8 4s-5 3-8-4zM12 12c0 4-1 8-4 8s-3-5 4-8zM12 12c-4 0-8-1-8-4s5-3 8 4z"],["AGENTS","Your coding agents, in the notch",pl,"M4 5h16v14H4zM8 10l3 2.500-3 2.500M13 15h4"],["WIDGETS","Forty-three of them, on your desktop",no,"M4 4h7v7H4zM13 4h7v7h-7zM4 13h16v7H4z"],["AWAKE","Lid shut, still working",no,"M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2M8 3v2.500M12 3v2.500"],["QUICK","macOS without the waiting",ml,"M13 3L5 13.500h6L10 21l8-11h-6z"],["ALIVE","Panels that arrive in style",eo,"M12 3c3.500 4.500 6 7.500 6 11a6 6 0 0 1-12 0c0-3.500 2.500-6.500 6-11zM9.500 14.500a2.500 2.500 0 0 0 2.500 2.500"],["WALL","A desktop that moves",pr,"M3 5h18v12H3zM3 14c3-4 6-4 9-1s6 2 9-2M9 20h6"],["GLOW","Your screen lights your face",no,"M3 5h18v14H3zM7 9h10v6H7z"],["LOOK","Your colours, your corners",ml,"M12 4a8 8 0 1 0 0 16c1.500 0 1.500-1.500 1-2.500s0-2.500 1.500-2.500H17a3 3 0 0 0 3-3c0-4.500-3.500-8-8-8zM8 11h.01M11.500 8h.01M15.500 10h.01"],["ALARM","Move it and it screams",ml,"M6 16V11a6 6 0 0 1 12 0v5l2 2H4zM10 21h4"],["LIGHT","It knows when the room goes dark",no,"M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8zM12 2.500v2M12 19.500v2M2.500 12h2M19.500 12h2M5.300 5.300l1.400 1.400M17.300 17.300l1.400 1.400M18.700 5.300l-1.400 1.400M6.700 17.300l-1.400 1.400"],["WEIGH","Your trackpad is a scale",Ku,"M4 9h16l-1.500 11h-13zM12 9V4M8 4h8"],["CLAP","Two claps, one command",eo,"M3 12h2M7 8v8M11 4v16M15 8v8M19 10v4"],["WAVE","A palm to the camera is enough",pr,"M4 7h11v10H4zM15 11l5-3v8l-5-3z"],["TICK","Time you can feel",pl,"M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16zM12 8v4.500l3 2"],["PORTS","Every cable, from above",pr,"M9 3v5M15 3v5M6.500 8h11v4a5.500 5.500 0 0 1-11 0zM12 17.500V21"],["CHARGE","It stops at 80, so the battery lasts",eo,"M3 7h15v10H3zM21 10.500v3M14 4v16"],["POWER","Watts, heat and battery",no,"M3 8h15v8H3zM21 11v2M10.500 9.500L8.500 12h3l-2 2.500"],["PODS","Left, right and case",Ku,"M7 4a3.500 3.500 0 0 1 3.500 3.500V20M17 4a3.500 3.500 0 0 0-3.500 3.500V20M7 4a3.500 3.500 0 0 0 0 7M17 4a3.500 3.500 0 0 1 0 7"],["WI-FI","Walk around, find the best spot",pr,"M3 9.500a13 13 0 0 1 18 0M6 13a8.500 8.500 0 0 1 12 0M9 16.300a4.300 4.300 0 0 1 6 0M12 20h.01"],["DISKS","See every read and write",pl,"M4 6h16v12H4zM4 14h16M16.500 16.200h.01"]];var Y0=matchMedia("(hover: none), (pointer: coarse)").matches,$t,Jo,Fs,Q0,ju,om,z0,jo,tf,am,io=0,V0=0,Bs=!1,mr=!0,g_=0,gl=0,Li=i=>440*Math.pow(2,(i-69)/12),Os=Math.random,G0=[{name:"Dawn",by:"Tactile",beat:.62,chords:[[50,57,61,66],[47,54,62,66],[43,55,59,66],[45,57,61,64]],c:["#ff5a1f","#ffe0ae","#2f9df2"]},{name:"Clear Glass",by:"Tactile",beat:.5,chords:[[52,59,63,68],[49,56,64,68],[45,57,61,68],[47,59,63,66]],c:["#2596ee","#eaf8ff","#ffb020"]},{name:"Lid Shut",by:"Tactile",beat:.8,chords:[[45,52,60,64],[41,53,57,64],[48,55,60,64],[43,55,59,62]],c:["#0d1a25","#ff5a1f","#ffb020"]}],Z0=96,W0=0,X0=(i,t,e,n,s)=>{i.gain.setValueAtTime(1e-4,t),i.gain.exponentialRampToValueAtTime(Math.max(n,2e-4),t+e),i.gain.exponentialRampToValueAtTime(1e-4,t+e+s)};function ta(){if($t)return;$t=new AudioContext,Jo=$t.createDynamicsCompressor();let i=ta.m=$t.createGain();i.gain.value=Bs?0:1,Jo.connect(i).connect($t.destination),Fs=$t.createGain(),Fs.gain.value=1e-4,jo=$t.createAnalyser(),jo.fftSize=256,jo.smoothingTimeConstant=.78,tf=new Uint8Array(jo.frequencyBinCount),Fs.connect(jo),Fs.connect(Jo),Q0=$t.createGain(),Q0.connect(Jo);let t=ta.dl=$t.createDelay(1),e=$t.createGain(),n=$t.createBiquadFilter();t.delayTime.value=.41,e.gain.value=.42,n.type="lowpass",n.frequency.value=1700,t.connect(n).connect(e).connect(t),n.connect(Fs),z0=$t.createBuffer(1,$t.sampleRate*3,$t.sampleRate);let s=z0.getChannelData(0),r=0;for(let l=0;l<s.length;l++){let c=Os()*2-1;r=(r+.02*c)/1.02,s[l]=r*2.6+c*.12}let o=(l,c,h,u)=>{let f=$t.createBufferSource(),p=$t.createBiquadFilter(),g=$t.createGain();return f.buffer=z0,f.loop=!0,p.type=u,p.frequency.value=c,p.Q.value=h,g.gain.value=l,f.connect(p).connect(g),f.start(0,Os()*2),[g,p]},[a]=o(Y0?.02:.05,620,.2,"lowpass");a.connect(Jo),[ju,om]=o(0,500,.9,"bandpass"),ju.connect(Jo),Fs.gain.setTargetAtTime(mr?.5:0,$t.currentTime,1.4),io=$t.currentTime+.1,g_=performance.now(),am=setInterval(y_,200)}function y_(){if($t.state!=="running"||document.hidden)return;if(!mr){io=$t.currentTime+.1;return}let i=G0[W0];for(io<$t.currentTime-1&&(io=$t.currentTime+.05),gl+=.2,gl>Z0&&lm(1);io<$t.currentTime+.5;){let t=i.chords[(V0/8|0)%i.chords.length],e=io,n=V0%8;if(n===0&&t.forEach((s,r)=>[-5,6].forEach(o=>{let a=$t.createOscillator(),l=$t.createBiquadFilter(),c=$t.createGain();a.type=r?"triangle":"sine",a.frequency.value=Li(s),a.detune.value=o,l.type="lowpass",l.frequency.setValueAtTime(320,e),l.frequency.linearRampToValueAtTime(900,e+i.beat*4),l.frequency.linearRampToValueAtTime(320,e+i.beat*9),X0(c,e,i.beat*2.5,r?.034:.07,i.beat*7),a.connect(l).connect(c).connect(Fs),a.start(e),a.stop(e+i.beat*10)})),[0,3,5,6].includes(n)&&Os()<.72){let s=t[1+(Os()*3|0)]+(Os()<.5?12:24),r=$t.createOscillator(),o=$t.createGain();r.frequency.value=Li(s),X0(o,e,.012,.045,1.5),r.connect(o),o.connect(Fs),o.connect(ta.dl),r.start(e),r.stop(e+1.7)}io+=i.beat,V0++}}var Xi={get track(){return G0[W0]},get pos(){return gl},get playing(){return mr&&!Bs},get on(){return!!$t},toggle(){ta(),Bs?(K0(!1),mr=!0):mr=!mr,Fs.gain.setTargetAtTime(mr?.5:0,$t.currentTime,.25)},skip:lm,seek(i){gl=i*Z0}};function lm(i){W0=(W0+i+G0.length)%G0.length,gl=0,V0=0}function $0(i){return!$t||Bs||!mr||$t.state!=="running"?null:(jo.getByteFrequencyData(tf),Array.from({length:i},(t,e)=>Math.min(1,tf[1+Math.floor(e/i*9)]/255*(.8+e/i*1.1))))}function K0(i){Bs=i,$t&&ta.m.gain.setTargetAtTime(i?0:1,$t.currentTime,.05),yl()}var J0=()=>Bs;function cm(i){if(!$t||Y0)return;let t=$t.currentTime;ju.gain.setTargetAtTime(i*i*.5,t,.08),om.frequency.setTargetAtTime(260+i*1500,t,.1)}var sm=()=>$t&&!Bs&&!document.documentElement.classList.contains("boot")&&$t.state==="running"&&!document.hidden,rm={},Bn=(i,t,e,n,s="sine",r=0,o=.004)=>{let a=$t.createOscillator(),l=$t.createGain(),c=$t.currentTime+r;a.type=s,a.frequency.setValueAtTime(i,c),a.frequency.exponentialRampToValueAtTime(t,c+e),X0(l,c,o,n,e),a.connect(l).connect(Q0),a.start(c),a.stop(c+e+.05)},Sn=(i,t,e,n,s=1,r="bandpass",o=0,a=.004)=>{let l=$t.createBufferSource(),c=$t.createBiquadFilter(),h=$t.createGain(),u=$t.currentTime+o;l.buffer=z0,c.type=r,c.Q.value=s,c.frequency.setValueAtTime(i,u),c.frequency.exponentialRampToValueAtTime(t,u+a+e),X0(h,u,a,n,e),l.connect(c).connect(h).connect(Q0),l.start(u,Os()*2),l.stop(u+a+e+.05)},v_=[0,2,4,7,9],__={key:()=>{let i=.92+Os()*.16;Sn(3400*i,1800,.035,.9,1.1),Sn(900*i,500,.05,.6,1.4),Bn(170*i,82,.06,.16)},up:()=>{Sn(4300,3e3,.022,.42,1.4),Bn(300,210,.025,.03)},space:()=>{Sn(1500,700,.07,1.1,.9),Bn(120,58,.11,.3)},cog:(i=1)=>{let t=.9+.1*i;Sn(9500,8200,.004,.5,1.6,"bandpass",0,4e-4);for(let[e,n,s]of[[4300,.022,.05],[6870,.016,.034],[10400,.01,.018]])Bn(e*t,e*t*.985,n,s,"sine",0,5e-4)},tick:()=>Sn(5200,3800,.014,.35,2),hover:()=>{Sn(2600,4200,.05,.16,1.2)},pop:()=>Bn(330+Os()*90,760,.07,.09),snap:()=>{Sn(900,260,.12,.6,.8),Bn(210,74,.13,.3),Bn(1240,1240,.2,.018,"triangle",.03)},whoosh:()=>Sn(240,1500,.42,.55,.8,"bandpass",0,.28),sink:()=>Sn(1400,180,.5,.5,.8,"bandpass",0,.2),word:()=>{Y0||Sn(380,1100,.16,.34,.8,"bandpass",0,.07),Bn(96,52,.2,.2,"sine",.1)},plug:()=>{Bn(Li(69),Li(69),.35,.09,"triangle"),Bn(Li(76),Li(76),.7,.09,"triangle",.13)},pods:()=>[62,69,74,78].forEach((i,t)=>Bn(Li(i+12),Li(i+12),.6,.05,"sine",t*.07)),lid:()=>{[[0,1,.9],[.13,.8,1.25]].forEach(([i,t,e])=>{Sn(5200*t,2400*t,.012,1.5*e,2.2,"bandpass",i,.001),Sn(1900*t,900*t,.03,1.1*e,1.6,"bandpass",i+.004,.001),Bn(1500*t,620*t,.022,.16*e,"triangle",i),Bn(230*t,90*t,.05,.26*e,"sine",i)}),Bn(96,40,.16,.34,"sine",.135)},on:()=>[50,57,66,74].forEach((i,t)=>Bn(Li(i),Li(i),1.5,.06,"triangle",t*.035)),smack:()=>{Sn(2600,300,.2,2.2,.5,"lowpass"),Bn(190,38,.34,.8)},shutter:()=>{Sn(4200,2400,.03,.9,1),Sn(2600,1600,.05,.7,1,"bandpass",.075)},paper:()=>Sn(1900+Os()*1500,900,.09,.36,.7),riffle:()=>{for(let i=0;i<9;i++)Sn(2100+i*180,1200,.05,.3,.8,"bandpass",i*.038)}},x_={word:160,whoosh:500,sink:500,tick:24,cog:34,pop:60,snap:90,hover:80,lid:600,on:900};function ue(i,t){if(Y0&&(i==="whoosh"||i==="sink"))return;if($t&&!Bs&&$t.state!=="running"&&!document.hidden){let n=performance.now();$t.resume()?.then?.(()=>performance.now()-n<250&&sm()&&ue(i,t),()=>{});return}if(!sm())return;let e=performance.now();if(!(e-(rm[i]||-1e4)<(x_[i]||0)))if(rm[i]=e,i==="note"){let n=69+v_[t%5]+12*(t/5|0)-12;Bn(Li(n),Li(n),.42,.07,"triangle"),Sn(3800,2600,.02,.3,1.4)}else __[i](t)}var hm=!1,ef=-1,Ju=0,yl=()=>{},nf=()=>!!$t&&$t.state==="running"&&!Bs,um=()=>hm,fm=i=>{yl=i,i()},q0=()=>{!$t||document.hidden||$t.state==="running"||$t.resume()?.then?.(()=>yl(),()=>{})};function M_(i){if((i.type==="pointerdown"||i.type==="keydown")&&(hm=nf()),$t&&$t.state==="running"){let t=performance.now();ef===$t.currentTime&&t-Ju>400?(clearInterval(am),$t.close(),$t=null):t-Ju>400&&(ef=$t.currentTime,Ju=t)}$t||(ta(),$t.onstatechange=()=>{yl(),q0()}),q0(),yl()}["pointerdown","pointerup","mousedown","mouseup","touchend","click","keydown"].forEach(i=>addEventListener(i,M_,{capture:!0,passive:!0}));document.addEventListener("visibilitychange",()=>{$t&&(ef=-1,document.hidden?$t.suspend():q0())});["focus","pageshow"].forEach(i=>addEventListener(i,q0));var Ke=(i,t=document)=>t.querySelector(i),vl=(i,t=document)=>[...t.querySelectorAll(i)],ea=i=>`<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${i}"/></svg>`,na={home:"M4 11l8-7 8 7v9h-5v-6H9v6H4z",shelf:"M4 13l3-8h10l3 8v6H4zM4 13h5l1 3h4l1-3h5",mirror:"M12 4a6 6 0 1 0 0 12 6 6 0 0 0 0-12zM8 20h8",tools:"M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z",prev:"M18 5v14L8 12zM6 5v14",next:"M6 5v14l10-7zM18 5v14",play:"M7 4v16l13-8z",pause:"M8 5v14M16 5v14",bolt:"M13 3L5 13.500h6L10 21l8-11h-6z",vol:"M4 9.500v5h3.500L12 18.500v-13L7.500 9.500zM15.500 9a4 4 0 0 1 0 6M18.200 6.500a7.500 7.500 0 0 1 0 11",pad:"M4 5h16v14H4zM9.300 5v14M14.700 5v14M4 12h16",draw:"M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16z",snap:"M4 5h16v14H4zM12 5v14M12 12h8",lid:"M4 19h16M5 19L9 5h11",cup:"M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2",hand:"M7 12V6.500a1.500 1.500 0 0 1 3 0V11M10 10V4.500a1.500 1.500 0 0 1 3 0V11M13 10V6a1.500 1.500 0 0 1 3 0v6M16 10a1.500 1.500 0 0 1 3 0v4a6 6 0 0 1-6 6c-4 0-5.500-2-8-6.500 1-1 2.300-.8 3 .5",copy:"M8 8h11v12H8zM5 16V4h11",grid:"M5 5h5v5H5zM14 5h5v5h-5zM5 14h5v5H5zM14 14h5v5h-5z",screen:"M3 5h18v11H3zM9 20h6M12 16v4",file:"M6 3h8l4 4v14H6zM14 3v4h4"},b_=i=>`${i/60|0}:${String((i|0)%60).padStart(2,"0")}`;function dm({chapters:i,live:t,mirror:e}){let n=Ke("#notch"),s=Ke("#n-min"),r=Ke("#n-open");s.innerHTML=`<span class="s-l"><i class="art"></i><i class="ic"></i><b class="s-t"></b></span><span class="s-r"><em class="mini">${"<u></u>".repeat(5)}</em><b class="s-v"></b><em class="mt"><u></u></em></span>`,r.innerHTML=`<div class="n-top"><div class="tabs" role="tablist" aria-label="Notch">${["home","shelf","mirror","tools"].map(w=>`<button role="tab" type="button" data-t="${w}" aria-label="${w[0].toUpperCase()+w.slice(1)}">${ea(na[w])}</button>`).join("")}</div><span class="n-st"><span id="n-ang"></span><b id="n-bat"></b><i class="bat"><u></u></i></span></div>
  <div class="tab" data-p="home"><div class="pl"><i class="art big-art"></i><div class="pl-r"><b id="p-t"></b><span id="p-a"></span><button type="button" class="seek" aria-label="Skip ahead or back in the tune"><u></u></button><div class="ctl"><button type="button" data-c="prev" aria-label="Previous">${ea(na.prev)}</button><button type="button" data-c="play" aria-label="Play or pause"></button><button type="button" data-c="next" aria-label="Next">${ea(na.next)}</button><em class="mini">${"<u></u>".repeat(5)}</em></div></div></div><nav class="ch" aria-label="Chapters">${i.map(([w,L])=>`<a href="#${w}">${L}</a>`).join("")}</nav></div>
  <div class="tab" data-p="shelf"><a class="fl" data-dl href="https://github.com/RaksaOC/Tactile/releases/latest"><img src="/assets/mark-light.svg" alt="" width="69" height="60"><b>Tactile.dmg</b></a><a class="fl" href="https://github.com/RaksaOC/Tactile"><i>${ea(na.file)}</i><b>Source code</b></a><p>Files wait here.<br>Take one.</p></div>
  <div class="tab" data-p="mirror"><canvas width="460" height="220" aria-hidden="true"></canvas><p>This page, mirrored.<br>On your Mac, it's you.</p></div>
  <div class="tab" data-p="tools"><div class="tm"><button type="button" id="tm" aria-label="Start or stop the timer"><svg viewBox="0 0 100 100"><circle cx="50" cy="50" r="43"/><circle class="v" cx="50" cy="50" r="43" pathLength="100" stroke-dasharray="100 100" transform="rotate(-90 50 50)"/></svg><b>Timer</b></button></div><dl id="n-live"></dl></div>`;let o=vl("[role=tab]",r),a=vl(".tab",r),l=vl(".art",n),c=vl(".mini",n),h=Ke("canvas",r),u=h.getContext("2d"),f="home",p=!1,g=null,y="",m="",d=w=>{f=w,o.forEach(L=>L.setAttribute("aria-selected",L.dataset.t===w)),a.forEach(L=>{let v=L.dataset.p===w;L.classList.toggle("on",v),L.inert=!v})};d("home"),o.forEach(w=>w.addEventListener("click",()=>{d(w.dataset.t),ue("tick")}));let R=w=>{w!==p&&(p=w,n.classList.toggle("open",w),s.setAttribute("aria-expanded",w),s.inert=w,r.inert=!w,ue(w?"pop":"hover"))};vl("[data-c]",r).forEach(w=>w.addEventListener("click",()=>{let L=w.dataset.c;L==="play"?Xi.toggle():Xi.skip(L==="next"?1:-1),Ke("#mute").setAttribute("aria-pressed",J0())})),Ke(".seek",r).addEventListener("click",w=>{let L=w.currentTarget.getBoundingClientRect();Xi.seek(Math.max(0,Math.min(1,(w.clientX-L.left)/L.width)))});let _=0,M=60,C=Ke("#tm");C.addEventListener("click",()=>{_=_?0:performance.now()+M*1e3,ue("snap")});let A=null;return navigator.getBattery?.().then(w=>A=w).catch(()=>{}),{set:R,get open(){return p},get busy(){return!!g},status(w){let L=w?w.k:"";if(L!==y&&(y=L,n.classList.toggle("st",!!w),w&&(Ke(".ic",s).innerHTML=ea(na[w.ic]),s.classList.remove("sw"),s.offsetWidth,s.classList.add("sw"))),g=w,!w)return;let v=Ke(".s-t",s),x=Ke(".s-v",s),U=String(w.v??"");v.textContent!==w.t&&(v.textContent=String(w.t)),x.textContent!==U&&(x.textContent=U),s.style.setProperty("--c",w.c||"#ffb020"),Ke(".mt",s).style.display=w.m==null?"none":"",w.m!=null&&(Ke(".mt u",s).style.transform=`scaleX(${w.m.toFixed(3)})`)},step(w,L,v){let x=Xi.track;l[0]._t!==x&&(l.forEach(at=>{at._t=x,at.style.background=`radial-gradient(circle at 78% 18%,${x.c[2]},transparent 55%),radial-gradient(circle at 60% 55%,${x.c[1]},transparent 48%),${x.c[0]}`}),Ke("#p-t").textContent=x.name,Ke("#p-a").textContent=x.by);let U=$0(5);if(c.forEach(at=>[...at.children].forEach((J,dt)=>{let G=U?.2+U[dt]*.95:.16;J._v=(J._v||0)+(G-(J._v||0))*Math.min(1,L*16),J.style.transform=`scaleY(${J._v.toFixed(3)})`})),_){let at=(_-w)/1e3;at<=0&&(_=0,ue("pods")),Ke("b",C).textContent=b_(Math.max(0,at)),Ke(".v",C).setAttribute("stroke-dasharray",`${Math.max(0,at/M)*100} 100`)}else Ke("b",C).textContent!=="1:00"&&(Ke("b",C).textContent="1:00",Ke(".v",C).setAttribute("stroke-dasharray","100 100"));if(!p)return;let z=Xi.playing&&Xi.on?"pause":"play";z!==m&&(m=z,Ke("[data-c=play]",r).innerHTML=ea(na[z])),Ke(".seek u",r).style.transform=`scaleX(${(Xi.pos/Z0).toFixed(4)})`;let Z=t();Ke("#n-ang").textContent=String(Z[0][1]);let $=A?A.level:.86;if(Ke("#n-bat").textContent=Math.round($*100)+"%",Ke(".bat u",r).style.width=$*100+"%",f==="tools"){let at=Z.map(([dt,G,_t])=>`<div><dt>${dt}</dt><dd>${G}</dd><i><u style="width:${Math.round(_t*100)}%"></u></i></div>`).join(""),J=Ke("#n-live");J._h!==at&&(J._h=at,J.innerHTML=at)}if(f==="mirror"&&e()){u.save(),u.translate(460,0),u.scale(-1,1);let at=Math.max(460/v.width,220/v.height),J=v.width*at,dt=v.height*at;u.drawImage(v,(460-J)/2,(220-dt)/2,J,dt),u.restore()}}}}var us='-apple-system,"SF Pro Text","Helvetica Neue",Arial,sans-serif',S_=`Archivo,${us}`,Be="#0b0c0d",fe="#ff5a1f",Me="#ffb020",ti="#ffe7c4",sn="#6cc4ff",Gn="#a6aaae",E_="#3a3e42",Yi=2048,sf=1331,ve=1024,xi=Math.PI*2,pn=(i,t=0,e=1)=>Math.min(e,Math.max(t,i)),te=(i,t,e)=>pn((i-t)/(e-t)),Ue=(i,t,e)=>i+(t-i)*e,Ln=i=>i*i*(3-2*i),hs=i=>1-Math.pow(1-i,4),qi=i=>1+2.4*Math.pow(i-1,3)+1.4*Math.pow(i-1,2),S,ei=(i,t,e,n,s)=>{S.beginPath(),S.roundRect(i,t,e,n,s)},zt=(i,t,e,n,s,r)=>{ei(i,t,e,n,s),S.fillStyle=r,S.fill()},Re=(i,t,e,n,s="rgba(11,12,13,.93)",r=56)=>{S.save(),S.shadowColor="rgba(0,20,40,.42)",S.shadowBlur=80,S.shadowOffsetY=32,zt(i,t,e,n,r,s),S.restore()},jt=(i,t,e,n,s="#fff",r="left",o=S_,a=850)=>{S.font=`${a} ${n}px ${o}`,S.fillStyle=s,S.textAlign=r,S.textBaseline="middle",S.fillText(i,t,e)},qe=(i,t,e,n,s=Gn,r="left")=>jt(i,t,e,n,s,r,us,600),en=(i,t,e,n)=>{S.beginPath(),S.arc(i,t,Math.max(0,e),0,xi),S.fillStyle=n,S.fill()},gr=(i,t,e,n,s,r=1,o="#26282b")=>{S.lineCap="round",S.lineWidth=n,o&&(S.beginPath(),S.arc(i,t,e,0,xi),S.strokeStyle=o,S.stroke()),r>.002&&(S.beginPath(),S.arc(i,t,e,-Math.PI/2,-Math.PI/2+xi*r),S.strokeStyle=s,S.stroke())},Hs=(i,t,e,n,s,r=1.9)=>{let o=dn.find(a=>a[0]===i);S.save(),S.translate(t-n/2,e-n/2),S.scale(n/24,n/24),S.strokeStyle=s,S.lineWidth=r,S.lineJoin=S.lineCap="round",S.stroke(new Path2D(o[3])),S.restore()},ks=(i,t,e,n,s=22,r=0)=>{S.save(),ei(i,t,e,n,s),S.clip();let o=S.createLinearGradient(0,t,0,t+n);(r?["#0f2f57","#3f9bea","#bfe6ff","#fff3d6"]:[sn,ti,Me,fe]).forEach((a,l)=>o.addColorStop([0,.5,.72,1][l],a)),S.fillStyle=o,S.fillRect(i,t,e,n),en(i+e*.36,t+n*.44,n*.12,"#fff6dd"),S.fillStyle="#0b2b3d",S.beginPath(),S.ellipse(i+e*.4,t+n*1.1,e*.62,n*.34,0,0,xi),S.fill(),S.restore()},_l=(i,t,e,n,s,r)=>{Re(i,t,e,n,"#fbfaf7",28),S.save(),ei(i,t,e,n,28),S.clip(),S.fillStyle="#efece5",S.fillRect(i,t,e,60),["#ff5f57","#febc2e","#28c840"].forEach((o,a)=>en(i+36+a*32,t+30,10,o)),qe(s,i+e/2,t+31,24,"#5b5f63","center"),r?.(i,t+60,e,n-60),S.restore()},xl=(i,t,e,n,s="#d9d5cb",r=46)=>{for(let o=0;o<n;o++)zt(i,t+o*r,e*[1,.86,.94,.6][o%4],18,9,s)},j0=(i,t,e,n,s=5,r=Me,o=.15)=>{for(let a=0;a<s;a++){let l=.2+.8*Math.abs(Math.sin(n*(3.4+a%4*1.3)+a*2));zt(i+a*e*o*1.8,t-e*l/2,e*o,e*l,e*o*.5,r)}},rf=(i,t,e)=>zt(ve-i/2,-60,i,t+60,e,"#000");var jn=(i,t)=>i%t,w_=i=>`rgb(${Math.round(Ue(120,255,i))},${Math.round(Ue(80,206,i))},${Math.round(Ue(60,160,i))})`,T_={TOUCH(i){let t=jn(i,4.8),e=[[0,...Ii(1)],[1,...Ii(5)],[1.9,...Ii(0)],[2.7,.943,.66],[3.5,.943,.26],[4.3,...Ii(1)],[9,...Ii(1)]],n=e.findIndex(g=>g[0]>t),s=e[n-1],r=e[n],o=Ln(pn((t-s[0])/(r[0]-s[0]-.3))),a=Ue(s[1],r[1],o),l=Ue(s[2],r[2],o),c=a>.89?"right":null,h=1380,u=h*.567,f=ve-h/2,p=690-u/2;Re(f,p,h,u,"rgba(255,240,220,.62)",76),dl(S,f,p,h,u,{hot:c?-1:[1,5,0,1,1,1][[0,1,1.9,2.7,3.5,4.3].findLastIndex(g=>t>g+.35)]??1,edge:c,tapped:-1,vol:c?pn(1.05-l*.95):.4,light:.8,seek:.3,song:"Dawn"}),en(f+a*h,p+l*u,24,"#fff"),S.lineWidth=8,S.strokeStyle=Be,S.stroke()},NOTCH(i){let t=qi(te(i,.1,.6)),e=Ue(230,1420,t),n=Ue(50,500,t);if(rf(e,n,Ue(24,84,pn(t))),t<.7)return;S.globalAlpha=te(i,.35,.7);let s=ve-640,r=S.createLinearGradient(s,120,s+300,420);r.addColorStop(0,fe),r.addColorStop(1,Me),zt(s,118,310,310,56,r),jt("Dawn",s+362,168,66),qe("Tactile",s+362,230,36),zt(s+362,290,420,14,7,"#333"),zt(s+362,290,420*pn(.3+i*.03),14,7,"#fff"),S.fillStyle="#fff";for(let[o,a]of[[s+400,-1],[s+616,1]])S.beginPath(),S.moveTo(o-20*a,350),S.lineTo(o+20*a,376),S.lineTo(o-20*a,402),S.fill();zt(s+486,350,15,52,5,"#fff"),zt(s+514,350,15,52,5,"#fff"),[[sn,.56],[ti,.45],[fe,.63]].forEach(([o,a],l)=>{let c=s+900+l*160;gr(c,230,58,17,o,a*hs(te(i,.5,1.3))),jt(Math.round(a*100),c,232,42,"#fff","center")}),j0(s+860,376,74,i,13,Me,.18),S.globalAlpha=1},FIND(i){let t=[["saf",[["SNAP","Safari","App",sn],["LIGHT","Safe travels.pdf","File",fe],["ALARM","Privacy & Safety","Settings",E_]]],["18% of 240",[["","43.2","Copy",Me]]],["timer 10",[["TICK","Start a 10 minute timer","Timer",fe],["AWAKE","Stay awake for 10 minutes","Awake",Me]]]],e=(i/2.4|0)%3,n=jn(i,2.4),[s,r]=t[e],o=Math.min(s.length,Math.floor(te(n,.1,.8)*(s.length+.99))),a=qi(te(n,.8,1.1)),l=r.length===1,c=l?200:r.length*132,h=404,u=300;Re(h,u,1240,170+(a>0?Math.max(0,c+34)*pn(a):0),"rgba(11,12,13,.93)",72),Hs("FIND",h+92,u+85,66,fe,2.6),jt(s.slice(0,o)||"Apps, files, sums\u2026",h+160,u+88,68,o?"#fff":"#5b5f63","left",us,650),o&&n%.8<.5&&(S.font=`650 68px ${us}`,zt(h+168+S.measureText(s.slice(0,o)).width,u+50,6,74,3,fe)),S.globalAlpha=te(n,.85,1.05),S.globalAlpha>0&&r.forEach(([f,p,g,y],m)=>{let d=u+170+m*132,R=l?200:124;if(m||zt(h+24,d,1192,R,44,"rgba(255,90,31,.42)"),l){jt(p,h+74,d+104,130,"#fff"),qe(g,h+1160,d+104,42,"#ffe2d2","right");return}zt(h+52,d+20,84,84,24,y),Hs(f,h+94,d+62,52,y===Me?Be:"#fff",2.2),jt(p,h+170,d+64,48,"#fff","left",us,680),qe(g,h+1160,d+64,36,m?Gn:"#ffe2d2","right")}),S.globalAlpha=1},SWITCHER(i){let t=jn(i,4.4),e=t<.5?0:Math.min(3,1+Math.floor((t-.5)/.7)),n=Ln(te(t,2.95,3.35)),s=["Trip","Notes","Beach","Mail","Plan","Music"],r=a=>[318+a%3*482,266+(a/3|0)*372,448,280],o=(a,[l,c,h,u])=>{if(a===2||a===5)ks(l,c,h,u,24,a===5?1:0);else{zt(l,c,h,u,24,a===1?ti:"#fbfaf7"),zt(l+h*.08,c+u*.16,h*.44,u*.1,u*.05,a===3?fe:a===4?sn:Be);for(let f=0;f<4;f++)zt(l+h*.08,c+u*(.38+f*.13),h*[.84,.7,.78,.48][f],u*.055,u*.03,"#d3cec2")}};if(S.globalAlpha=1-n,Re(264,212,1520,800,"rgba(11,12,13,.9)",80),s.forEach((a,l)=>{let c=r(l);l===e&&(zt(c[0]-20,c[1]-20,c[2]+40,c[3]+96,44,"rgba(255,90,31,.5)"),S.lineWidth=7,S.strokeStyle=fe,ei(c[0]-20,c[1]-20,c[2]+40,c[3]+96,44),S.stroke()),o(l,c),qe(a,c[0]+c[2]/2,c[1]+c[3]+40,38,l===e?"#fff":Gn,"center")}),[["\u2325",ve-130,t>.2&&t<2.95],["Tab",ve+70,[.5,1.2,1.9].some(a=>t>a&&t<a+.22)]].forEach(([a,l,c])=>{let h=a==="Tab"?230:130;zt(l-h/2,1066+(c?8:0),h,124,34,c?fe:Be),jt(a,l,1130+(c?8:0),58,"#fff","center",us,750)}),S.globalAlpha=1,n>0){let a=r(3),l=[264,160,1520,1010];o(3,a.map((c,h)=>Ue(c,l[h],n)))}},SLAP(i){let t=jn(i,2.6),e=t>.5,n=te(t,.5,1.5);if(e)for(let o=0;o<3;o++)S.beginPath(),S.arc(1560,700,hs(pn(n-o*.1))*1300,0,xi),S.lineWidth=50*(1-n),S.strokeStyle=[Me,fe,ti][o],S.globalAlpha=1-n,S.stroke(),S.globalAlpha=1;Re(440,470,1168,430);let s=S.createLinearGradient(500,530,810,840);s.addColorStop(0,fe),s.addColorStop(1,Me),zt(496,526,318,318,50,s),jt(e?"Paused":"Dawn",872,606,92),qe(e?"One slap, 1.9 g":"Tactile",874,694,42),e?(zt(874,756,26,76,8,Me),zt(918,756,26,76,8,Me)):j0(874,794,80,i,14,Me,.2);let r=Math.sin(te(t,.38,.7)*Math.PI);S.save(),S.translate(1700-r*170,690),S.rotate(-.35-r*.3),Hs("SLAP",0,0,330,"#fff",1.6),S.restore()},KNOCK(i){let t=jn(i,3.4),e=[.2,.45,.9,1.15,1.6],n=e.filter(r=>t>r).length,s=t>1.95;Re(424,410,1200,540),e.forEach((r,o)=>{let a=o<n,l=te(t,r,r+.4),c=584+[0,160,440,600,880][o];a&&l<1&&(S.globalAlpha=1-l,gr(c,600,46+l*90,10,Me,1,null),S.globalAlpha=1),en(c,600,46,a?s?"#35d07f":Me:"#2b2e31")}),jt(s?"Unlocked":"Knock, knock",ve,800,96,"#fff","center")},HINGE(i,t){let e=t.lid,n=e*Math.PI/180,s=760,r=960;S.beginPath(),S.moveTo(s,r),S.arc(s,r,470,0,-n,!0),S.closePath();let o=S.createRadialGradient(s,r,40,s,r,480);o.addColorStop(0,"rgba(255,176,32,.95)"),o.addColorStop(1,"rgba(255,90,31,.55)"),S.fillStyle=o,S.fill(),S.lineCap="round",S.lineWidth=46,S.strokeStyle="#fff",S.beginPath(),S.moveTo(s+600,r),S.lineTo(s,r),S.lineTo(s+Math.cos(n)*600,r-Math.sin(n)*600),S.stroke(),jt(Math.round(e)+"\xB0",1130,620,330),qe("Volume follows the lid",1150,830,42,ti)},CLEAN(i){let t=[["Old backup.zip",47,fe],["Everything old.zip",44,Me],["Installer (7).dmg",22,sn],["Windows.iso",6,ti]],e=jn(i,5.2),n=Math.min(3,e/1.3|0),s=Ln(te(e%1.3,.6,1.2)),r=240+t.slice(0,n).reduce((o,a)=>o+a[1],0)+Math.round(t[n][1]*s);for(let o=Math.min(3,n+2);o>=n;o--){let a=o-n-(o>n?s:0),l=o===n?s:0;S.save(),S.translate(ve+330-l*1500,700+Math.max(0,a)*30),S.rotate(-l*.35+Math.max(0,a)*.04*(o%2?1:-1)),S.scale(1-Math.max(0,a)*.05,1-Math.max(0,a)*.05),Re(-280,-350,560,700,"#fffaf0",60),S.save(),ei(-280,-350,560,700,60),S.clip(),S.fillStyle=t[o][2],S.fillRect(-280,-350,560,350),S.restore(),zt(-75,-270,150,195,22,"rgba(255,255,255,.92)"),jt(t[o][1],-230,118,170,Be);let c=S.measureText(t[o][1]).width;jt("GB",-212+c,152,60,Be),qe(t[o][0],-228,256,42,Be),l>.05&&(S.globalAlpha=pn(l*4),zt(40,-310,200,88,44,Be),jt("BIN",140,-264,44,"#fff","center")),S.restore()}jt(r,250,610,300),jt("GB free",262,800,92,ti)},SNAP(i){let t=jn(i,3.8),e=qi(te(t,1,1.45)),n=qi(te(t,1.5,1.95)),s=(l,c,h)=>l.map((u,f)=>Ue(u,c[f],h)),r=s([360,330,860,640],[20,74,996,1230],e),o=s([960,480,800,620],[1032,74,996,1230],n);_l(...o,"Photos",(l,c,h,u)=>{let p=(h-72)/2;for(let g=0;g<6;g++)g%3===1?zt(l+24+g%2*(p+24),c+24+(g/2|0)*(p*.68+24),p,p*.68,22,[Me,Be,sn][g/2|0]):ks(l+24+g%2*(p+24),c+24+(g/2|0)*(p*.68+24),p,p*.68)}),_l(...r,"Notes",(l,c,h)=>{jt("Weekend",l+56,c+90,78,Be),xl(l+56,c+180,h-140,9)});let a=A_(t);if(a>0){Re(ve-480,70-260*(1-hs(a)),960,210,"rgba(11,12,13,.92)",44);for(let l=0;l<4;l++){let c=ve-440+l*226,h=104-260*(1-hs(a)),u=l===1;if(l===0&&zt(c,h,200,142,20,"#3a3d41"),l===1&&(zt(c,h,96,142,18,fe),zt(c+104,h,96,142,18,"#3a3d41")),l===2&&(zt(c,h,128,142,18,"#3a3d41"),zt(c+136,h,64,142,18,"#3a3d41")),l===3)for(let f=0;f<4;f++)zt(c+f%2*104,h+(f>>1)*75,96,67,16,"#3a3d41")}}},SCROLL(i){let t=(Math.sin(i*1.3)*.5+.5)*900,e=Math.cos(i*1.3);_l(300,170,900,1020,"Reading",(s,r,o)=>{S.save(),S.translate(0,-t),ks(s+50,r+50,o-100,420),jt("Long read",s+50,r+560,84,Be),xl(s+50,r+650,o-100,9),ks(s+50,r+1100,o-100,420,22,1),xl(s+50,r+1580,o-100,9),S.restore(),zt(s+o-26,r+30+t*.62,12,240,6,"#b9b5aa")}),Re(1390,330,380,660,"#f6f4ef",190),S.lineWidth=8,S.strokeStyle="#d9d5cb",S.beginPath(),S.moveTo(1580,340),S.lineTo(1580,620),S.stroke(),zt(1546,420,68,160,34,Be),zt(1558,480+Math.sin(i*9)*26*Math.abs(e),44,40,14,fe),S.fillStyle=fe;let n=e>0?1:-1;S.beginPath(),S.moveTo(1580,800+60*n),S.lineTo(1530,800-10*n),S.lineTo(1630,800-10*n),S.fill()},MIX(i){let t=[["TUNE","Music",fe,n=>Ue(.9,.22,Ln(te(n,.8,1.5)))+Ln(te(n,3.2,3.9))*.68],["WAVE","Call",sn,n=>Ue(.55,1,Ln(te(n,1.2,1.9)))-Ln(te(n,3.2,3.9))*.45],["SWITCHER","Browser",Me,()=>.62],["KNOCK","Game",ti,n=>Ue(.7,0,Ln(te(n,2.1,2.5)))+Ln(te(n,3.2,3.9))*.7]],e=jn(i,4.4);Re(304,200,1440,980,"rgba(11,12,13,.93)",84),t.forEach(([n,s,r,o],a)=>{let l=326+a*242,c=pn(o(e)),h=880,u=c<.02;S.globalAlpha=u?.45:1,zt(364,l-66,132,132,38,r),Hs(n,430,l,80,a>1?Be:"#fff",2.1),jt(s,540,l-40,54),jt(u?"Off":Math.round(c*100)+"%",1420,l-40,50,u?Gn:r,"right"),zt(540,l+16,h,44,22,"#26292c"),c>.03&&zt(540,l+16,Math.max(44,h*c),44,22,r),en(540+Math.max(22,h*c-22),l+38,34,"#fff"),S.globalAlpha=1,j0(1500,l,130,u?0:i+a*3,5,u?"#26292c":r,.15*(.6+c*.4))})},TUNE(i){let t=[["More bass",[.95,.85,.6,.25,0,-.1,0,.1,.15,.2]],["Clear voices",[-.6,-.45,-.2,.1,.45,.7,.75,.5,.2,0]],["Late night",[-.7,-.4,0,.3,.4,.35,.2,-.1,-.4,-.7]]],e=i/2,n=Math.floor(e)%3,s=qi(te(e%1,0,.3)),r=t[n][1].map((u,f)=>Ue(t[(n+2)%3][1][f],u,s)),o=390,a=700,l=u=>[o+u*141,a-r[u]*250];Re(284,210,1480,960,"rgba(11,12,13,.93)",84),jt(t[n][0],350,318,84),j0(1560,318,100,i,6,fe,.16),[-250,0,250].forEach(u=>zt(o,a+u-1,1269,u?2:4,1,"#33373b"));let c=()=>{S.moveTo(...l(0));for(let u=0;u<9;u++){let[f,p]=l(u),[g,y]=l(u+1),m=(f+g)/2;S.bezierCurveTo(m,p,m,y,g,y)}},h=S.createLinearGradient(0,440,0,960);h.addColorStop(0,"rgba(255,90,31,.75)"),h.addColorStop(1,"rgba(255,176,32,.06)"),S.beginPath(),c(),S.lineTo(o+1269,970),S.lineTo(o,970),S.closePath(),S.fillStyle=h,S.fill(),S.beginPath(),c(),S.lineWidth=14,S.lineCap="round",S.strokeStyle=Me,S.stroke(),["32","64","125","250","500","1K","2K","4K","8K","16K"].forEach((u,f)=>{en(...l(f),26,"#fff"),qe(u,o+f*141,1070,36,Gn,"center")})},COPY(i){let t=[["photo","Sunset","Image, just now"],[Me,"#FFB020","Colour, 1 min"],[sn,"github.com/Tactile","Link, 4 min"],["#7d868d","Meeting moved to 3:30","Text, 9 min"],[fe,"Two files","Finder, 12 min"]],e=(i/.75|0)%5;Re(484,150,1080,1060),qe("Search clipboard",560,226,42),zt(520,280,1008,3,1,"#2b2e31"),t.forEach(([n,s,r],o)=>{let a=306+o*174;o===e&&zt(512,a,1024,162,40,fe),n==="photo"?ks(542,a+21,176,120,24):zt(542,a+21,176,120,24,o===e&&n===fe?Be:n),jt(s,760,a+60,48,"#fff","left",us,720),qe(r,760,a+114,34,o===e?"#ffe2d2":Gn),qe("\u2318"+(o+1),1496,a+82,36,o===e?"#fff":"#6b7075","right")})},STATS(i){let t=e=>.3+.22*Math.sin(e*.5)+.2*Math.sin(e*.19+1)+.12*Math.sin(e*1.3);Re(300,210,920,420),Re(1260,210,490,420),Re(300,670,460,420),Re(800,670,950,420),jt("CPU",360,280,46,Me),jt(Math.round(t(i*5+24)*60)+"%",1160,282,70,"#fff","right");for(let e=0;e<26;e++){let n=t(i*5+e)*240;zt(360+e*31,590-n,20,n,10,e>22?fe:Me)}gr(1505,440,120,38,sn,.62),jt("18",1505,430,84,"#fff","center"),qe("GB used",1505,492,30,Gn,"center"),jt("48\xB0",530,860,170,"#fff","center"),qe("Cool and quiet",530,990,38,Gn,"center"),jt("Network",860,742,46,sn),[[sn,1.7,0],[fe,2.3,60]].forEach(([e,n,s])=>{S.beginPath();for(let r=0;r<=60;r++){let o=950+s-Math.abs(Math.sin(r*.21*n+i*2)*Math.sin(r*.07+i))*130;r?S.lineTo(860+r*13.8,o):S.moveTo(860,o)}S.lineWidth=9,S.lineJoin="round",S.strokeStyle=e,S.stroke()})},WIDGETS(i,t){let e=t.widgets.filter(o=>o.complete&&o.naturalWidth),n=e.filter(o=>o.naturalWidth>500),s=e.filter(o=>o.naturalWidth<=500);[[n[0],236,150],[s[0],996,150],[s[1],1376,150],[s[2],236,520],[n[1],616,520],[s[3],1376,520],[s[4],236,890],[s[5],616,890],[n[2],996,890]].forEach(([o,a,l],c)=>{if(!o)return;let h=qi(te(i,c*.09,c*.09+.45)),u=o.naturalWidth>500?720:340;h<=0||(S.save(),S.translate(a+u/2,l+170),S.scale(h,h),S.drawImage(o,-u/2,-170,u,340),S.restore())})},AWAKE(i){let t=5040-(i|0),e=n=>String(n).padStart(2,"0");Re(424,330,1200,700,ti,90),S.save(),S.translate(660,700),zt(-150,-90,270,250,70,Be),S.lineWidth=38,S.strokeStyle=Be,S.beginPath(),S.arc(130,20,62,-1.4,1.4),S.stroke(),S.lineWidth=20,S.lineCap="round";for(let n=0;n<3;n++){S.globalAlpha=.35+.35*Math.sin(i*2+n),S.strokeStyle=fe,S.beginPath();for(let s=0;s<12;s++)S.lineTo(-90+n*74+Math.sin(s*.6+i*3+n)*14,-130-s*13);S.stroke()}S.restore(),jt(`${t/3600|0}:${e((t/60|0)%60)}:${e(t%60)}`,900,650,140,Be),qe("left awake, lid shut",918,778,46,"#6b5a40")},QUICK(i){let t=jn(i,2.4),e=hs(te(t,.3,.42)),n=Ln(te(t,.3,1.5));[[200,e,"Tactile",fe],[1064,n,"Before","#7d868d"]].forEach(([s,r,o,a])=>{zt(s,220,784,780,44,"rgba(255,255,255,.16)"),r>0&&(S.save(),S.translate(s+392,610),S.scale(Ue(.3,1,r),Ue(.3,1,r)),S.globalAlpha=r,_l(-340,-330,680,660,"Window",(l,c,h)=>{ks(l+40,c+40,h-80,290),xl(l+40,c+380,h-80,4)}),S.restore()),zt(s+40,1050,704,26,13,"rgba(255,255,255,.25)"),zt(s+40,1050,704*r,26,13,a),jt(o,s+40,1130,62)})},ALARM(i){let t=Math.sin(i*11)>0;S.fillStyle=t?"#ff2d14":"#8c0f04",S.fillRect(0,0,Yi,sf);for(let e=0;e<4;e++){let n=(i*.8+e/4)%1;S.globalAlpha=1-n,gr(ve,560,150+n*700,18,"#fff",1,null)}S.globalAlpha=1,S.save(),S.translate(ve,540),S.rotate(Math.sin(i*30)*.18),Hs("ALARM",0,0,430,"#fff",1.9),S.restore(),jt("DON\u2019T TOUCH",ve,1010,190,"#fff","center")},LIGHT(i){let t=Ln(.5+.5*Math.sin(i*1.1+1));S.fillStyle=`rgba(4,8,20,${.88*(1-t)})`,S.fillRect(0,0,Yi,sf);let e=200;S.save(),S.translate(ve,560),S.rotate(i*.3);for(let n=0;n<12;n++)S.rotate(xi/12),zt(-16,-e-60-90*t,32,20+90*t,16,Me);S.restore(),en(ve,560,e,t>.35?Me:ti),t<.98&&(S.save(),S.beginPath(),S.arc(ve,560,e,0,xi),S.clip(),en(ve+95+t*420,500,e*.94,"#0a1a30"),S.restore()),jt(Math.round(3+t*t*640)+" lux",ve,1e3,170,"#fff","center")},WEIGH(i){let t=1-Math.exp(-i*3)*Math.cos(i*9),e=700-420*(1-Math.min(1,te(i,0,.35)**2));Re(474,830,1100,220,"#f3f5f7",70),jt((184.2*pn(t,0,1.2)).toFixed(1),1080,942,150,Be,"right"),jt("g",1110,962,90,"#7d868d");let n=S.createRadialGradient(960,e-110,20,ve,e-40,190);n.addColorStop(0,"#ffd27a"),n.addColorStop(1,"#ff7a1a"),en(ve,e-50+4,180,n),S.save(),S.translate(ve+10,e-226),S.rotate(-.5),S.beginPath(),S.ellipse(60,0,74,30,0,0,xi),S.fillStyle="#2f8f4e",S.fill(),S.restore()},CLAP(i){let t=jn(i,3),e=62;Re(264,330,1520,700);for(let s=0;s<e;s++){let r=s/e,o=te(t,0,1.6),a=Math.exp(-((r-.35)**2)*900)+Math.exp(-((r-.55)**2)*900),l=20+(r<o?a*340+20*Math.abs(Math.sin(s*2.1)):0);zt(330+s*22.6,620-l/2,13,l,6,a>.2&&r<o?fe:"#5b5f63")}let n=t>1.7;jt(n?"Two claps. Lights off.":"Listening",ve,910,82,n?Me:Gn,"center")},WAVE(i){let t=jn(i,2.8),e=Ln(te(t,.7,1.5));S.save(),ei(300,190,1448,960,60),S.clip(),ks(300-e*1448,190,1448,960,0),ks(1748-e*1448,190,1448,960,0,1),S.restore(),S.lineWidth=12,S.strokeStyle="#fff",ei(300,190,1448,960,60),S.stroke();let n=Ue(1500,560,Ln(te(t,.5,1.5)));S.save(),S.globalAlpha=1-te(t,1.5,1.9),S.translate(n,720),S.rotate(Math.sin(t*5)*.12),en(0,0,200,"rgba(11,12,13,.55)"),Hs("SLAP",0,0,260,"#fff",1.7),S.restore()},TICK(i){let t=1500-(i*1|0),e=t/1500,n=i%1;gr(ve,690,400,62,fe,e,"rgba(255,255,255,.22)");for(let s=0;s<60;s++)S.save(),S.translate(ve,690),S.rotate(s/60*xi),zt(-4,-318,8,s%5?22:44,4,"rgba(255,255,255,.6)"),S.restore();S.save(),S.translate(ve,690),S.rotate(t%60/60*-xi+(1-hs(n))*.1),zt(-7,-318,14,90,7,Me),S.restore(),jt(`${t/60|0}:${String(t%60).padStart(2,"0")}`,ve,700,210,"#fff","center")},PORTS(i){Re(624,330,800,560,"#c9ced3",44),zt(694,370,660,280,24,"#15171a"),zt(864,680,320,180,22,"#b4bac0"),[[0,90,fe,"Charger","140 W"],[0,330,sn,"Fast disk","40 Gb/s"],[1,110,Me,"Display","4K, 60 Hz"],[1,370,ti,"Camera card","128 GB"]].forEach(([n,s,r,o,a],l)=>{let c=hs(te(i,.2+l*.22,.7+l*.22)),h=330+s,u=n?1424:624,f=n?1:-1,p=u+f*Ue(320,60,c);if(c<=0)return;S.globalAlpha=c,S.lineWidth=22,S.lineCap="butt",S.strokeStyle=r,S.beginPath(),S.moveTo(u+f*170,h),S.lineTo(p-f*40,h),S.stroke(),en(u+f*(170-i*120%150),h,10,"#fff"),zt(n?u-6:u-64,h-24,70,48,14,"#f4f4f2"),Re(n?u+150:u-530,h-84,380,168,void 0,40);let g=n?u+190:u-490;jt(o,g,h-28,46,"#fff","left",us,720),qe(a,g,h+32,38,r===ti?ti:r),S.globalAlpha=1})},CHARGE(i){let t=jn(i,5),e=Ln(te(t,.2,2.6)),n=Ue(.34,.8,e),s=e>=1,r=304,o=480,a=1360,l=440,c=r+24+(a-48)*.8;Re(224,190,1600,900,"rgba(11,12,13,.93)",90),jt(Math.round(n*100)+"%",r,340,190),qe(s?"Holding. Runs from the charger":"Charging to 80%",1744,272,46,s?Me:Gn,"right"),zt(r,o,a,l,110,"#26292c"),zt(r+a+20,o+140,36,160,18,"#26292c"),S.save(),ei(r+24,o+24,a-48,l-48,88),S.clip();let h=S.createLinearGradient(r,0,r+a,0);if(h.addColorStop(0,fe),h.addColorStop(1,Me),S.fillStyle=h,S.fillRect(r+24,o+24,(a-48)*n,l-48),!s){let f=jn(i,1.1)/1.1;S.fillStyle=`rgba(255,255,255,${.35*(1-f)})`,S.fillRect(r+24+(a-48)*n*f-90,o+24,90,l-48)}S.restore();let u=s?1+.12*Math.sin(pn((t-2.6)/.5)*Math.PI):1;zt(c-8,o-30,16,l+60,8,"#fff"),zt(c-90*u,o-118*u,180*u,92*u,46*u,ti),jt("80%",c,o-72*u,50*u,Be,"center")},POWER(i){let t=hs(te(i,.1,1.4));Re(264,220,900,860),Re(1204,220,580,410,fe),Re(1204,670,580,410),qe("Battery",330,292,44,Gn),jt(Math.round(Ue(20,80,t))+"%",324,400,170),S.beginPath(),S.moveTo(330,1010);let e=Math.floor(60*t);for(let s=0;s<=e;s++)S.lineTo(330+s*12.8,980-400*(1-Math.exp(-s/24)));S.lineTo(330+e*12.8,1010),S.closePath();let n=S.createLinearGradient(0,560,0,1010);n.addColorStop(0,Me),n.addColorStop(1,"rgba(255,176,32,.12)"),S.fillStyle=n,S.fill(),jt(Math.round(140*t)+" W",1494,420,190,Be,"center"),qe("from the wall",1494,540,42,Be,"center"),jt("48\xB0",1494,860,170,"#fff","center"),qe("Fans at 1,510",1494,985,42,Gn,"center")},PODS(i){Re(204,330,1640,720,"#000",110),[["Left",56,sn],["Case",45,ti],["Right",63,fe]].forEach(([t,e,n],s)=>{let r=520+s*504,o=hs(te(i,.1+s*.12,1+s*.12));gr(r,640,168,52,n,e/100*o,"#1d1f21"),jt(Math.round(e*o),r,646,130,"#fff","center"),qe(t,r,920,48,Gn,"center")})},"WI-FI"(i){let t=i*.7,e=830+Math.cos(t)*470,n=690+Math.sin(t*1.6)*300,s=Math.hypot(e-480,n-400),r=-Math.round(38+s*.045);Re(224,170,1200,1020,"#eef4f8",50),S.save(),ei(224,170,1200,1020,50),S.clip(),[[760,sn],[540,"#ffd98f"],[330,Me],[160,fe]].forEach(([o,a],l)=>{S.globalAlpha=.55,en(480,400,o+Math.sin(i*2-l)*12,a)}),S.globalAlpha=1,S.lineWidth=14,S.strokeStyle=Be;for(let[o,a,l,c]of[[830,170,830,560],[830,760,830,1190],[224,760,620,760],[1040,760,1424,760]])S.beginPath(),S.moveTo(o,a),S.lineTo(l,c),S.stroke();S.restore(),en(480,400,30,Be),en(e,n,46+Math.sin(i*6)*6,"rgba(11,12,13,.25)"),en(e,n,30,"#fff"),S.lineWidth=10,S.strokeStyle=Be,S.stroke(),Re(1464,420,400,520);for(let o=0;o<4;o++)zt(1530+o*70,620-(o+1)*34,50,(o+1)*34,12,o<(r>-52?4:r>-62?3:2)?Me:"#333");jt(r,1664,740,150,"#fff","center"),qe("dBm here",1664,860,42,Gn,"center")},FANS(i){let t=.5+.32*Math.sin(i*.9),e=r=>r<.3?.12:.12+.88*Math.pow((r-.3)/.7,1.3),n=1e3,s=980;Re(264,220,620,860),Re(924,220,860,860),S.save(),S.translate(574,560),S.rotate(i*7);for(let r=0;r<7;r++)S.rotate(xi/7),S.beginPath(),S.moveTo(0,-46),S.bezierCurveTo(70,-90,120,-170,70,-232),S.bezierCurveTo(0,-226,-44,-140,0,-46),S.fillStyle=sn,S.fill();S.restore(),en(574,560,52,"#fff"),gr(574,560,254,12,"#2f3337",1),jt((Math.round((1400+4800*e(t))/50)*50).toLocaleString("en"),574,930,110,"#fff","center"),qe("rpm",574,1012,40,Gn,"center"),S.beginPath();for(let r=0;r<=50;r++){let o=r/50,a=n+o*700,l=s-e(o)*600;r?S.lineTo(a,l):S.moveTo(a,l)}S.lineWidth=16,S.lineCap=S.lineJoin="round",S.strokeStyle=fe,S.stroke();for(let r=0;r<5;r++)zt(n,s-r*150,700,3,1,"#26292c");en(n+t*700,s-e(t)*600,34,"#fff"),en(n+t*700,s-e(t)*600,20,fe),jt(Math.round(42+t*50)+"\xB0",n,330,110,"#fff")},AGENTS(i){let t=qi(te(i,.1,.6)),e=Ue(230,1420,t),n=Ue(50,700,t);if(rf(e,n,Ue(24,84,pn(t))),t<.7)return;S.globalAlpha=te(i,.35,.7);let s=jn(i,6);[["Website","Writing",fe,.4+.5*te(s,0,4)],["App tests",s>3?"Done":"Running",s>3?"#4cc26a":sn,pn(s/3)],["Clean-up","Needs you",Me,1]].forEach(([r,o,a,l],c)=>{let h=150+c*172,u=ve-620;zt(u,h,116,116,34,"#1b1d20"),Hs("AGENTS",u+58,h+58,66,a,2.3),jt(r,u+160,h+36,54,"#fff","left",us,700),qe(o,u+1240,h+36,40,a,"right"),zt(u+160,h+84,1080,16,8,"#26292c"),zt(u+160,h+84,1080*Math.max(.02,l),16,8,c===2&&i%1<.5?"#6b4a10":a)}),S.globalAlpha=1},ALIVE(i){let t=jn(i,3.4),e=te(t,.1,.62)**2,n=qi(te(t,.62,1.05)),s=te(t,3,3.3),r=Ue(40,560,e),o=S.createLinearGradient(0,260,0,1e3);if(o.addColorStop(0,fe),o.addColorStop(1,Me),rf(230,62,28),t<.62){S.save(),S.translate(ve,r),S.scale(1-.24*e,1+.55*e),en(0,0,52,fe),S.restore();return}let a=Ue(90,1240,n),l=Ue(90,700,n),c=te(t,.95,1.35);S.globalAlpha=1-s,Re(ve-a/2,650-l/2,a,l,"#0d0e10",Ue(45,84,pn(n))),S.globalAlpha=(1-c)*(1-s),zt(ve-a/2,650-l/2,a,l,Ue(45,84,pn(n)),o),S.globalAlpha=c*(1-s),[fe,Me,sn].forEach((h,u)=>{zt(ve-540,400+u*182,116,116,34,h),zt(ve-376,428+u*182,[620,470,760][u],26,13,"#fff"),zt(ve-376,478+u*182,[380,560,300][u],20,10,"#5b5f63")}),S.globalAlpha=1},WALL(i){Re(224,220,1600,900,"#07121f",64),S.save(),ei(248,244,1552,852,44),S.clip();let r=S.createLinearGradient(0,220,0,1120);["#0b2036","#7a3350",fe,Me].forEach((o,a)=>r.addColorStop([0,.42,.68,.82][a],o)),S.fillStyle=r,S.fillRect(224,220,1600,900),en(ve,830+24*Math.sin(i*.7),130,"#ffe7c4"),["#3a2140","#221a33","#0d1420"].forEach((o,a)=>{S.beginPath(),S.moveTo(224,1120);for(let l=0;l<=80;l++){let c=l/80;S.lineTo(224+c*1600,820+a*96+Math.sin(c*(7+a*2.4)+i*(.7+a*.45)+a*2)*(44-a*6)+Math.sin(c*19+i*1.3+a)*9)}S.lineTo(1824,1120),S.fillStyle=o,S.fill()}),S.restore()},GLOW(i){let t=hs(te(i,.2,.9)),e=.5+.5*Math.sin(i*1.1),n=`rgb(255,${Math.round(Ue(214,246,e))},${Math.round(Ue(160,236,e))})`,s=74;S.save(),S.globalAlpha=t,S.shadowColor=n,S.shadowBlur=170,S.lineWidth=110,S.strokeStyle=n;for(let o=0;o<2;o++)ei(s,s+30,Yi-s*2,sf-s*2-30,96),S.stroke();S.restore();let r=ve-480;Re(r,370,960,620,"#0d0e10",64),S.save(),ei(r+20,390,920,580,48),S.clip(),S.fillStyle=`rgba(255,190,130,${.12+.3*t})`,S.fillRect(r,370,960,620),en(ve,640,128,w_(t)),S.beginPath(),S.ellipse(ve,1010,270,210,0,0,xi),S.fillStyle=fe,S.fill(),S.restore()},LOOK(i){let t=[fe,sn,"#4cc26a","#e0569b",Me],e=(i/1.1|0)%5,n=Ln(te(i%1.1,0,.35)),s=t[e],r=Ue([84,20,60,36,100][(e+4)%5],[84,20,60,36,100][e],n);Re(264,240,1520,820,"#0d0e10",r),t.forEach((o,a)=>{let l=420+a*170;en(l,400,56,o),a===e&&(S.beginPath(),S.arc(l,400,76,0,xi),S.lineWidth=9,S.strokeStyle="#fff",S.stroke())}),zt(364,540,640,200,r*.6,s),zt(414,610,380,28,14,"#fff"),zt(414,660,240,20,10,"rgba(255,255,255,.6)"),zt(364,790,640,170,r*.6,"#1c1e21"),gr(1360,740,190,56,s,.68),jt("68",1360,746,150,"#fff","center")},DISKS(i){Re(264,260,1520,800),[["Read",fe,1,2840],["Write",sn,.6,1210]].forEach(([t,e,n,s],r)=>{let o=460+r*370,a=Math.sin(i*(17+r*6))>0;en(344,o-80,22,a?e:"#2b2e31"),jt(t,390,o-78,56),jt(Math.round(s*(.8+.2*Math.sin(i*3+r))).toLocaleString("en")+" MB/s",1710,o-78,60,e,"right");for(let l=0;l<56;l++){let c=14+150*n*Math.abs(Math.sin(l*.4-i*6)*Math.sin(l*.13+r+i));zt(330+l*24.8,o+150-c,15,c,7,e)}})}},A_=i=>Math.min(te(i,.3,.55),1-te(i,1.05,1.3));function pm(i,t,e,n,s){i.key=null,i.draw("tool",(r,o)=>{S=r,S.setTransform(o/Yi,0,0,o/Yi,0,0),S.save(),S.setTransform(1,0,0,1,0,0),i.wall(n),S.restore(),i.bar(S,Yi,"Tactile"),S.save();let a=R_(e);S.translate(ve,690),S.scale(a,a),S.translate(-ve,-690),dn[t][0]==="NOTCH"&&S.setTransform(o/Yi,0,0,o/Yi,0,0),T_[dn[t][0]](e,s),S.restore()})}var Ml=[.03,.13,.23,.33],zs=[[.58,0],[.71,2],[.84,1]],yr=.105;function mm(i,t,e,n){i.key=null,i.draw("copy",(s,r)=>{if(S=s,i.wall(t),S.setTransform(r/Yi,0,0,r/Yi,0,0),i.bar(S,Yi),n<=0)return;let o=80,a=110,l=1130,c=1130,h=a+60,u=[{n:"Sunset",k:"Picture",src:[o+50,h+50,1030,430],dst:[o+50,h+50,1030,430],d:(v,x,U,z)=>ks(v,x,U,z,Math.min(24,z*.16))},{n:"Meet at 9, platform 4",k:"Text",src:[o+50,h+640,760,84],dst:[o+50,h+690,760,84],d:(v,x,U,z,Z)=>Z?jt("Aa",v+U/2,x+z/2,z*.52,Be,"center"):jt("Meet at 9, platform 4",v,x+z/2,z*.74,Be)},{n:"#FF5A1F",k:"Colour",src:[o+310,h+780,230,120],dst:[o+50,h+530,1030,130],d:(v,x,U,z)=>zt(v,x,U,z,Math.min(26,z*.22),fe)},{n:"Train tickets",k:"Link",src:[o+50,h+945,520,90],dst:null,d:(v,x,U,z,Z)=>{zt(v,x,U,z,z*.3,sn),Z?Hs("PORTS",v+U/2,x+z/2,z*.6,Be):jt("Train tickets",v+U/2,x+z/2,z*.44,Be,"center")}}],f=Ml.map(v=>te(e,v,v+yr)),p=zs.map(([v])=>te(e,v,v+yr)),g=Ln(te(e,.45,.55)),y=qi(pn(n));S.save(),S.translate(ve,690),S.scale(.9+.1*y,.9+.1*y),S.translate(-ve,-690),S.globalAlpha=pn(n*1.6);let m=p.map(v=>te(v,.78,.86)),d=(v,x,U)=>{Math.abs(v)>=1||(S.save(),S.translate(v*1500,0),_l(o,a,l,c,x,U),S.restore())};d(-g,"Weekend",()=>{jt("Weekend",o+50,h+560,92,Be),u.forEach(v=>v.d(...v.src)),[Me,null,sn,Be].forEach((v,x)=>v&&zt(o+50+x*260,h+780,230,120,26,v)),u.forEach((v,x)=>{let U=f[x],z=te(U,.12,.3)*(1-te(U,.75,1));if(z>0){let[Z,$,at,J]=v.src;S.globalAlpha=z,S.lineWidth=12,S.strokeStyle=fe,ei(Z-14,$-14,at+28,J+28,34),S.stroke(),S.fillStyle="rgba(255,90,31,.14)",S.fill(),S.globalAlpha=pn(n*1.6)}})}),d(1-g<1?-(1-g):1,"Invitation",()=>{u.forEach((v,x)=>{if(!v.dst)return;let U=zs.findIndex(J=>J[1]===x),[z,Z,$,at]=v.dst;if(m[U]<1&&(S.setLineDash([16,16]),S.lineWidth=5,S.strokeStyle="#d3cec2",ei(z,Z,$,at,24),S.stroke(),S.setLineDash([])),m[U]>0){S.save();let J=1+.05*Math.sin(m[U]*Math.PI);S.translate(z+$/2,Z+at/2),S.scale(J,J),v.d(-$/2,-at/2,$,at),S.restore()}}),jt("Come along",o+90,h+597,84,m[1]>0?"#fff":Be),xl(o+50,h+830,900,4,"#e3dfd5",50)});let R=1270,_=700,M=f.map(v=>qi(te(v,.72,1))),C=M.reduce((v,x)=>v+pn(x),0);Re(R,a,_,c,"rgba(11,12,13,.95)",60),Hs("COPY",R+82,a+80,56,Me,2.1),jt("History",R+130,a+82,58),jt(String(f.filter(v=>v>.72).length),R+_-60,a+82,58,Me,"right");let A=v=>a+150+M.slice(v+1).reduce((x,U)=>x+U,0)*238,w=-1;if(e>.52&&(w=zs[0][1],zs.forEach(([v,x])=>e>v+.02&&(w=x))),C<.05&&qe("Copy something",R+_/2,a+610,46,"#5b5f63","center"),e>.52){let v=a+150;zs.forEach(([U,z],Z)=>{let $=Z?Ln(te(e,U-.02,U+.02)):1;v=Ue(v,A(z),$)});let x=te(e,.52,.56);S.globalAlpha=x,zt(R+24,v-4,_-48,222,44,fe),S.globalAlpha=1}u.forEach((v,x)=>{let U=M[x];if(f[x]<.7)return;let z=A(x),Z=w===x;S.save(),S.globalAlpha=pn(U),zt(R+50,z+22,210,170,28,x===1?"#fff":x===0?"#333":x===2?fe:sn),x===2&&Z&&(S.lineWidth=6,S.strokeStyle="#fff",ei(R+50,z+22,210,170,28),S.stroke()),v.d(R+50,z+22,210,170,1),jt(v.n.split(",")[0],R+292,z+82,50,"#fff","left",us,720),qe(v.k,R+292,z+140,38,Z?"#ffe2d2":Gn),S.restore()});let L=(v,x,U,z,Z)=>{let $=Ln(z),at=x.map((J,dt)=>Ue(J,U[dt],$));at[1]-=Math.sin($*Math.PI)*130,S.save(),S.shadowColor="rgba(0,20,40,.45)",S.shadowBlur=60,S.shadowOffsetY=26,v===u[1]&&zt(at[0]-14,at[1]-6,at[2]+28,at[3]+12,24,"#fff"),v.d(...at,Z),S.restore()};u.forEach((v,x)=>{let U=te(f[x],.32,.74);U>0&&U<1&&L(v,v.src,[R+50,a+172,210,170],U,U>.6?1:0)}),zs.forEach(([,v],x)=>{let U=te(p[x],.36,.8);U>0&&U<1&&L(u[v],[R+50,A(v)+22,210,170],u[v].dst,U,U<.4?1:0)}),S.restore()})}var R_=i=>.94+.06*qi(te(i,0,.35));var En='-apple-system,"SF Pro Text","Helvetica Neue",Arial,sans-serif',gm=(i,t=0,e=1)=>Math.min(e,Math.max(t,i)),mn=(i,t,e)=>gm((i-t)/(e-t)),Di=(i,t,e)=>i+(t-i)*e,bl=i=>i<.5?4*i*i*i:1-Math.pow(-2*i+2,3)/2,so=i=>1-Math.pow(1-i,4),ro=i=>1+2.4*Math.pow(i-1,3)+1.4*Math.pow(i-1,2),Zi=(i,t,e,n=.28)=>Math.min(mn(i,t,t+n),1-mn(i,e-n,e)),ym=21.5,vr="#0b0c0d",af=[["MetaLeft",5.7,6.1],["KeyC",5.8,6.05],["ShiftLeft",7,7.6],["MetaLeft",7,7.6],["KeyV",7.15,7.5],["AltRight",9.9,13.3]],je={drop:3.05,fill:3.55,copy:5.85,open:7.2,paste:8.5,play:12.9,next:16.4,bin1:18.75,bin2:19.6},lf=[[0,"Snap it."],[5.1,"Copy. Paste anything."],[9.7,"Touch it."],[13.8,"Ask the notch."],[17.9,"Swipe it clean."]],C_=[[0,1330,760],[.5,1330,760],[1.15,640,395],[2.1,900,70],[2.75,700,172],[3.1,700,172],[4.2,1240,560],[5.4,1480,560],[6.1,1480,560],[6.9,560,760],[7.5,640,720],[8.2,700,806],[8.7,700,806],[9.6,1010,1010],[13.8,1010,1010],[14.6,1024,30],[15.4,1010,215],[16.2,905,262],[17.2,905,262],[17.95,1150,640],[18.35,1150,640],[18.85,560,700],[19.2,1150,640],[19.7,560,700],[20.3,900,760],[21.5,1330,760]],vm=(i,t)=>{let e=i.findIndex(o=>o[0]>t);if(e<1)return i.at(-1).slice(1);let n=i[e-1],s=i[e],r=bl(mn(t,n[0],s[0]));return n.slice(1).map((o,a)=>Di(o,s[a+1],r))},ia=[330,370,800,640],P_=[960,250,820,700],of=[14,58,1003,1180],I_=[1031,58,1003,1180],_r;function cf(i){let t=[[10,.5,.5],[10.5,.943,.62],[11.1,.943,.26],[11.5,.36,.91],[12.2,.66,.91],[12.7,.243,.34],[13.4,.243,.34]],[e,n]=vm(t,i),s=i>je.play&&i<je.play+.16,r=k0(e,n);return{k:Zi(i,10,13.3),x:e,y:n,act:0,trail:[],done:!1,hot:r?-1:H0(e,n),edge:r,tapped:s?0:-1,vol:i<10.5?.35:Di(.35,.86,bl(mn(i,10.5,11.1))),light:.8,seek:Di(.3,.7,bl(mn(i,11.5,12.2))),song:"Dawn"}}function _m(i,t,e,n){i.key=null,i.draw("film",(s,r,o)=>{let a=r/2048;s.scale(a,a);let l=2048,c=o/a;_r||(_r=document.createElement("canvas"),_r.width=1024,_r.height=Math.round(c/2),$u(_r.getContext("2d"),_r.width,_r.height,e)),s.drawImage(_r,0,0,l,c);{let tt=s.createLinearGradient(0,0,0,300);tt.addColorStop(0,"#0b2d50"),tt.addColorStop(.17,"#0b2d50"),tt.addColorStop(1,"rgba(11,45,80,0)"),s.fillStyle=tt,s.fillRect(0,0,l,300)}let h=(tt,H,st,W,V)=>{s.beginPath(),s.roundRect(tt,H,st,W,V)},u=(tt,H,st,W,V,b="left")=>{s.font=W,s.fillStyle=V,s.textAlign=b,s.textBaseline="middle",s.fillText(tt,H,st)},f=(tt,H,st,W,V=18)=>{s.save(),h(tt,H,st,W,V),s.clip();let b=s.createLinearGradient(0,H,0,H+W);b.addColorStop(0,"#6cc4ff"),b.addColorStop(.5,"#ffe7c4"),b.addColorStop(.72,"#ffb020"),b.addColorStop(1,"#ff5a1f"),s.fillStyle=b,s.fillRect(tt,H,st,W),s.fillStyle="#fff6dd",s.beginPath(),s.arc(tt+st*.36,H+W*.46,W*.13,0,7),s.fill(),s.fillStyle="#134b63",s.beginPath(),s.ellipse(tt+st*.82,H+W*1.05,st*.4,W*.36,0,0,7),s.fill(),s.fillStyle="#0b2b3d",s.beginPath(),s.ellipse(tt+st*.36,H+W*1.1,st*.62,W*.32,0,0,7),s.fill(),s.restore()},p=bl(mn(t,20.6,21.4)),[g,y]=vm(C_,t),m=t>1.2&&t<je.drop,d=ia,R=0;if(m){let[tt,H]=[640,395],st=1-.28*mn(t,1.6,2.4);d=[g-(tt-ia[0])*st,y-(H-ia[1])*st,ia[2]*st,ia[3]*st],R=Math.sin(t*7)*.012}else if(t>=je.drop){let tt=ro(mn(t,je.drop,je.drop+.45));d=[700-310*.72,172-25*.72,800*.72,640*.72].map((st,W)=>Di(st,of[W],tt))}p&&(d=of.map((tt,H)=>Di(tt,ia[H],p)));let _=ro(mn(t,je.fill,je.fill+.45)),M=P_.map((tt,H)=>Di(Di(tt,I_[H],_),tt,p)),C=(tt,H,st,W=0)=>{let[V,b,et,q]=tt;s.save(),s.translate(V+et/2,b+q/2),s.rotate(W),s.translate(-V-et/2,-b-q/2),s.save(),s.shadowColor="rgba(0,20,40,.45)",s.shadowBlur=60,s.shadowOffsetY=26,h(V,b,et,q,24),s.fillStyle="#fbfaf7",s.fill(),s.restore(),h(V,b,et,q,24),s.save(),s.clip(),s.fillStyle="#efece5",s.fillRect(V,b,et,50),["#ff5f57","#febc2e","#28c840"].forEach((nt,F)=>{s.fillStyle=nt,s.beginPath(),s.arc(V+30+F*27,b+25,8.5,0,7),s.fill()}),u(H,V+et/2,b+26,`650 20px ${En}`,"#5b5f63","center"),st(V,b+50,et,q-50),s.restore(),s.restore()},A=()=>C(M,"Photos",(tt,H,st,W)=>{let b=(st-60)/2,et=Math.min(b*.68,(W-80)/3);for(let q=0;q<6;q++){let nt=tt+20+q%2*(b+20),F=H+20+(q/2|0)*(et+20);s.save(),s.filter="none",q===2||q===0||q===5?f(nt,F,b,et):(h(nt,F,b,et,18),s.fillStyle=["","#ffb020","","#101416","#6cc4ff"][q],s.fill()),q===2&&t>5.4&&t<9.6&&(h(nt-5,F-5,b+10,et+10,23),s.lineWidth=7,s.strokeStyle="#ff5a1f",s.stroke()),s.restore()}}),w=ro(mn(t,je.paste,je.paste+.4))*(1-p),L=()=>C(d,"Notes",(tt,H,st,W)=>{let V=st/1003;u("Weekend",tt+56*V,H+78*V,`850 ${66*V}px Archivo,${En}`,vr),["Book the boat","Call Mum","Bring the good camera"].forEach((et,q)=>{let nt=H+(168+q*58)*V;s.beginPath(),s.arc(tt+72*V,nt,13*V,0,7),s.lineWidth=3*V,s.strokeStyle="#ff5a1f",q?s.stroke():(s.fillStyle="#ff5a1f",s.fill()),u(et,tt+104*V,nt+1,`500 ${32*V}px ${En}`,q?vr:"#9a9da1")});let b=H+356*V;if(w>.01){let et=620*V*Math.min(1.04,w),q=et*.62;f(tt+56*V,b,et,q,20*V)}else t%1<.55&&(s.fillStyle="#ff5a1f",s.fillRect(tt+56*V,b,4*V,40*V))},R);t<je.drop+.3||t>20.6?(A(),L()):(L(),A());let v=34;for(let[tt,H]of["Tactile","File","Edit","View","Window"].entries())u(H,v,23,`${tt?500:750} 21px ${En}`,"#fff"),v+=s.measureText(H).width+30;u(new Date().toLocaleTimeString([],{hour:"numeric",minute:"2-digit"}),l-34,23,`600 21px ${En}`,"#fff","right"),u("CPU 12%",l-160,23,`600 21px ${En}`,"#fff","right");let x=["#ff5a1f","#0b0c0d","#ffb020","#2a9df0","#ffe7c4","#7d868d","#e8321c"],U=78,z=x.length*(U+14)+14,Z=l/2-z/2,$=c-112+130*mn(t,3.4,3.8)*(1-p);h(Z,$,z,102,30),s.fillStyle="rgba(255,255,255,.32)",s.fill(),s.lineWidth=2,s.strokeStyle="rgba(255,255,255,.6)",s.stroke(),x.forEach((tt,H)=>{!H&&n?.complete&&n.naturalWidth?s.drawImage(n,Z+12,$+15,83,72):(h(Z+14+H*(U+14),$+12,U,U,20),s.fillStyle=tt,s.fill())});let at=Zi(t,1.85,3.25);if(at>0){let tt=so(at),H=860,st=1024-H/2,W=62-160*(1-tt),V=[[[0,0,1,1]],[[0,0,.5,1],[.5,0,.5,1]],[[0,0,.66,1],[.66,0,.34,1]],[[0,0,.5,.5],[.5,0,.5,.5],[0,.5,.5,.5],[.5,.5,.5,.5]]];s.save(),s.shadowColor="rgba(0,20,40,.4)",s.shadowBlur=50,s.shadowOffsetY=20,h(st,W,H,180,40),s.fillStyle="rgba(11,12,13,.90)",s.fill(),s.restore(),V.forEach((b,et)=>b.forEach(([q,nt,F,O],ht)=>{let P=st+30+et*204,E=et===1&&ht===0&&t>2.55;h(P+q*188+3,W+30+nt*120+3,F*188-6,O*120-6,13),s.fillStyle=E?"#ff5a1f":"rgba(255,255,255,.24)",s.fill()})),t>2.55&&(h(...of,26),s.globalAlpha=mn(t,2.55,2.75)*(1-mn(t,3.05,3.2)),s.fillStyle="rgba(255,90,31,.20)",s.fill(),s.lineWidth=6,s.strokeStyle="#ff5a1f",s.stroke(),s.globalAlpha=1)}let J=Zi(t,je.open,je.paste+.2,.2);if(J>0){let tt=so(J),H=560,st=470,W=470,V=610+40*(1-tt);s.save(),s.globalAlpha=tt,s.shadowColor="rgba(0,20,40,.5)",s.shadowBlur=70,s.shadowOffsetY=30,h(W,V,H,st,34),s.fillStyle="rgba(11,12,13,.95)",s.fill(),s.shadowColor="transparent",[["photo","Image"],["photo","Image, just now"],["#FF5A1F","Colour"],["4 pm Friday","Text"],["invoice.pdf","File"]].slice(1).forEach(([et,q],nt)=>{let F=V+20+nt*108,O=t>7.9?nt===1&&!1:!1;(t<7.9&&nt===0||t>=7.9&&nt===0)&&(h(W+14,F,H-28,100,24),s.fillStyle="#ff5a1f",s.fill()),et==="photo"?f(W+32,F+14,112,72,13):(h(W+32,F+14,112,72,13),s.fillStyle=et[0]==="#"?"#ffb020":"rgba(255,255,255,.14)",s.fill(),u(et[0]==="#"?"":et.includes(".")?"PDF":"Aa",W+88,F+51,`800 28px ${En}`,"#fff","center")),u(et==="photo"?"Sunset":et,W+170,F+36,`700 27px ${En}`,"#fff"),u(q,W+170,F+68,`500 21px ${En}`,"rgba(255,255,255,.66)")}),s.restore()}let dt=Zi(t,10,13.3);if(dt>0){let tt=ro(dt),H=1120*(.9+.1*tt),st=H*.567,W=1024-H/2,V=660-st/2,b=cf(t),et=b.x,q=b.y,nt=b.edge,F=b.tapped>=0;s.save(),s.globalAlpha=Math.min(1,dt*1.4),s.shadowColor="rgba(0,20,40,.5)",s.shadowBlur=90,s.shadowOffsetY=34,h(W,V,H,st,64),s.fillStyle="rgba(214,232,246,.92)",s.fill(),s.shadowColor="transparent",dl(s,W,V,H,st,b),s.beginPath(),s.arc(W+et*H,V+q*st,17,0,7),s.fillStyle="#fff",s.fill(),s.lineWidth=6,s.strokeStyle=vr,s.stroke(),s.restore()}let G=Zi(t,17.75,20.5,.3);if(G>0){let tt=ro(G),H=560,st=640,W=1024,V=690+(1-tt)*700;[["Portfolio.pdf",1,"#6cc4ff",9e9],["Everything old.zip",44,"#ffb020",19.2],["Old backup.zip",47,"#ff5a1f",18.35]].forEach(([b,et,q,nt],F)=>{let O=mn(t,nt,nt+.5),ht=bl(O)*-590-so(mn(t,nt+.42,nt+.9))*1500,P=Math.max(0,2-F-so(mn(t,18.75,19.15))-so(mn(t,19.6,20)));if(ht<-1900)return;s.save(),s.translate(W+ht,V+P*26),s.rotate(ht*32e-5+P*.035*(F%2?1:-1)),s.scale(1-P*.05,1-P*.05),s.shadowColor="rgba(0,20,40,.4)",s.shadowBlur=60,s.shadowOffsetY=26,h(-H/2,-st/2,H,st,54),s.fillStyle="#fffaf0",s.fill(),s.shadowColor="transparent",s.save(),s.clip(),s.fillStyle=q,s.fillRect(-H/2,-st/2,H,330),s.restore(),h(-74,-st/2+70,148,190,20),s.fillStyle="rgba(255,255,255,.92)",s.fill(),s.fillStyle=q;for(let ot=0;ot<4;ot++)s.fillRect(-42,-st/2+112+ot*30,ot===3?48:84,10);u(String(et),-H/2+44,108,`900 150px Archivo,${En}`,vr);let E=s.measureText(String(et)).width;u("GB",-H/2+60+E,138,`850 52px Archivo,${En}`,vr),u(b,-H/2+46,228,`650 36px ${En}`,vr),ht<-40&&(s.globalAlpha=gm(-ht/260),h(H/2-206,-st/2+36,170,76,38),s.fillStyle=vr,s.fill(),u("BIN",H/2-121,-st/2+75,`900 36px Archivo,${En}`,"#fff","center")),s.restore()})}let _t=t>je.play&&t<20.6,Tt=_t,Rt=Zi(t,14.45,17.6,.34),Zt=Zi(t,je.copy,je.copy+1,.2)?["Copied","Sunset",je.copy,1]:Zi(t,3.6,4.8,.2)?["Snapped","Halves",3.6,1.2]:Zi(t,18.8,20.4,.2)?["Storage",t>je.bin2?"+91 GB":"+47 GB",18.8,1.6]:Zi(t,10.7,12.3,.2)?["Volume","",10.7,1.6]:null,se=Zt?Zi(t,Zt[2],Zt[2]+Zt[3],.2):0,k=_t?400:190,B=Di(Di(k,520,so(se)),980,Rt?ro(Rt):0),N=Di(44,330,Rt?ro(Rt):0);s.fillStyle="#000",h(1024-B/2,-40,B,N+40,Di(20,54,Rt)),s.fill();let T=(tt,H,st,W)=>{let V=t>je.next&&t<20.6,b=s.createLinearGradient(tt,H,tt+st,H+st);b.addColorStop(0,V?"#6cc4ff":"#ff5a1f"),b.addColorStop(1,V?"#eaf8ff":"#ffb020"),h(tt,H,st,st,W),s.fillStyle=b,s.fill()},lt=(tt,H,st)=>{for(let W=0;W<5;W++){let V=Tt?.25+.75*Math.abs(Math.sin(t*(4+W*1.3)+W*2)):.16;s.fillStyle="#ffb020",h(tt+W*st*.27,H-st*V/2,st*.15,st*V,4),s.fill()}};if(se>.4&&Rt<.2?(u(Zt[0],1024-B/2+26,22,`700 21px ${En}`,"#fff"),Zt[1]?u(Zt[1],1024+B/2-26,22,`700 21px ${En}`,"#ffb020","right"):(h(1024+B/2-130,17,104,10,5),s.fillStyle="#333",s.fill(),h(1024+B/2-130,17,104*Di(.4,.85,mn(t,10.8,11.7)),10,5),s.fillStyle="#fff",s.fill())):_t&&Rt<.2&&(T(1024-B/2+14,8,29,8),lt(1024+B/2-58,22,26)),Rt>.25){s.save(),s.globalAlpha=mn(Rt,.25,.8);let tt=564;T(tt+14,84,206,38),u(t>je.next?"Clear Glass":"Dawn",tt+254,116,`750 38px ${En}`,"#fff"),u("Tactile",tt+254,156,`500 26px ${En}`,"#a6aaae"),h(tt+254,192,300,8,4),s.fillStyle="#333",s.fill(),h(tt+254,192,300*(t>je.next?.02+(t-je.next)*.02:.3+(t-13)*.02),8,4),s.fillStyle="#fff",s.fill();let H=(st,W)=>{s.beginPath(),s.moveTo(st-13*W,247),s.lineTo(st+13*W,262),s.lineTo(st-13*W,277),s.fill()};s.fillStyle="#fff",H(tt+278,-1),s.fillRect(tt+318,246,9,32),s.fillRect(tt+336,246,9,32),t>16.3&&t<16.6&&(h(tt+364,234,56,56,16),s.fillStyle="#ff5a1f",s.fill(),s.fillStyle="#fff"),H(tt+392,1),lt(tt+500,262,40),[["L",56],["R",63],["Case",45]].forEach(([st,W],V)=>{let b=tt+664+V*96,et=160;s.lineWidth=10,s.lineCap="round",s.beginPath(),s.arc(b,et,34,0,7),s.strokeStyle="#26282b",s.stroke(),s.beginPath(),s.arc(b,et,34,-1.57,-1.57+6.283*(W/100)*so(mn(t,14.8,15.8))),s.strokeStyle=["#6cc4ff","#ffe7c4","#ff5a1f"][V],s.stroke(),u(String(W),b,et+1,`750 24px ${En}`,"#fff","center"),u(st,b,et+66,`600 20px ${En}`,"#a6aaae","center")}),s.restore()}if(!(t>10&&t<13.4)){let tt=m||t>5.3&&t<5.5||t>8.35&&t<8.6||t>16.3&&t<16.55||t>18.35&&t<18.85||t>19.2&&t<19.7;s.save(),s.translate(g,y),s.scale(tt?2:2.3,tt?2:2.3),s.beginPath(),s.moveTo(0,0),s.lineTo(0,20),s.lineTo(4.6,15.8),s.lineTo(7.8,22.8),s.lineTo(11,21.4),s.lineTo(7.9,14.6),s.lineTo(14,14.2),s.closePath(),s.shadowColor="rgba(0,0,0,.4)",s.shadowBlur=8,s.fillStyle=vr,s.fill(),s.shadowColor="transparent",s.lineWidth=1.7,s.lineJoin="round",s.strokeStyle="#fff",s.stroke(),s.restore()}})}var ge=(i,t=document)=>t.querySelector(i),cn=(i,t=document)=>[...t.querySelectorAll(i)],Te=(i,t=0,e=1)=>Math.min(e,Math.max(t,i)),we=(i,t,e)=>i+(t-i)*e,hf=Math.PI/2,wn=i=>i*i*(3-2*i),_e=(i,t,e)=>Te((i-t)/(e-t)),fs=i=>i<.5?4*i*i*i:1-Math.pow(-2*i+2,3)/2,Ni=matchMedia("(prefers-reduced-motion: reduce)").matches,xr=matchMedia("(hover:hover) and (pointer:fine)").matches,hi="#0b0c0d",th="#ffe7c4";{let i=ge("#mute");fm(()=>{let t=nf();i.setAttribute("aria-pressed",!t),i.setAttribute("aria-label",t?"Turn the sounds off":"Turn the sounds on"),i.classList.toggle("ask",!t&&!J0())}),i.addEventListener("click",()=>{um()?K0(!0):(K0(!1),Xi.playing||Xi.toggle())})}cn("a,button").forEach(i=>xr&&i.addEventListener("pointerenter",()=>ue("hover")));var eh={dawn:[["#ff4a12","#ff8a1c","#ffe0ae","#2f9df2"],1],ink:[["#0b0c0d","#14110e","#2c1407","#b8390c"],.85],sky:[["#74caff","#a5e0ff","#eaf8ff","#2596ee"],1],amber:[["#ffb929","#ffcb52","#fff0c4","#ff9612"],1],alu:[["#d9dee2","#eef1f3","#c6cdd3","#ffffff"],.9],tang:[["#ff4c14","#ff6822","#ff8b38","#f23a06"],1],night:[["#090c0f","#0d1a25","#10405f","#2596ee"],.9]},Sl=["tang","amber","sky","alu"],sa=0,uf=(i,t)=>["dawn","ink","sky",t<.5?"amber":"alu","alu",Sl[sa],"amber","tang","sky","night","dawn"][i],L_=new Set(["ink","night","tang"]);fetch("https://api.github.com/repos/RaksaOC/Tactile/releases/latest").then(i=>i.ok?i.json():null).then(i=>{let t=i?.assets?.find(e=>e.name.endsWith(".dmg"));t&&(cn("[data-dl],#dl-go").forEach(e=>e.href=t.browser_download_url),ge("#ver").textContent=`${i.tag_name.replace("v","Version ")}, macOS 14+, Apple silicon`)}).catch(()=>{});var xm=ge("#eq");for(let i=0;i<26;i++)xm.append(document.createElement("i"));var D_=cn("i",xm);ge("#rings").innerHTML=[["56","#6cc4ff"],["45","#ffe7c4"],["63","#ff5a1f"]].map(([i,t])=>`<svg viewBox="0 0 100 100"><circle cx="50" cy="50" r="42" stroke="#1d1f21"/><circle class="v" cx="50" cy="50" r="42" stroke="${t}" pathLength="100" stroke-dasharray="0 100" data-v="${i}" transform="rotate(-90 50 50)"/><text x="50" y="61">${i}</text></svg>`).join("");cn(".c-photo").forEach((i,t)=>t&&(i.style.filter="hue-rotate(150deg) saturate(.8)"));var El=ge("#dock");El.innerHTML=dn.map(([i,,t,e])=>`<button type="button" style="--b:${t}" aria-label="${i}"><svg viewBox="0 0 24 24"><path d="${e}"/></svg></button>`).join("");var oo=cn("button",El),Gt;try{Gt=new N0(ge("#stage"))}catch(i){console.warn(i),document.documentElement.classList.add("nogl")}Gt?N_():window.__open?.();function N_(){let i=document.documentElement.clientWidth,t=innerHeight,e=Jp(),n=new dr(2048,1331),s=new dr(1408,915),r=Object.assign(new Image,{src:"/assets/mark.svg"}),o=tm(e,n.mat),a=o.userData;o.position.set(0,-7,2);let l=new on,c=new on;l.add(o),c.add(l),Gt.scene.add(c);let h=new ce("#0a0a0c"),u=new ce("#ff9a52"),f=a.caps.map((D,X)=>D.lg.word==="option"?X:-1).filter(D=>D>=0).pop(),p=a.caps.findIndex(D=>D.w>8);a.caps.forEach((D,X)=>a.keys.setColorAt(X,h)),e.mirror.envMap=Gt.scene.environment,e.mirror.envMapIntensity=.85;let g=new on;{let D=0,X=3.1;for(let xt of"TACTILE"){let yt=new Yt(Zu(xt),e.cut);yt.position.x=D,D+=Ns(xt)-.02,g.add(yt)}g.scale.setScalar(X),g.rotation.x=Math.PI/2,g.position.set(-D*X/2,-.004,-X*.34),o.add(g)}let y=["#0a2a48","#1b7fd6","#a9e0ff","#ff7a2a"],m=new on,d=new dr(2880,1620),R=58,_=32.6,M=(D,X,xt,yt,Y,ft,At,Mt)=>{let It=new Yt(new Ds(D,X,xt,6,yt),Y);return It.position.set(ft,At,Mt),m.add(It),It},C=e.alu.clone();C.envMap=Gt.scene.environment,C.envMapIntensity=.42,M(R+2.2,_+2.2,2.4,1.1,C,0,0,-1.2);let A=e.glass.clone();A.envMap=Gt.scene.environment,A.envMapIntensity=.5,M(R+1.8,_+1.8,.3,.14,A,0,0,.02);let w=new Yt(new ai(R,_),d.mat);w.position.z=.19;let L=document.createElement("canvas");L.width=256,L.height=144;{let D=L.getContext("2d"),X=D.createLinearGradient(40,0,200,144);X.addColorStop(0,"rgba(255,255,255,.55)"),X.addColorStop(.42,"rgba(255,255,255,.22)"),X.addColorStop(.425,"rgba(255,255,255,0)"),D.fillStyle=X,D.fillRect(0,0,256,144)}let v=new Yt(new ai(R,_),new ln({map:new gi(L),transparent:!0,opacity:.045,blending:Qr,depthWrite:!1}));v.position.z=.21,m.add(w,v);let x=-_/2-11;M(13,15,.9,.4,C,0,x+7.3,-3.4),M(22,.7,17,.34,C,0,x,1.5);let U=document.createElement("canvas");U.width=4,U.height=128;{let D=U.getContext("2d"),X=D.createLinearGradient(0,0,0,128);X.addColorStop(0,"#000"),X.addColorStop(.45,"#000"),X.addColorStop(1,"#8a8a8a"),D.fillStyle=X,D.fillRect(0,0,4,128)}let z=new Yt(new ai(R,_),new ln({map:d.tex,alphaMap:new gi(U),transparent:!0,opacity:.55,depthWrite:!1,side:li}));z.scale.y=-1,z.position.set(0,2*x+.6,.1),m.add(z);let Z=document.createElement("canvas");Z.width=Z.height=256;{let D=Z.getContext("2d"),X=D.createRadialGradient(128,128,30,128,128,128);X.addColorStop(0,"rgba(255,140,50,.75)"),X.addColorStop(.5,"rgba(255,90,31,.24)"),X.addColorStop(1,"rgba(255,90,31,0)"),D.fillStyle=X,D.fillRect(0,0,256,256)}let $=new Yt(new ai(150,96),new ln({map:new gi(Z),transparent:!0,blending:Qr,depthWrite:!1}));$.position.z=-9,m.add($);let at=new Vr(16752720,0,0,1.6);at.position.set(0,4,26),m.add(at),Gt.scene.add(m);let J=()=>d.draw("m"+document.fonts.status,(D,X,xt)=>{d.wall(),d.bar(D,X,"Tactile"),D.fillStyle=hi,D.textAlign="center",D.textBaseline="middle",D.font="900 500px Archivo",D.letterSpacing="-20px",D.fillText("STILL ON.",X/2,xt/2+10,X*.9),D.letterSpacing="0px";let yt=["#ff5a1f","#0b0c0d","#ffb020","#2a9df0","#ffe7c4","#7d868d","#e8321c"],Y=92,ft=yt.length*(Y+16)+16,At=X/2-ft/2,Mt=xt-146;D.beginPath(),D.roundRect(At,Mt,ft,122,36),D.fillStyle="rgba(255,255,255,.34)",D.fill(),D.lineWidth=2.5,D.strokeStyle="rgba(255,255,255,.7)",D.stroke(),yt.forEach((It,Ut)=>{D.beginPath(),D.roundRect(At+16+Ut*(Y+16),Mt+15,Y,Y,24);let Ot=D.createLinearGradient(0,Mt,0,Mt+Y);Ot.addColorStop(0,It),Ot.addColorStop(1,It),D.fillStyle=Ot,D.fill(),D.strokeStyle="rgba(255,255,255,.35)",D.stroke()})}),dt=Pn.T+.5,G=-1.02,_t=new on;m.add(_t);let Tt=(D,X,xt,yt,Y,ft,At)=>{let Mt=new Yt(new Ds(D,X,xt,5,yt),C);Mt.position.set(Y,ft,At),_t.add(Mt)};Tt(17,.8,10,.38,0,.4,0);for(let D of[-1,1])Tt(14,5,1.1,.5,0,3,D*(dt/2+.62));let Rt=new fn;Rt.position.set(0,1+Pn.D/2,-dt/2),Rt.quaternion.setFromEuler(new oi(hf,0,0)).multiply(new ri().setFromEuler(new oi(0,Math.PI,0))),_t.add(Rt);let Zt=o.userData;o.userData={};let se=o.clone();o.userData=Zt,se.visible=!1,se.children[o.children.indexOf(a.lid)].rotation.x=hf,Gt.scene.add(se);let k=new Yt(new Ds(2.2,.75,1.25,4,.3),new Cn({color:"#f4f4f2",roughness:.5}));k.position.set(-Pn.W/2-1.1,Pn.T*.5,-6.4),Rt.add(k);let B=document.createElement("canvas");B.width=256,B.height=1;{let D=B.getContext("2d"),X=D.createLinearGradient(0,0,256,0);X.addColorStop(0,"#c23a0c"),X.addColorStop(.62,"#ff5a1f"),X.addColorStop(.86,"#ffe7c4"),X.addColorStop(.92,"#ff8a3a"),X.addColorStop(1,"#c23a0c"),D.fillStyle=X,D.fillRect(0,0,256,1)}let N=new gi(B);N.wrapS=Do,N.colorSpace=rn,N.repeat.x=2;let T=new Yt(new nn,new ln({map:N}));m.add(T);let lt=null,tt=D=>{if(lt===D)return;lt=D,_t.position.set(D?19:42,x-.35,D?17:5),_t.rotation.y=G,_t.updateMatrix(),Rt.updateMatrix();let X=Mt=>new Q(Mt,Pn.T*.5,-6.4).applyMatrix4(Rt.matrix).applyMatrix4(_t.matrix),xt=X(-Pn.W/2-2),yt=X(-Pn.W/2-4),Y=x+.05,ft=_t.position.z,At=(...Mt)=>new Q(...Mt);T.geometry.dispose(),T.geometry=new Ya(new zo([xt,yt,At(yt.x-.6,Y+.9,yt.z+1.6),At(yt.x-6,Y,yt.z+1.5),At(_t.position.x-9,Y,ft+12),At(_t.position.x-22,Y,ft+7),...D?[At(-14,Y,15),At(-15,Y,-3),At(-9.5,Y,-10.5),At(-5,Y+4,-11),At(-4,x+12,-7.5),At(-4,-8,-4)]:[At(16,Y,3),At(14.5,Y,-5.5),At(9.5,Y,-10.5),At(5,Y+4,-11),At(4,x+12,-7.5),At(4,-8,-4)]],!1,"centripetal"),220,.36,10)},H=new on,st={t:{value:0},k:{value:0},f:{value:new gt(.5,.5)},tap:{value:0}},W=new dr(1200,680),V=11;H.visible=!1,H.position.set(0,a.padY,a.padZ),o.add(H);let b="varying vec2 u;void main(){u=uv;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}",et="float box(vec2 p,vec2 b,float r){vec2 q=abs(p)-b+r;return min(max(q.x,q.y),0.)+length(max(q,0.))-r;}",q=(D,X,xt,yt,Y,ft)=>{let At=new Yt(new ai(D,X),new Rn({uniforms:{...st,...yt},vertexShader:b,fragmentShader:`varying vec2 u;uniform float t,k,tap;uniform vec2 f;${et}${Y}`,transparent:!0,depthWrite:!1,blending:ft}));return At.rotation.x=-hf,At.position.y=xt,H.add(At),At};q(a.padW,a.padD,.012,{map:{value:W.tex}},`uniform sampler2D map;void main(){vec2 p=(u-.5)*vec2(15.,8.5),d=p-(f-.5)*vec2(15.,8.5);float r=length(d),e=r-tap*13.,w=exp(-e*e*1.4)*(1.-tap)*step(.001,tap);
    vec3 c=texture2D(map,u-normalize(d+1e-4)*w*.012).rgb;c*=1.+.03*sin(t*1.7);c+=vec3(1.,.8,.56)*(exp(-r*r*.42)*.2+w*.3);float a=(1.-smoothstep(-.03,.03,box(p,vec2(7.5,4.25),.55)))*smoothstep(0.,2.2,k*20.-r);gl_FragColor=vec4(c,a*.66);}`,Rs).renderOrder=4,q(a.padW+V*2,a.padD+V*2,.02,{},`void main(){vec2 p=(u-.5)*vec2(${(15+V*2).toFixed(1)},${(8.5+V*2).toFixed(1)});float d=box(p,vec2(7.5,4.25),.55),o=max(d,0.),fin=smoothstep(${V.toFixed(1)},${(V*.4).toFixed(1)},o);vec2 q=p-(f-.5)*vec2(15.,8.5);
    float g=(exp(-o*.62)*.62+exp(-o*2.6)*.7)*fin*step(0.,d+.02)*(.94+.06*sin(t*1.7))*(.75+.7*exp(-dot(q,q)*.03));gl_FragColor=vec4(mix(vec3(1.,.55,.16),vec3(1.,.24,.05),clamp(o/6.,0.,1.))*g*k*.3,1.);}`,Qr).renderOrder=5;let nt={act:0,hot:1,tapped:-1,edge:null,vol:.4,light:.8,seek:.3,song:"Dawn",trail:[],x:.5,y:.3},F={};function O(D,X){let xt=ie===9&&D<19&&dn[Ki]?.[0]==="TOUCH",yt=wn(_e(D,1.55,1.95))*(1-wn(_e(D,3,3.3)));F.k=we(F.k||0,xt?1:0,Math.min(1,X*6));let Y=D<1.3||D>19.4,ft=Y?cf(be):null,At=ft?Te(ft.k)*(D<1.3?1-_e(D,1.1,1.3):_e(D,19.4,19.55)):0,Mt=Math.max(yt,D>16?F.k:0,At),It=ft&&At>.004?ft:D>16?nt:K;if(H.visible=Mt>.004,!!H.visible){if(xt){nt.hot=[1,5,0,3][((Oe-ha)/.9|0)%4];let[Ut,Ot]=Ii(nt.hot),pe=Math.min(1,X*8);nt.x=we(nt.x,Ut,pe),nt.y=we(nt.y,Ot,pe)}im(W,It),st.t.value=Oe,st.k.value=Mt,st.f.value.set(It.x,1-It.y),It.tapped>=0&&!F.hit&&(st.tap.value=.01),F.hit=It.tapped>=0,st.tap.value>0&&(st.tap.value+=X*1.7,st.tap.value>=1&&(st.tap.value=0))}}let ht=()=>Gt.asp<.8,P=Math.PI,E=[[0,0,.075,.47,.3,-.44,.03,112],[.55,0,.05,.56,.5,.1,0,112],[1,0,-.06,.52,.8,.03,0,116],[1.9,0,-.145,.415,.74,.05,0,117],[3,0,-.155,.42,.74,-.05,0,117],[3.75,.05,-1.25,.55,.3,.5,.3,100],[6.9,0,-1.2,.5,.16,P+.5,0,118],[7.35,0,-.2,.46,.16,P-.1,0,118],[7.98,0,-.2,.45,.24,-.3,0,118],[8.42,0,-.2,.5,.3,-.12,0,0],[9.5,0,-.2,.5,.3,-.12,0,0],[9.52,0,-1.15,.5,-1.9,-.5,-.2,112],[10.05,0,-.17,.42,.5,-.5,-.06,112],[11,0,-.17,.42,.5,-.25,.03,112],[11.9,0,-.15,.56,.36,.07,0,110],[13,0,-.15,.56,.36,-.07,0,110],[13.7,0,-1.4,.55,.5,-.35,-.1,110],[15.3,0,-1.25,.5,.3,.5,0,108],[15.92,0,-.145,.45,.2,.1,0,108],[16.56,0,-.145,.45,.2,-.05,0,108],[16.72,0,-1.3,.5,.4,-.4,0,108],[17,0,-1.25,.5,.3,-.6,0,105],[17.9,0,-.115,.43,.17,-.16,0,105],[19,0,-.115,.43,.17,.12,0,105],[19.92,0,-.055,.585,.17,.12,0,105],[20.5,0,-.055,.6,.17,-.1,0,105],[20.9,0,-.06,.41,.24,.02,0,107],[21.01,0,-.06,.41,.24,0,0,107]],ot=[6.9,9.52,15.3,17],pt=E.map((D,X)=>D.map((xt,yt)=>{let Y=E[X-1],ft=E[X+1];if(!yt||!Y||!ft||ot.includes(D[0])||ot.includes(ft[0]))return 0;let At=D[0]-Y[0],Mt=ft[0]-D[0],It=(xt-Y[yt])/At,Ut=(ft[yt]-xt)/Mt;return It*Ut<=0?0:3*(At+Mt)/((2*Mt+At)/It+(Mt+2*At)/Ut)})),vt=D=>wn(_e(D,16.05,16.2))*(1-wn(_e(D,16.52,16.62))),mt=D=>{let X=E.findIndex(It=>It[0]>D);if(X<0)return E.at(-1);X===0&&(X=1);let xt=E[X-1],yt=E[X],Y=yt[0]-xt[0],ft=Te((D-xt[0])/Y),At=ft*ft,Mt=At*ft;return xt.map((It,Ut)=>(2*Mt-3*At+1)*It+(Mt-2*At+ft)*Y*pt[X-1][Ut]+(3*At-2*Mt)*yt[Ut]+(Mt-At)*Y*pt[X][Ut])},Bt=(D,X,xt,yt,Y,ft,At,Mt,It)=>({from:D,to:X,sec:xt,text:yt,o:Y,color:ft,mode:At,step:Mt,swap:It,w:new D0(Gt,ft)}),Pt=[Bt(1.7,2.6,1,"TAP",{w:.9,h:.44,y:.2},th,"squash",.07,"out"),Bt(2.6,4,1,"DRAW",{w:.98,h:.44,y:.2},th,"fromRight",.03,"in"),Bt(3.62,6,2,"SNAP",{w:.98,h:.82},hi,"slam",.05),Bt(7.55,8.6,4,"118\xB0",{w:.96,h:.5,y:.18},hi,"rise",.05),Bt(9.72,12,5,"SLAP",{w:.98,h:.5,y:.2},hi,"drop",.06),Bt(11.62,12.5,6,"COPY",{w:.98,h:.4,y:.23},hi,"rise",.05,"out"),Bt(12.5,14,6,"PASTE",{w:.98,h:.4,y:.23},hi,"fromRight",.03,"in"),Bt(17.6,20,9,dn[0][0],{w:.62,h:.105,y:.385},th,"squash",.03),Bt(20.66,99,10,"FREE",{w:.98,h:.5,y:.2},hi,"drop",.07),Bt(13.6,16,7,"240GB",{w:.94,h:.42,y:.2},th,"drop",.05),Bt(15.62,16.13,8,"MENU",{w:.98,h:.44,y:.2},hi,"rise",.05),Bt(16.64,18,8,"WIDGETS",{w:.97,h:.3,y:-.012},hi,"squash",.03)],Xt=Pt[2],le=Pt[3],Ct=Pt[4],Vt=Pt[7],ee=Pt[9],kt={x:i/2,y:t*.42,in:!1,over:null},Lt={x:i/2,y:-80,vx:0,vy:0,r:0},Kt={yaw:0,pitch:0,v:0,on:!1,px:0,py:0,moved:0},me=new ja,ke=new gt;addEventListener("pointermove",D=>{if(!ge("#dlg").open&&(kt.x=D.clientX,kt.y=D.clientY,kt.in=!0,kt.over=D.target,Kt.on)){let X=D.clientX-Kt.px,xt=D.clientY-Kt.py;Kt.px=D.clientX,Kt.py=D.clientY,Kt.moved+=Math.abs(X)+Math.abs(xt),Kt.yaw+=X*.0065,Kt.v=X*.0065,Kt.pitch=Te(Kt.pitch+xt*.0055,-2.3,1.1)}},{passive:!0}),document.addEventListener("pointerleave",()=>kt.in=!1);let j=()=>({x:kt.x/i-.5,y:(.5-kt.y/t)/Gt.asp}),Ft=D=>(ke.set(kt.x/i*2-1,1-kt.y/t*2),me.setFromCamera(ke,Gt.cam),me.intersectObject(D,!0)[0]),K={act:0,hot:-1,tapped:-1,vol:.4,light:1,seek:.3,song:"Dawn",edge:null,trail:[],done:!1,x:.5,y:.5,flash:0},bt=0,Dt=.5,Nt=.5,de=0,We=[1,5,0],hn=[["right",.62,.2],["top",.36,.68],["left",.3,.68],["bottom",.3,.72]],Ie=["Dawn","Clear Glass","Slow Orbit"],Wn=0,ni=null,ao=(D,X)=>D==="left"||D==="right"?[B0[D][1],X]:[X,B0[D][2]],ra=()=>{if(K.hot<0)return;K.tapped=K.hot,de=.16,ue("snap"),Pt[0].w.letters.forEach(X=>X.v&&(X.v.sy-=7))},Dn=.16,Ui={};function wl(D,X,xt){let yt=D<.6?0:1,Y=yt===0?D/.6:(D-.6)/.4,ft=kt.in&&xr?Ft(a.pad):null;ft?bt=1.2:bt-=X;let At,Mt;if(ft){let Ut=a.pad.worldToLocal(ft.point.clone());At=Te(Ut.x/a.padW+.5),Mt=Te(.5-Ut.y/a.padD)}else if(yt===0&&Y<.36){let Ut=Te(Y/.36*1.1-.02)*We.length,Ot=Math.min(We.length-1,Ut|0),pe=fs(Te((Ut-Ot)*2.1)),qt=We[Math.max(0,Ot-1)],he=We[Ot],He=Ii;At=we(He(qt)[0],He(he)[0],pe),Mt=we(He(qt)[1],He(he)[1],pe),Ut-Ot>.62&&Ui.last!==Ot&&(Ui.last=Ot,K.hot=he,ra()),Ut-Ot<.4&&Ui.last===Ot&&(Ui.last=-1)}else if(yt===0){let Ut=Te((Y-.36)/.64,0,.9999)*4,Ot=Ut|0,pe=Ut-Ot,[qt,he,He]=hn[Ot],_n=Ot?ao(hn[Ot-1][0],hn[Ot-1][2]):Ii(0),Mi=fs(Te(pe/.3)),Ee=ao(qt,he),Ze=ao(qt,we(he,He,fs(Te((pe-.3)/.6))));At=pe<.3?we(_n[0],Ee[0],Mi):Ze[0],Mt=pe<.3?we(_n[1],Ee[1],Mi):Ze[1]}else if(Y<Dn)At=we(.88,.12,fs(Y/Dn)),Mt=.5;else{let Ut=Te((Y-Dn)/(1-Dn)*1.35),Ot=-P/2-Ut*P*2.04;At=.5+.23*Math.cos(Ot),Mt=.5+.36*Math.sin(Ot)}let It=ft?1:Math.min(1,X*16);if(Dt=we(Dt,At,It),Nt=we(Nt,Mt,It),K.x=Dt,K.y=Nt,yt!==K.act&&(K.act=yt,K.trail=[],K.done=!1),yt===0){let Ut=k0(Dt,Nt),Ot=Ut?-1:H0(Dt,Nt);(Ot!==K.hot||Ut!==K.edge)&&(K.hot=Ot,K.edge=Ut,ni=Dt,ue("tick"))}if((de-=X)<0&&(K.tapped=-1),K.edge&&yt===0){let Ut=(pe,qt)=>Te((pe-qt)/(1-2*qt)),Ot=(pe,qt,he)=>{(qt*he|0)!==(K[pe]*he|0)&&ue("tick"),K[pe]=qt};K.edge==="right"?Ot("vol",1-Ut(Nt,bn),20):K.edge==="left"?Ot("light",.12+.88*(1-Ut(Nt,bn)),20):K.edge==="bottom"?Ot("seek",Ut(Dt,In),26):Math.abs(Dt-ni)>.2&&(Wn=(Wn+(Dt>ni?1:Ie.length-1))%Ie.length,K.song=Ie[Wn],ni=Dt,ue("pop"))}if(K.edge!=="left"&&(K.light+=(1-K.light)*Math.min(1,X*3)),yt===1)if(ft){Ui.free||(K.trail=[],Ui.free=!0,K.done=!1);let Ut=K.trail.at(-1);(!Ut||Math.hypot(Ut[0]-Dt,Ut[1]-Nt)>.012)&&K.trail.push([Dt,Nt]),K.trail.length>150&&K.trail.shift();let Ot=K.trail;Ot.length>34&&!K.done&&Math.hypot(Ot[0][0]-Dt,Ot[0][1]-Nt)<.12&&(K.done=!0,K.flash=1,ue("shutter"))}else if(Y<Dn){let Ut=fs(Y/Dn),Ot=we(.88,.12,Ut),pe=we(.88,.12,Te(Ut*1.7-.7));K.trail=[];for(let qt=0;qt<=20;qt++)K.trail.push([we(pe,Ot,qt/20),.5]);K.done=!1}else{Ui.free=!1;let Ut=Math.round(Te((Y-Dn)/(1-Dn)*1.35)*90);K.trail=[];for(let pe=0;pe<=Ut;pe++){let qt=-Math.PI/2-pe/90*Math.PI*2.04;K.trail.push([.5+.23*Math.cos(qt),.5+.36*Math.sin(qt)])}let Ot=Ut>=88;Ot&&!K.done&&(K.flash=1,ue("shutter")),K.done=Ot}K.flash=Math.max(0,K.flash-X*2.4),K.flash>0&&(n.key=null),nm(n,K),ge("#touch-l").textContent=yt?Y<Dn&&!ft?"Swipe.":"Circle it. Captured.":K.edge?"Ride every edge.":"Hold. Touch."}let Tl=cn(".win").map((D,X)=>({el:D,s:[0,0,100,100],v:[0,0,0,0],i:X})),Vs=[{z:[[.05,.12,.42,.5],[.5,.2,.36,.6],[.16,.5,.36,.4],[.62,.1,.33,.42]],k:""},{z:[[0,0,.5,1],[.5,0,.5,1],[-.6,.2,.5,.6],[1.1,.2,.5,.6]],k:"\u2303\u2325\u2190"},{z:[[0,0,.6667,1],[.6667,0,.3333,1],[-.6,.2,.5,.6],[1.1,.2,.5,.6]],k:"\u2303\u2325E"},{z:[[0,0,.5,.5],[.5,0,.5,.5],[0,.5,.5,.5],[.5,.5,.5,.5]],k:"\u2303\u2325U"},{z:[[0,0,.5,1],[.5,0,.5,.5],[-.6,.6,.5,.5],[.5,.5,.5,.5]],k:"\u2303\u2325Z"}],Mr=-1,$i=null,Al=["Floating","Halves","Two thirds","Quarters","Main and stack"];function Rl(D,X,xt){let yt=X<4?wn(_e(X,3.35,3.98)):1+D*3;$i&&(Math.abs(scrollY-$i.y)>t*.12?$i=null:yt=$i.n);let Y=Math.min(4,yt|0),ft=yt<1?yt:wn(_e(yt-Y,.22,.78)),At=Math.min(4,ft>.55?Y+1:Y),Mt=Vs[Y],It=Vs[Math.min(4,Y+1)];if(At!==Mr){let Ee=Mr;Mr=At,ge("#snap-keys").innerHTML=[...Vs[At].k].map(Ze=>`<kbd>${Ze}</kbd>`).join(""),Ee>=0&&At&&(ue("snap"),Xt.w.letters.forEach(Ze=>{Ze.v.sy-=4}))}let Ut=Math.max(8,i*.009),Ot=78,pe=92,qt=i-Ut*2,he=ge("#snap-pin").clientHeight-Ot-pe,He=Gt.asp<.8,_n=(Ee,Ze)=>He&&Ze&&Ze!==3?[Ee[1],Ee[0],Ee[3],Ee[2]]:Ee,Mi=Te(1-yt);Tl.forEach((Ee,Ze)=>{let bi=_n(Mt.z[Ze],Y),Ws=_n(It.z[Ze],Y+1),[gh,da,pa,ma]=bi.map((vs,_s)=>we(vs,Ws[_s],ft)),po=[Ut+gh*qt+Ut/2+Mi*Math.sin(Oe*.7+Ze*2)*14,Ot+da*he+Ut/2+Mi*Math.cos(Oe*.6+Ze)*12,pa*qt-Ut,ma*he-Ut];Ee.init||(Ee.s=[...po],Ee.init=1),po.forEach((vs,_s)=>{Ee.v[_s]+=((vs-Ee.s[_s])*300-Ee.v[_s]*27)*xt,Ee.s[_s]+=Ee.v[_s]*xt});let[ys,mo,Ol,Bl]=Ee.s;Ee.el.style.transform=`translate(${ys.toFixed(1)}px,${mo.toFixed(1)}px)`,Ee.el.style.width=Math.max(20,Ol).toFixed(1)+"px",Ee.el.style.height=Math.max(20,Bl).toFixed(1)+"px"})}let nh=[["hero","Start"],["touch","Touch"],["snap","Snap"],["shut","Shut"],["slap","Slap"],["copy","Copy"],["clean","Clean"],["widgets","Widgets"],["all","All 29"],["end","Get it"]],ds=ge("#notch"),gn={w:230,h:36,vw:0,vh:0},Cl=ge("#n-min"),Pl=-1,lo=60,I=112,it=cn(".nf"),ct=dm({chapters:nh,mirror:()=>St<.02,live:()=>[["Lid angle",Math.round(I)+"\xB0",I/180],["Scroll",Math.round(scrollY/Math.max(1,document.documentElement.scrollHeight-t)*100)+"%",scrollY/Math.max(1,document.documentElement.scrollHeight-t)],["Frames",Math.round(lo)+" / s",Te(lo/120)],["Volume",Math.round(K.vol*100)+"%",K.vol]]}),ut=D=>ct.set(D),rt=0;Cl.addEventListener("click",()=>ut(!0)),xr&&(ds.addEventListener("pointerenter",()=>{clearTimeout(rt),St||ut(!0)}),ds.addEventListener("pointerleave",()=>{rt=setTimeout(()=>ut(!1),260)})),document.addEventListener("pointerdown",D=>{ct.open&&!ds.contains(D.target)&&ut(!1)}),addEventListener("keydown",D=>D.key==="Escape"&&ut(!1));let St=0;function Qt(D,X,xt){let yt=i<720,Y=ct.busy?yt?200:330:yt?170:230,ft=D<6?wn(_e(D,5.3,6)):1-wn(_e(X,.86,.99));St=D>5.3&&D<7?ft:0,St>.02&&ct.open&&ut(!1);let At=ct.open&&St<.02,Mt=St?we(Y,i*1.02,Math.pow(St,1.25)):At?Math.min(i-16,640):Y,It=St?we(36,t*1.03,Math.pow(St,1.8)):At?yt?276:212:36;if(St)gn.w=Mt,gn.h=It,gn.vw=gn.vh=0;else{let qt=Math.min(xt,.02);gn.vw+=((Mt-gn.w)*260-gn.vw*21)*qt,gn.w+=gn.vw*qt,gn.vh+=((It-gn.h)*260-gn.vh*21)*qt,gn.h+=gn.vh*qt}ds.style.width=gn.w.toFixed(1)+"px",ds.style.height=Math.max(30,gn.h).toFixed(1)+"px";let Ut=St>.96?0:Te(gn.h*.42,14,60);ds.style.borderRadius=`0 0 ${Ut}px ${Ut}px`,Cl.style.opacity=String(St>.08||At?0:1);let Ot=St<.55?-1:X<.3?0:X<.58?1:2;Ot!==Pl&&(Pl=Ot,it.forEach((qt,he)=>qt.classList.toggle("on",he===Ot)),Ot===0&&ue("word"),Ot===1&&ue("plug"),Ot===2&&ue("pods"));let pe=Ot===0?$0(26):null;if(Ot===0&&D_.forEach((qt,he)=>{let He=pe?.1+.95*Math.min(1,pe[Math.abs(he-12.5)*1.5|0]*1.05):.12+.88*Math.pow(Math.abs(Math.sin(Oe*(1.7+he%5*.37)+he*1.3)*Math.sin(Oe*2.6+he*.55)),.8)*(.45+.55*Math.sin(he/25*Math.PI));qt.style.transform=`scaleY(${He.toFixed(3)})`}),Ot===1){let qt=fs(_e(X,.3,.5));ge("#fill").style.transform=`scaleX(${qt.toFixed(4)})`;let he=ge("#watt");he.textContent=Math.round(qt*140)+"W",he.style.setProperty("--k",(qt*100).toFixed(2)+"%")}if(Ot===2){let qt=fs(_e(X,.58,.76));cn(".v",ds).forEach(he=>he.setAttribute("stroke-dasharray",`${he.dataset.v*qt} 100`))}}let wt={y:0,r:0,vy:0,vr:0,cam:0,f:0,vf:0,tf:0},Wt=-1,re=[.5,.45],oe=-1,Jt=0,Ae=!1;function Pe(D,X){Wt>=0&&(sa=(sa+1)%Sl.length),Jt++,Wt=0,oe=0,re=[D/i,1-X/t];let xt=eh[Sl[(sa+1)%Sl.length]];Gt.floor("c",xt[0],xt[1]),Ct.w.kick(D/i-.5,(.5-X/t)/Gt.asp,1),wt.vy-=60,wt.vr+=(D<i/2?1:-1)*5,wt.cam=1,Jt%2&&(wt.tf-=P*2),ue("smack"),ge("#slap-l").textContent=["Slap to pause.","Again.","Harder.","It likes it.","Music paused.","Still works."][Math.min(Jt,5)]}let be=0,Ye=0,Ce=-1,ne=ge("#end-l"),yn=cn(".end-c,.foot");function Fe(D,X,xt){let yt=be;Ni?be=15.8:D>19.55||D<1.3?be=(be+X)%ym:be=0;let Y=D>19.55;for(let[Mt,It]of Object.entries(je))Y&&yt<It&&be>=It&&ue({drop:"snap",fill:"snap",copy:"pop",open:"pop",paste:"paper",play:"key",next:"tick",bin1:"paper",bin2:"paper"}[Mt]);for(let[Mt,It,Ut]of af)yt<It&&be>=It&&(Xe(cs.indexOf(Mt),!0),Y&&ue("key")),(yt<Ut&&be>=Ut||be<yt)&&Xe(cs.indexOf(Mt),!1);xt-Ye>24&&(Ye=xt,_m(D<1.3?s:n,be,y,r));let ft=_e(D,20.62,20.86),At=lf.findLastIndex(([Mt])=>be>=Mt);At!==Ce&&(Ce=At,ne.textContent=String(lf[At][1])),ne.style.opacity=String(D>19.8?1-_e(D,20.5,20.62):0),yn.forEach(Mt=>{Mt.style.opacity=String(ft),Mt.style.visibility=ft?"":"hidden",Mt.style.transform=`translateY(${(1-wn(ft))*60}px)`})}let ie=0,Qs=0,Oe=0,br=cn(".hero-line"),Le=ge("#stage");Le.addEventListener("pointerdown",D=>{let X=ie===0?Gt.title.hit(Mm(D)):-1;if(X>=0&&Gt.title.open<.3){Gt.title.tap(X),ue("note",X);return}let xt=ie===0||ie===1||ie===10?df():-1;if(!(xt>=0&&(gs=cs[xt],ff(gs,"mac"),ie===1))){if(ie===5){Pe(D.clientX,D.clientY);return}if(ie===1&&Ft(a.pad)){K.act===0?ra():(K.trail=[],K.done=!1);return}(ie===0||ie===10)&&Ft(o)&&(Kt.on=!0,Kt.px=D.clientX,Kt.py=D.clientY,Le.setPointerCapture(D.pointerId),Le.style.cursor="grabbing")}}),addEventListener("keydown",D=>{D.code==="Space"&&ie===5&&!/BUTTON|A|INPUT/.test(document.activeElement?.tagName)&&(D.preventDefault(),Pe(i*(.3+Math.random()*.4),t*.5))});let Nn=a.caps.map(()=>({v:0,to:0})),kn=new ce,Xe=(D,X)=>{D>=0&&(Nn[D].to=X?1:0,X&&(Nn[D].v=Math.max(Nn[D].v,.55)))},Hn={AltLeft:"\u2325",AltRight:"\u2325",MetaLeft:"\u2318",MetaRight:"\u2318",ShiftLeft:"\u21E7",ShiftRight:"\u21E7",ControlLeft:"\u2303",ControlRight:"\u2303",ArrowLeft:"\u2190",ArrowRight:"\u2192",ArrowUp:"\u2191",ArrowDown:"\u2193",Enter:"\u23CE",Backspace:"\u232B",Tab:"\u21E5",Escape:"esc",Space:"space",CapsLock:"\u21EA",Minus:"-",Equal:"=",BracketLeft:"[",BracketRight:"]",Backslash:"\\",Semicolon:";",Quote:"'",Comma:",",Period:".",Slash:"/",Backquote:"`"},oa=D=>Hn[D]||D.replace(/^(Key|Digit|Numpad)/,""),ps=ge("#hud"),ms=new Map;function ff(D,X){if(ms.has(D))return;let xt=cs.indexOf(D),yt=oa(D),Y=cn("main kbd").filter(Mt=>Mt.textContent===yt&&Mt.getBoundingClientRect().top<t&&Mt.getBoundingClientRect().bottom>0),ft=null;Xe(xt,!0),Y.forEach(Mt=>Mt.classList.add("dn")),!Y.length&&X!=="mac"&&!(c.visible&&xt>=0&&ie!==4&&ie!==9)&&(ft=document.createElement("kbd"),ft.textContent=yt,ft.className=yt.length>2?"wide":"",ps.append(ft),requestAnimationFrame(()=>ft.classList.add("dn"))),ms.set(D,{i:xt,els:Y,cap:ft}),ue(D==="Space"?"space":"key");let At=yt.length===1?yt.toUpperCase():"";At&&(Pt.forEach(Mt=>Mt.on&&Mt.w.letters.forEach(It=>{It.ch===At&&(It.v.sy-=13,It.v.sx+=3)})),ie===0&&Gt.title.letters.forEach(Mt=>{Mt.ch===At&&(Mt.v.z-=2.2,Mt.v.rx+=11)}))}function aa(D){let X=ms.get(D);X&&(ms.delete(D),Xe(X.i,!1),X.els.forEach(xt=>xt.classList.remove("dn")),X.cap&&(X.cap.classList.remove("dn"),setTimeout(()=>{X.cap.classList.add("go"),setTimeout(()=>X.cap.remove(),260)},240)),ue("up"))}addEventListener("keydown",D=>{if(!D.repeat){if(ff(D.code,"kb"),ie===2&&D.ctrlKey&&D.altKey){let X={ArrowLeft:1,ArrowRight:1,KeyE:2,KeyU:3,KeyZ:4}[D.code];X&&(D.preventDefault(),$i={n:X,y:scrollY})}ie===6&&D.shiftKey&&(D.metaKey||D.ctrlKey)&&D.code==="KeyV"&&(D.preventDefault(),ue("paper")),(D.key==="Tab"||D.metaKey)&&setTimeout(()=>[...ms.keys()].forEach(X=>!/^(Meta|Shift|Alt|Control)/.test(X)&&aa(X)),180)}}),addEventListener("keyup",D=>{aa(D.code),/^Meta/.test(D.code)&&[...ms.keys()].forEach(aa)}),addEventListener("blur",()=>[...ms.keys()].forEach(aa));let gs=null,df=()=>{let D=c.visible&&Ft(a.well);if(!D)return-1;let X=o.worldToLocal(D.point.clone());return a.keyAt(X.x,X.z)};document.addEventListener("pointerdown",D=>{let X=D.target.closest?.("main kbd");X&&(X.classList.add("dn"),ue("key"),gs=X)}),addEventListener("pointerup",()=>{gs!==null&&(typeof gs=="string"?aa(gs):(gs.classList.remove("dn"),ue("up")),gs=null)});let Mm=D=>({x:D.clientX/i-.5,y:(.5-D.clientY/t)/Gt.asp}),pf=()=>{Kt.on=!1,Le.style.cursor=""};Le.addEventListener("pointerup",pf),Le.addEventListener("pointercancel",pf);let Sr=null,Ki=-1,la=null,ca=-1;El.addEventListener("pointermove",D=>{la=D.clientX,ca=-1}),El.addEventListener("pointerleave",()=>la=null),oo.forEach((D,X)=>{D.addEventListener("focus",()=>ca=X),D.addEventListener("blur",()=>ca=-1)});let ih=76,Se={on:!1,x0:0,x:0,from:0,pos:0,hit:-1,to:-1,until:0,was:!1},sh=()=>i<720,rh=D=>{let X=dn.length-1,[xt,yt]=uo[9],Y=xt+(yt-t)*((Te(D,0,X)+.5)/(X+.99));Se.to=Te(D,0,X),Se.until=performance.now()+700,fi?fi.scrollTo(Y,{duration:.5}):scrollTo(0,Y)},mf=D=>{ie!==9||!sh()||!D.isPrimary||(Se.on=!0,Se.x0=Se.x=D.clientX,Se.from=Se.pos,Se.hit=oo.indexOf(D.target.closest?.("button")))};El.addEventListener("pointerdown",mf),ge("#stage").addEventListener("pointerdown",mf),addEventListener("pointermove",D=>{Se.on&&D.isPrimary&&(Se.x=D.clientX)},{passive:!0}),addEventListener("pointerup",D=>{if(!Se.on||!D.isPrimary)return;Se.on=!1;let X=Se.x-Se.x0,xt=Math.round(Se.from-X/ih);Math.abs(X)>22?rh(xt===Math.round(Se.from)?xt-Math.sign(X):xt):Se.hit>=0&&rh(Se.hit)}),addEventListener("pointercancel",()=>Se.on=!1),oo.forEach((D,X)=>D.addEventListener("focus",()=>{sh()&&D.matches(":focus-visible")&&rh(X)}));function bm(D,X){let xt=dn.length-1,yt=D*(xt+.99),Y;if(Se.to>=0&&(Math.abs(yt-Se.to-.5)<.2||performance.now()>Se.until)&&(Se.to=-1),Se.on&&Math.abs(Se.x-Se.x0)>6)Y=Te(Se.from-(Se.x-Se.x0)/ih,-.4,xt+.4),yt=Math.round(Te(Y,0,xt))+.5;else if(Se.to>=0)Y=Se.to,yt=Y+.5;else{let ft=yt-.5,At=Math.floor(ft);Y=Te(At+wn(Te((ft-At-.22)/.56)),0,xt)}gf(Te(yt|0,0,xt)),Se.pos=we(Se.pos,Y,Se.on||Ni?1:Math.min(1,X*14)),Se.was=!0,oo.forEach((ft,At)=>{let Mt=At-Se.pos,It=Math.abs(Mt);ft.style.visibility=It>4?"hidden":"",It<=4&&(ft.style.transform=`translate3d(${(Mt*ih+Math.sign(Mt)*Math.min(1,It)*9).toFixed(1)}px,0,0) scale(${(1+.42*Math.pow(Math.max(0,1-It),1.5)).toFixed(3)})`)})}let ha=0,gf=D=>{D!==Ki&&(Ki=D,ha=Oe,dn[D][0]==="KNOCK"&&(wt.vy-=8),ue("note",D%15),Vt.w.set(dn[D][0],Vt.o),Vt.w.state!=="off"&&Vt.w.enter("squash",.018),ge("#all-l").textContent=dn[D][1])};function Sm(D,X){if(sh())return bm(D,X);Se.was&&(Se.was=!1,oo.forEach(Y=>Y.style.transform=Y.style.visibility=""));let xt=oo.map(Y=>Y.getBoundingClientRect()),yt=D*(dn.length-.01);if(ca>=0)yt=ca+.5;else if(la!=null){let Y=0,ft=1e9;xt.forEach((At,Mt)=>{let It=Math.abs(At.left+At.width/2-la);It<ft&&(ft=It,Y=Mt)}),yt=Y+Te((la-xt[Y].left)/xt[Y].width)-.001}gf(Te(yt|0,0,dn.length-1)),oo.forEach((Y,ft)=>{let At=Math.abs(ft+.5-yt),Mt=1+1.05*Math.pow(Math.max(0,Math.cos(Math.min(At/3.2,1)*Math.PI/2)),2);Y._k=we(Y._k||1,Mt,Math.min(1,X*18)),Y.style.setProperty("--k",Y._k.toFixed(3))})}let Em=cs.indexOf("MetaLeft"),wm=cs.indexOf("ShiftLeft"),Tm=cs.indexOf("KeyC"),Am=cs.indexOf("KeyV"),Rm=ge("#copy-l"),Il=ge("#copy-k"),oh=0,ah=0,yf=null;function Cm(D,X){let xt=_e(D,11.45,11.9),yt=Ml.filter(qt=>X>qt+yr*.32).length,Y=zs.filter(([qt])=>X>qt+yr*.36).length,ft=[X.toFixed(4),xt.toFixed(3)].join(),At=(qt,he)=>X>qt+yr*(he-.14)&&X<qt+yr*(he+.16),Mt=Ml.some(qt=>At(qt,.32)),It=zs.some(([qt])=>At(qt,.36)),Ut=D>11.4&&D<13.7;Ut&&yf!==ft&&(yf=ft,mm(n,y,X,xt)),yt!==oh&&(yt>oh&&ue("pop"),oh=yt),Y!==ah&&(Y>ah&&ue("paper"),ah=Y);let Ot=qt=>ms.has(qt);Xe(Em,Ot("MetaLeft")||Ut&&(Mt||It)),Xe(Tm,Ot("KeyC")||Ut&&Mt),Xe(wm,Ot("ShiftLeft")||Ut&&It),Xe(Am,Ot("KeyV")||Ut&&It);let pe=X>.5;Il.dataset.k!==String(pe)&&(Il.dataset.k=String(pe),Il.innerHTML=(pe?"\u21E7\u2318V":"\u2318C").split("").map(qt=>`<kbd>${qt}</kbd>`).join("")),cn("kbd",Il).forEach(qt=>qt.classList.toggle("dn",Mt||It)),Rm.textContent=X<.44?"Copy away.":X<.57?"It keeps them all.":"Paste any of them."}let Er=[["Holiday 4K.mov",14,"f1",1],["Portfolio.pdf",1,"f2",0],["Old backup.zip",47,"f3",1],["Windows.iso",6,"f4",1],["Mum\u2019s birthday.mov",9,"f5",0],["Logo copy copy.psd",3,"f2",1],["Installer (7).dmg",22,"f3",1],["Everything old.zip",44,"f4",1]],wr=ge("#deck");wr.innerHTML=Er.map(([D,X,xt])=>`<div class="fcard"><i class="${xt}"></i><b>${X}<small>GB</small></b><span>${D}</span><em class="bin">BIN</em><em class="kp">KEEP</em></div>`).join("");let vf=cn(".fcard",wr).map(D=>({el:D,em:cn("em",D),x:0,v:0})),Ll=Er.map(D=>D[3]),Xn={on:!1,x:0,i:-1,px:0},co=240,Tr=0,_f=(D,X)=>{Ll[D]=X?1:0;let[xt,yt]=uo[7],Y=xt+(yt-t)*(.05+.9*(D+1.02)/Er.length);fi?fi.scrollTo(Y,{duration:.55}):scrollTo(0,Y)};wr.addEventListener("pointerdown",D=>{D.target.closest(".fcard")===vf[Tr]?.el&&(Xn.on=!0,Xn.i=Tr,Xn.px=D.clientX,Xn.x=0,wr.setPointerCapture(D.pointerId),ue("paper"))}),wr.addEventListener("pointermove",D=>{Xn.on&&(Xn.x=D.clientX-Xn.px)});let xf=()=>{Xn.on&&(Xn.on=!1,Math.abs(Xn.x)>70&&_f(Xn.i,Xn.x<0))};wr.addEventListener("pointerup",xf),wr.addEventListener("pointercancel",xf),addEventListener("keydown",D=>{ie===7&&Tr<Er.length&&(D.code==="ArrowLeft"||D.code==="ArrowRight")&&(D.preventDefault(),_f(Tr,D.code==="ArrowLeft"))});function Pm(D,X,xt){let yt=_e(X,.05,.95)*Er.length,Y=wn(_e(D,13.45,14)),ft=0,At=240;vf.forEach((Mt,It)=>{let Ut=wn(_e(yt-It,.34,1)),Ot=Ll[It]?-1:1,pe=Xn.on&&Xn.i===It;Ut>.5&&(ft=It+1,Ll[It]&&(At+=Er[It][1]));let he=pe?Xn.x:Ot*Ut*(i*.62+200);Mt.v+=((he-Mt.x)*420-Mt.v*34)*Math.min(xt,.02),Mt.x+=Mt.v*Math.min(xt,.02),Ni&&(Mt.x=he);let He=Math.min(3.4,Math.max(0,It-(yt|0)-wn(_e(yt%1,.34,1)))),_n=Mt.x/170;Mt.el.style.transform=`translate(-50%,-50%) translate(${Mt.x.toFixed(1)}px,${(He*15+(1-Y)*t*.9+Math.abs(Mt.x)*.06).toFixed(1)}px) rotate(${(Mt.x*.028+(It%2?1:-1)*He*1.9).toFixed(2)}deg) scale(${(1-He*.045).toFixed(3)})`,Mt.el.style.zIndex=String(50-It),Mt.el.style.visibility=Math.abs(Mt.x)>i*.6+180||He>3.3?"hidden":"",Mt.em[0].style.opacity=String(Te(-_n)),Mt.em[1].style.opacity=String(Te(_n))}),ft!==Tr&&(ue(ft>Tr?Ll[ft-1]?"paper":"tick":"hover"),Tr=ft),At!==co&&(At>co&&ue("pop"),co=At,ee.w.set(At+"GB",ee.o),ee.w.letters.forEach(Mt=>Mt.v&&(Mt.v.sy+=5))),ee.text=co+"GB",ge("#clean-l").textContent=ft>=Er.length?"Room for more.":"Swipe your disk clean."}let Ji=[["storage","376 GB","M4 13h16v6H4zM6 13l2-8h8l2 8M16.500 16.200h.01"],["windows","Layouts","M4 5h16v14H4zM12 5v14M12 12h8"],["awake","Awake","M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2"],["hinge","112\xB0","M4 19h16M5 19L9 5h11"],["heat","48\xB0","M10 13.500V5a2 2 0 0 1 4 0v8.500a4.500 4.500 0 1 1-4 0zM12 9v8"]],Un=Pn.SW/1512,ui=640,ua=450,lh=new dr(2048,1440),Fi=new Yt(new ai(ui*Un,ua*Un),new ln({map:lh.tex,transparent:!0,depthWrite:!1})),Mf=Ji.map(([D])=>Object.assign(new Image,{src:`/assets/widgets/menu-${D}.webp`}));Fi.position.set(Pn.SW/2-ui*Un/2,Pn.CHIN+Pn.SH-ua*Un/2,.042),Fi.visible=!1,Fi.renderOrder=3,a.lid.add(Fi);let Dl=-1,Nl=0,ch=0,ji=[],hh=D=>Te(ji[D].x+ji[D].w/2,156,ui-156),ho=ge("#mbar");function bf(D,X,xt=0){let yt=Math.round(xt*12)/12,Y=`rgba(255,255,255,${1-yt})`;lh.draw([D,yt,X.toFixed(3),Mf[Math.max(0,D)].complete].join(),(ft,At)=>{let Mt=At/ui,It='"SF Pro Text",-apple-system,"Helvetica Neue",Arial,sans-serif';ft.clearRect(0,0,At,lh.H),ft.scale(Mt,Mt),ft.textBaseline="middle",ft.lineJoin=ft.lineCap="round",ft.font=`600 15px ${It}`,ft.fillStyle=Y,ft.shadowColor=`rgba(0,14,36,${.7*(1-yt)})`,ft.shadowBlur=20,ft.textAlign="right";let Ut=new Date().toLocaleTimeString([],{hour:"numeric",minute:"2-digit"});ft.fillText(Ut,ui-20,18);let Ot=ui-20-ft.measureText(Ut).width-12;ft.textAlign="left",ji=[];for(let Ee=Ji.length-1;Ee>=0;Ee--){let[,Ze,bi]=Ji[Ee],Ws=34+ft.measureText(Ze).width+10;Ot-=Ws,ji[Ee]={x:Ot,w:Ws},Ee===D&&yt<1&&(ft.fillStyle=`rgba(255,90,31,${1-yt})`,ft.beginPath(),ft.roundRect(Ot,4,Ws,28,14),ft.fill()),ft.save(),ft.translate(Ot+9,8.5),ft.scale(19/24,19/24),ft.lineWidth=2.1,ft.strokeStyle=Y,ft.stroke(new Path2D(bi)),ft.restore(),ft.fillStyle=Y,ft.fillText(Ze,Ot+34,18.5),Ot-=4}ft.shadowColor="transparent",ho.firstChild||(ho.innerHTML=Ji.map(([,Ee,Ze],bi)=>`<i style="left:${ji[bi].x}px;width:${ji[bi].w}px"><svg viewBox="0 0 24 24"><path d="${Ze}"/></svg>${Ee}</i>`).join("")+'<i class="clk"></i>'),ho.lastChild.textContent=Ut,[...ho.children].forEach((Ee,Ze)=>Ee.classList.toggle("on",Ze===D));let pe=Mf[D];if(D<0||!pe.complete||!pe.naturalWidth)return;let qt=296,he=qt*pe.naturalHeight/pe.naturalWidth,He=1-Math.pow(1-X,3),_n=.93+.07*He,Mi=hh(D);ft.globalAlpha=Math.min(1,X*2.2),ft.translate(Mi,47-10*(1-He)),ft.scale(_n,_n),ft.save(),ft.shadowColor="rgba(0,15,40,.5)",ft.shadowBlur=60,ft.shadowOffsetY=30,ft.fillStyle="#f5f5f5",ft.beginPath(),ft.roundRect(-qt/2,0,qt,he,17),ft.fill(),ft.restore(),ft.beginPath(),ft.roundRect(-qt/2,0,qt,he,17),ft.clip(),ft.drawImage(pe,-qt/2,0,qt,he),Ji[D][0]==="hinge"&&(ft.fillStyle="#f5f5f5",ft.fillRect(-qt/2+6,44,90,38),ft.fillStyle="#262626",ft.font=`700 32px ${It}`,ft.fillText("112\xB0",-qt/2+11,64)),Ji[D][0]==="heat"&&["48 / 56 \xB0C","31 \xB0C","38 \xB0C"].forEach((Ee,Ze)=>{let bi=[49,73,97][Ze];ft.fillStyle="#f5f5f5",ft.fillRect(qt/2-96,bi-11,94,22),ft.fillStyle="#262626",ft.font=`500 12.5px ${It}`,ft.textAlign="right",ft.fillText(Ee,qt/2-13,bi)})})}bf(-1,0);let Im=[["dawn-storage-medium","ink-lid-small","paper-clipboard-medium","ink-battery-small","ink-system-medium","dawn-awake-small","ink-pad-medium","paper-storageRing-small","dawn-wifi-medium","ink-processor-small","ink-timer-medium"],["ink-switches-medium","dawn-timer-small","ink-cleanup-medium","paper-heat-small","dawn-playing-medium","ink-storageBig-small","paper-ports-medium","dawn-memory-small","ink-devices-medium","dawn-light-small","ink-layouts-medium"]],Sf=["#wr1","#wr2"].map((D,X)=>{let xt=ge(D);return xt.innerHTML=Im[X].map(yt=>`<img src="/assets/widgets/${yt}.webp" class="${yt.split("-")[2]}" alt="" fetchpriority="low" decoding="async">`).join(""),xt});function Lm(D,X,xt){let yt=vt(D),Y=-1;if(xr&&kt.in&&yt>.98)for(let It=0;It<Ji.length;It++){ii.set(ji[It].x*Un-ui*Un/2,ua/2*Un,0);let Ut=Gt.project(Fi.localToWorld(ii));ii.set((ji[It].x+ji[It].w)*Un-ui*Un/2,(ua/2-36)*Un,0);let Ot=Gt.project(Fi.localToWorld(ii));kt.x>Ut.x&&kt.x<Ot.x&&kt.y>Math.min(Ut.y,Ot.y)-8&&kt.y<Math.max(Ut.y,Ot.y)+8&&(Y=It)}let ft=yt<.55?-1:Y>=0?Y:Te(_e(X,.2,.52)*Ji.length|0,0,Ji.length-1);Fi.visible=D>15.3&&D<16.8,ft!==Dl&&(Dl=ft,Nl=0,ft>=0&&ue("tick")),Nl=Ni?1:Math.min(1,Nl+xt/.26),Fi.visible&&bf(ft,ft<0?0:Nl,_e(yt,.55,.95));let At=_e(X,.62,1),Mt=wn(_e(X,.62,.76));Sf.forEach((It,Ut)=>{let Ot=It.scrollWidth,pe=Math.max(0,Ot-i),qt=Ut?1-At:At,he=we(Ut?-pe-i*1.05:i*1.05,0,Mt)-pe*qt*Mt;It.style.transform=`translate3d(${he.toFixed(1)}px,0,0)`,It.style.visibility=Mt>.001?"":"hidden"})}let Ef=0,wf=!1,Ul=105,Dm=cn("main>section"),fi=Ni?null:new Vp({lerp:.095,wheelMultiplier:1.15}),uo=[],uh=()=>{Gt.resize(),i=Gt.w,t=Gt.h,uo=Dm.map(D=>[D.offsetTop,D.offsetHeight]),Gt.title.layout({w:.965,h:.42,y:ht()?-.22:-.255})};uh(),addEventListener("resize",()=>{(xr||document.documentElement.clientWidth!==i)&&uh()});let qn=ge("#dlg"),fa=cn("[role=tab]",qn),Nm=cn("[role=tabpanel]",qn),Fl=(D,X)=>{fa.forEach((xt,yt)=>{xt.setAttribute("aria-selected",D===yt),xt.tabIndex=D===yt?0:-1,Nm[yt].hidden=D!==yt}),ge(".dlg-b",qn).scrollTop=0,X&&fa[D].focus()},Tf=()=>{!qn.open||qn.classList.contains("bye")||(qn.classList.add("bye"),ue("sink"),setTimeout(()=>{qn.classList.remove("bye"),qn.close()},Ni?0:200))};document.addEventListener("click",D=>{!D.target.closest("[data-dl]")||!qn.showModal||D.metaKey||D.ctrlKey||(D.preventDefault(),ut(!1),Fl(0),ge("#dl-note").textContent=ge("#ver").textContent,qn.showModal(),kt.in=!1,kt.over=null,Kt.on=!1,document.documentElement.classList.add("modal"),fi?.stop(),ue("pop"))}),fa.forEach((D,X)=>{D.addEventListener("click",()=>{Fl(X),ue("tick")}),D.addEventListener("keydown",xt=>{let yt={ArrowRight:1,ArrowLeft:-1}[xt.key];yt&&(xt.preventDefault(),Fl((X+yt+fa.length)%fa.length,!0))})}),qn.addEventListener("close",()=>{document.documentElement.classList.remove("modal"),fi?.start()}),qn.addEventListener("cancel",D=>{D.preventDefault(),Tf()}),qn.addEventListener("click",D=>{(D.target===qn||D.target.closest(".dlg-x"))&&Tf()}),["keydown","keyup"].forEach(D=>qn.addEventListener(D,X=>X.stopPropagation())),ge("#dl-go").addEventListener("click",()=>{Fl(0),ge("#dl-note").textContent="Downloading. Now follow the steps above.",ue("plug")}),cn('a[href^="#"]').forEach(D=>D.addEventListener("click",X=>{X.preventDefault(),ut(!1);let xt=ge(D.getAttribute("href")),yt=xt.offsetTop+(xt.offsetHeight-t)*(xt.id==="hero"?0:xt.id==="end"?1:.12);fi?fi.scrollTo(yt,{duration:1.6,easing:fs}):scrollTo(0,yt)}));let Um=D=>{let X=t;for(let xt=0;xt<uo.length;xt++){let[yt,Y]=uo[xt],ft=yt+Y-X;if(D<ft||xt===uo.length-1)return 2*xt+_e(D,yt,ft);if(D<yt+Y)return 2*xt+1+(D-ft)/X}return 0},Af=new ri,fo={p:new Q,q:new ri,s:new Q},Gs={p:new Q,q:new ri,s:new Q},ii=new Q,Fm=cn("[data-glass]"),fh={win:[.05,0,0],dock:[.1,2.2,0],pill:[-.62,2,0]},dh=performance.now(),ph=null,U_=0,mh=[.1,.8,1.2,1.7,2.1,2.5,2.8,3.2,3.8,4.3,5,5.6,6.2,6.8,7.3,7.9,8.3,8.8,9.3,9.7,10.2,11,11.7,12.1,12.6,13.2,13.8,14.4,15,15.7,16.1,16.35,16.7,17.2,17.8,18.1,18.5,18.9,19.5,20.2,20.7,21],Ar=document.documentElement.classList.contains("boot")?0:-1,Rf=0;Ar===0&&fi?.stop();let Om=()=>{if(Ar<0)return null;let D=Ar++,X=D>>1;return D||(Rf=performance.now()),X<mh.length&&performance.now()-Rf<4500?(D%6||ge("#boot")?.style.setProperty("--p",(.1+.9*X/mh.length).toFixed(2)),mh[X]):(Ar<1e4&&(Ar=1e4,be=0,Sr=null),Ar<10008||(Ar=-1,be=0,window.__open?.(),fi?.start()),null)},vn={};function Cf(D){requestAnimationFrame(Cf),fi?.raf(D);let X=Math.min((D-dh)/1e3,.05),xt=D-dh;dh=D,xt>1&&xt<200&&(lo=we(lo,1e3/xt,.04)),Oe=Ni?0:D/1e3;let yt=X>.018?2:1;xt<90&&xt>30&&!document.hidden?Gt.slow+=xt:xt<=30&&(Gt.slow=Math.max(0,Gt.slow-xt*2)),Gt.slow>2e3&&Gt.quality>.7&&(Gt.quality=Math.max(.7,Gt.quality-.15),Gt.slow=0,uh()),cm(Te(Math.abs(fi?fi.velocity:0)/130));let Y=Om()??Um(scrollY),ft=Math.min(10,Y/2|0),At=Math.min(1,Y-2*ft),Mt=Y-2*ft>1?Y-2*ft-1:0;ie=Mt>.5?Math.min(10,ft+1):ft,Qs=At;let It=Et=>Te(Y-2*Et),Ut=uf(ft,At),Ot=uf(Math.min(10,ft+1),0),pe=Ut+"|"+Ot;pe!==ph&&(ph=pe,Gt.floor("a",...eh[Ut]),Gt.floor("b",...eh[Ot])),Gt.f.wipe.value=Mt,Gt.f.ptr.value.set(we(Gt.f.ptr.value.x,kt.x/i,.04),we(Gt.f.ptr.value.y,1-kt.y/t,.04));let qt=_e(Y,1,1.6)*(1-_e(Y,3.2,3.8)),he=mt(Y),He=I=he[7],_n=Y>8.46&&Y<9.99?1:Y>8&&Y<9?1-_e(He,4,62):0,Mi=_n*(1-_e(Y,9.45,9.9));Gt.f.dim.value=1-_n*.995,Gt.scene.environmentIntensity=we(.62,.1,Mi)*we(1,.42,qt),Gt.key.intensity=we(1.5,.25,Mi)*we(1,.3,qt),Gt.rim.intensity=we(.35,2.2,Mi);let Ee=vt(Y),Ze=St>.5||Ee>.3&&Ee<.93||_n>.5||L_.has(Mt>.93?Ot:Ut);document.querySelector(".top").style.color=Ze&&!(_n<.5&&Ut==="alu")?"#fff":hi;{let Et=Y<=1.3||Y>16.9&&Y<19.4?s.tex:n.tex;n.mat.map!==Et&&(n.mat.map=Et)}if(be&&Y>1.3&&Y<19&&(be=0,af.forEach(([Et])=>Xe(cs.indexOf(Et),!1))),Y>1.3&&Y<3.9)wl(It(1),X,Oe);else if(Y>=19.4||Y<=1.3)Fe(Y,X,D);else if(Y>16.9){if(D-Ef>30&&(Ef=D,pm(s,Math.max(0,Ki),Ni?1.2:Oe-ha,y,{lid:Ul,widgets:Sf.flatMap(Et=>cn("img",Et))})),dn[Ki]?.[0]==="SLAP"&&ie===9&&!Ni){let Et=(Oe-ha)%2.6;Et>.5&&!wf&&(wt.vy-=16,wt.vr+=1.6),wf=Et>.5}}else Y>11.4&&Y<13.7||n.draw(Y>15?"m":"w",(Et,ze)=>{n.wall(y),n.bar(Et,ze,"Finder",Y<15)});if(O(Y,X),ge("#opt").classList.toggle("on",Y>1.8&&Y<3.2),c.visible){Xe(f,ms.has("AltRight")||gs==="AltRight"||Y>1.75&&Y<3.2);let Et=!1,ze=xr&&kt.in&&(ie===0||ie===1||ie===10)&&!Kt.on?df():-1;Nn.forEach((Je,Tn)=>{let di=we(Je.v,Je.to,Math.min(1,X*(Je.to?38:15))),Oi=Tn===ze?1:0;(Math.abs(di-Je.v)>.001||Je.h!==Oi)&&(Je.v=di,Je.h=Oi,a.setKey(Tn,di),a.keys.setColorAt(Tn,kn.copy(h).lerp(u,di)),Oi&&di<.1&&(kn.set("#3a3d42"),a.keys.setColorAt(Tn,kn)),Et=!0)}),Et&&(a.keys.instanceColor.needsUpdate=!0),Le.style.cursor=Kt.on?"grabbing":ze>=0?"pointer":""}if(Y>2.95&&Y<6.1&&Rl(It(2),Y,Math.min(X,.02)),Qt(Y,It(3),X),Y>11.2&&Y<14.1&&Cm(Y,It(6)),Y>13.2&&Y<16.1&&Pm(Y,It(7),X),Y>15.2&&Y<18.1&&Lm(Y,It(8),X),Y>17.2&&Y<20.1&&Sm(It(9),X),Y>7.4&&Y<9){let Et=Math.round(He)+"\xB0";le.w.text!==Et&&(le.w.text&&ue("cog",He/118),le.w.set(Et,le.o)),le.w.color(_n>.02?new ce(hi).lerp(new ce("#ff5a1f"),Te(_n*1.6)):hi),ge("#shut-l").style.color=_n>.4?"#fff":hi,ge("#shut-l").textContent=He<3?"Lid shut. Still working.":"Close it."}Y>10.14&&Y<10.9&&!Ae&&(Ae=!0,Pe(i*.5,t*.55)),ge("#copy-l").style.color=ge("#slap-l").style.color=ge(".foot").style.color=hi,ge("#all-l").style.color=ge("#touch-l").style.color=ge("#clean-l").style.color="#fff";let bi=kt.in&&xr?j():null;for(let Et of Pt){let ze=Y>=Et.from&&Y<Et.to;ze&&!Et.on?(Et.on=!0,(Et!==Vt||!Et.w.text)&&Et.w.set(Et.text,Et.o),Et===Vt&&Ki>=0&&Et.w.set(dn[Ki][0],Et.o),Et.w.enter(Ni?"wide":Et.swap==="out"&&Y>(Et.from+Et.to)/2?"fromLeft":Et.swap==="in"&&Y>Et.from+.5?"rise":Et.mode,Et.step),Et!==Vt&&ue("word")):!ze&&Et.on&&(Et.on=!1,Et.w.leave(Y>=Et.to?Et.swap==="out"?"left":1:Et.swap==="in"?"right":-1),Y>2*Et.sec+1.98&&Et.w.hide()),Et.w.shift=Y>2*Et.sec+1?Math.min(1.2,Y-2*Et.sec-1)/Gt.asp:0;for(let Je=0;Je<yt;Je++)Et.w.step(X/yt,bi)}Y<2.1&&br.forEach(Et=>Et.style.opacity=String(1-_e(Y,.35,.7)));let Ws=Y<1.15;if(Gt.title.open=Ni?0:Math.pow(_e(Y,.02,1.05),1.25)*3.1,Ws)for(let Et=0;Et<yt;Et++)Gt.title.step(X/yt,Oe,bi);Kt.on||(Kt.yaw+=Kt.v,Kt.v*=Math.pow(.04,X),ie!==0&&ie!==10&&(Kt.yaw*=Math.pow(.02,X),Kt.pitch*=Math.pow(.02,X))),Y>11.3&&wt.tf&&(wt.f-=Math.round(wt.f/(2*P))*2*P,wt.tf=0),wt.vy+=(-wt.y*300-wt.vy*13)*X,wt.y+=wt.vy*X,wt.vr+=(-wt.r*260-wt.vr*11)*X,wt.r+=wt.vr*X,wt.cam*=Math.pow(.002,X),wt.vf+=((wt.tf-wt.f)*26-wt.vf*8.6)*X,wt.f+=wt.vf*X,Ul=we(Ul,ie===9&&dn[Ki]?.[0]==="HINGE"&&!Ni?88+24*Math.cos((Oe-ha)*1.5):He,Math.min(1,X*7));let gh=Y>17&&Y<19.4?Ul:He,da=ie===1?.25:1,pa=(kt.x/i-.5)*da,ma=(kt.y/t-.5)*da,po=Gt.size(he[3]*(ht()?1.55:1));c.position.set(he[1]*Gt.vw,he[2]*Gt.vh+wt.y*.12+Math.sin(Oe*.9)*.22*da,0),c.scale.setScalar(po),c.rotation.set(he[4]+ma*.1+Kt.pitch+wt.f,0,he[6]+wt.r*.06),l.rotation.y=he[5]+pa*.22+Kt.yaw,a.lid.rotation.x=-((gh-90)*Math.PI)/180+wt.r*.03,c.visible=!(Y>3.9&&Y<6.95)&&!(Y>13.69&&Y<15.31)&&!(Y>16.71&&Y<17.01)&&!(Y>8.46&&Y<9.51),n.mat.color.setScalar(we(1,.02,Mi)*Te(Math.abs(Y-1.3)/.12)*Te(Math.abs(Y-19.4)/.1));let ys=vt(Y);if(ys>0){let Et=ht(),ze=Et?Gt.vw/(400*Un):Math.min(Gt.vw/(820*Un),Gt.vh*.83/(405*Un));ch=we(ch||hh(0),hh(Math.max(0,Dl)),Math.min(1,X*7)),c.scale.setScalar(po*Math.pow(ze/po,ys)),c.rotation.x=we(c.rotation.x-Math.round(wt.f/(2*P))*2*P,.314+ma*.015,ys),l.rotation.y=we(l.rotation.y,pa*.02,ys),c.updateMatrixWorld(!0),ii.set(Et?Pn.SW/2-(ui-ch)*Un:Pn.SW/2,Pn.CHIN+Pn.SH,0),a.lid.localToWorld(ii),c.position.x+=((Et?0:Gt.vw*.44)-ii.x)*ys,c.position.y+=(Gt.vh*.355-ii.y)*ys,c.position.z-=ii.z*ys}if(m.visible=Y>8.4&&Y<9.99,se.visible=Y>8.46&&Y<9.99,m.visible){let Et=It(4),ze=wn(_e(Et,.46,.64)),Je=ht(),Tn=Mt&&ft===4?Mt:0,di=Gt.size(.68*1.36)*31.26/R*(Je?1.12:.84),Oi=Math.pow(_e(Et,.855,.925),2);J(),tt(Je),m.scale.setScalar(di),m.position.set(Je?0:-Gt.vw*.12,Gt.vh*1.45*(we(-1.15,.13,ze)+Tn),-45),m.rotation.set(.07+ma*.05,we(-.4,.1,wn(_e(Et,.46,.8)))+pa*.22,0),at.intensity=60*Oi*di,$.material.opacity=Oi*.8,z.material.color.setScalar(Oi),z.material.opacity=.55*(1-_e(Tn,0,.14)),d.mat.color.setScalar(Oi*(.96+.04*Math.sin(Oe*40)*(1-_e(Et,.9,.95))));let ga=wn(_e(Et,.765,.855)),Xs=T.geometry.index.count;T.geometry.setDrawRange(0,Math.floor(ga*Xs/60)*60),T.visible=ga>0,k.visible=Et>.74,N.offset.x=-Oe*.5,k.position.x=-Pn.W/2-1.1-3*(1-wn(_e(Et,.74,.775))),c.updateMatrixWorld(),m.updateMatrixWorld();let ts=fs(_e(Et,.47,.645)),go=_e(Et,.66,.735),yh=go<.7?1-Math.pow(go/.7,2):.045*Math.sin((go-.7)/.3*P);o.matrixWorld.decompose(fo.p,fo.q,fo.s),Rt.matrixWorld.decompose(Gs.p,Gs.q,Gs.s),_t.getWorldQuaternion(Af),Gs.p.addScaledVector(ii.set(0,1,0).applyQuaternion(Af),yh*13*Gs.s.x),se.position.lerpVectors(fo.p,Gs.p,ts),se.position.y+=Math.sin(ts*P)*Gt.vh*.2,se.position.z+=Math.sin(ts*P)*14,se.quaternion.slerpQuaternions(fo.q,Gs.q,fs(Te(ts*1.12)));let vh=go>=.7;vh!==vn.sat&&(vh&&vn.sat!=null&&!Tn&&ue("snap"),vn.sat=vh),se.scale.lerpVectors(fo.s,Gs.s,ts);let _h=Et>.775;_h!==vn.dock&&(_h&&vn.dock!=null&&!Tn&&ue("plug"),vn.dock=_h)}if(Wt>=0&&(Wt+=X*1.55,Gt.f.ring.value.set(re[0],re[1],Math.pow(Wt,1.5)*1.7),Wt>1.25&&(Wt=-1,Gt.f.ring.value.z=0,sa=(sa+1)%Sl.length,ph=null,ft===5||Mt))){let Et=eh[uf(ft,At)];Gt.floor("a",...Et)}oe>=0&&(oe+=X*1.3,Gt.u.shock.value.set(re[0],re[1],oe,1),oe>=1&&(oe=-1,Gt.u.shock.value.z=0)),ie!==5&&Wt>=0&&(Y<9||Y>12)&&(Wt=-1,Gt.f.ring.value.z=0),Gt.cam.position.x=Math.sin(D*.09)*wt.cam*1.1,Gt.cam.position.y=Math.cos(D*.11)*wt.cam*1.1,Gt.cam.updateMatrixWorld(),Gt.scene.updateMatrixWorld();let mo=[];for(let Et of Fm){let ze=Et.getBoundingClientRect();if(ze.bottom<-40||ze.top>t+40||ze.right<-40||ze.left>i+40||!ze.width||(Et.closest(".end-c")||Et).style.visibility==="hidden")continue;let Je=Et.classList.contains("win")?fh.win:Et.id==="dock"?fh.dock:fh.pill;mo.push({x:ze.left,y:ze.top,w:ze.width,h:ze.height,r:Et.classList.contains("win")?30:Et.id==="dock"?26:99,tint:Je[0],frost:Je[1],zoom:Je[2]})}let Ol=kt.x,Bl=kt.y,vs=kt.in&&xr?34:0,_s=ht()?.5:1;if(Y>1.75&&Y<3.25){ii.set((Dt-.5)*a.padW,a.padY+.1,a.padZ+(Nt-.5)*a.padD),o.localToWorld(ii);let Et=Gt.project(ii);Ol=Et.x,Bl=Et.y,vs=H.visible?0:11*_s}else ie===2&&(vs*=.8);(St>.5||Kt.on)&&(vs=Kt.on?26:0),kt.over?.closest?.(".pill,.notch,.dock,.wr,.fcard")&&(vs=0);let Pf=420,If=27,kl=X/yt;for(let Et=0;Et<yt;Et++)Lt.vx+=((Ol-Lt.x)*Pf-Lt.vx*If)*kl,Lt.vy+=((Bl-Lt.y)*Pf-Lt.vy*If)*kl,Lt.x+=Lt.vx*kl,Lt.y+=Lt.vy*kl;Lt.r+=(vs-Lt.r)*Math.min(1,X*14);{let Et=wn(_e(vt(Y),.55,.95));if(ho.style.opacity=String(Fi.visible?Et:0),Et>0&&Fi.visible){let ze=(go,yh)=>Gt.project(Fi.localToWorld(ii.set(go*Un-ui*Un/2,(ua/2-yh)*Un,0))),Je=ji[0].x-5,Tn=ze(Je,-1),di=ze(ui-9,37),Oi=(di.x-Tn.x)*we(.3,1,Et),ga=(di.y-Tn.y)*we(.5,1,Et);mo.push({x:(Tn.x+di.x-Oi)/2,y:(Tn.y+di.y-ga)/2,w:Oi,h:ga,r:99,tint:.22*Et,frost:1.2*Et,zoom:0});let Xs=ze(0,0),ts=ze(ui,0);ho.style.transform=`translate(${Xs.x.toFixed(2)}px,${Xs.y.toFixed(2)}px) rotate(${Math.atan2(ts.y-Xs.y,ts.x-Xs.x).toFixed(5)}rad) scale(${(Math.hypot(ts.x-Xs.x,ts.y-Xs.y)/ui).toFixed(4)})`}}if(Lt.r>2){let Et=Te(Math.hypot(Lt.vx,Lt.vy)/5200,0,.35),ze=Math.abs(Lt.vx)>Math.abs(Lt.vy),Je=Lt.r*(ze?1+Et:1-Et*.6),Tn=Lt.r*(ze?1-Et*.6:1+Et);mo.push({x:Lt.x-Je,y:Lt.y-Tn,w:Je*2,h:Tn*2,r:Math.min(Je,Tn),tint:.02,frost:0,zoom:.7})}Gt.shapes(mo),Sr&&(Sr[1]-=X,Sr[1]<=0&&(Sr=null)),ie!==vn.sec&&(vn.sec!=null&&ue(ie>vn.sec?"whoosh":"sink"),vn.sec=ie,vn.at=D);let F_=D-vn.at<3200;He<2!==vn.shut&&(vn.shut!=null&&Y>8&&Y<9.5&&ue("lid"),vn.shut=He<2);let Lf=Y>8.8&&Y<9.9;Lf&&!vn.mon&&ue("on"),vn.mon=Lf;let Df=It(6)>.74;Df!==vn.pst&&Y>11.9&&Y<13.2&&ue("riffle"),vn.pst=Df,ct.status(Sr?{k:"say",ic:"copy",t:Sr[0],v:"",c:"#ffb020"}:ie===1?K.act?{k:"draw",ic:"draw",t:K.done?"Screenshot":"Circle",v:K.done?"Saved":"Drawing",c:"#ffb020"}:K.edge?K.edge==="top"?{k:"trk",ic:"pad",t:"Track",v:K.song,c:"#ffb020"}:{k:"e"+K.edge,ic:K.edge==="right"?"vol":"pad",t:B0[K.edge][0],v:"",m:{right:K.vol,left:K.light,bottom:K.seek}[K.edge],c:"#fff"}:{k:"pad",ic:"pad",t:"Control pad",v:O0[Math.max(0,K.hot)][1].split(" ")[0],c:"#ff5a1f"}:ie===2?{k:"snap",ic:"snap",t:"Snapped",v:Al[Math.max(0,Mr)],c:"#6cc4ff"}:ie===4?Y>8.8?{k:"ext",ic:"screen",t:"External display",v:"4K",c:"#ffb020"}:{k:"lid",ic:"lid",t:"Lid",v:Math.round(He)+"\xB0",m:He/180,c:"#6cc4ff"}:ie===5?{k:"slap",ic:"hand",t:Jt===1?"1 slap":Jt+" slaps",v:(1.2+Jt*.73%2.4).toFixed(1)+" g",c:"#ff5a1f"}:ie===6?{k:"cl",ic:"copy",t:"Clipboard",v:(Et=>Et===1?"1 item":Et+" items")(Ml.filter(Et=>At>Et+yr*.72).length),c:"#ffb020"}:ie===7?{k:"sto",ic:"shelf",t:`${co} GB free`,v:"",m:co/494,c:"#ffb020"}:ie===8?{k:"wid",ic:"tools",t:Y<16.62?"Menu bar":"Widgets",v:Y<16.62?Ji[Math.max(0,Dl)][1]:"43",c:"#6cc4ff"}:ie===9?{k:"all",ic:"grid",t:dn[Math.max(0,Ki)][0].toLowerCase().replace(/^./,Et=>Et.toUpperCase()),v:`${Ki+1} of ${dn.length}`,c:"#6cc4ff"}:ie===10&&Y>20.6?{k:"plug",ic:"bolt",t:"Plugged in",v:"140 W",c:"#ffb020"}:null),St<.995&&Gt.render(Oe,Ws),ct.step(D,X,Le)}location.search.includes("dbg")&&(window.__t={stage:Gt,mac:o,film:D=>be=D});let Bm=(D,X)=>Promise.race([D,new Promise(xt=>setTimeout(xt,X))]);Promise.allSettled([document.fonts.load("900 40px Archivo"),Bm(Promise.allSettled([...cn("main img"),r].map(D=>(D.loading="eager",D.decode()))),3e3)]).then(()=>requestAnimationFrame(Cf))}
/*! Bundled license information:

three/build/three.core.js:
three/build/three.module.js:
  (**
   * @license
   * Copyright 2010-2025 Three.js Authors
   * SPDX-License-Identifier: MIT
   *)
*/
