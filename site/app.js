var sd=0,iu=1,rd=2;var su=1,od=2,ns=3,bs=0,Pn=1,jn=2,As=0,ws=1,Or=2,ru=3,ou=4,ad=5,$s=100,ld=101,cd=102,hd=103,ud=104,fd=200,dd=201,pd=202,md=203,rc=204,oc=205,gd=206,yd=207,vd=208,_d=209,xd=210,Md=211,Sd=212,bd=213,wd=214,Lc=0,Dc=1,Nc=2,Rr=3,Uc=4,Fc=5,Oc=6,Bc=7,au=0,Ed=1,Td=2,ki=0,Ad=1,Rd=2,Cd=3,Id=4,Pd=5,Ld=6,Dd=7;var lu=300,Br=301,kr=302,kc=303,Hc=304,Ka=306,Ao=1e3,Zs=1001,ac=1002,Zn=1003,Nd=1004;var Ja=1005;var Oi=1006,zc=1007;var is=1008;var ss=1009,cu=1010,hu=1011,Bo=1012,Vc=1013,nr=1014,Hi=1015,ir=1016,Qc=1017,Gc=1018,Hr=1020,uu=35902,fu=1021,du=1022,bi=1023,pu=1024,mu=1025,Ar=1026,Cr=1027,Wc=1028,Xc=1029,gu=1030,qc=1031;var Yc=1033,ja=33776,tl=33777,el=33778,nl=33779,Zc=35840,$c=35841,Kc=35842,Jc=35843,jc=36196,t0=37492,e0=37496,n0=37808,i0=37809,s0=37810,r0=37811,o0=37812,a0=37813,l0=37814,c0=37815,h0=37816,u0=37817,f0=37818,d0=37819,p0=37820,m0=37821,il=36492,g0=36494,y0=36495,yu=36283,v0=36284,_0=36285,x0=36286;var wa=2300,lc=2301,sc=2302,Qh=2400,Gh=2401,Wh=2402;var Ud=3200,Fd=3201;var vu=0,Od=1,Rs="",nn="srgb",Ir="srgb-linear",Ea="linear",De="srgb";var Tr=7680;var Xh=519,Bd=512,kd=513,Hd=514,_u=515,zd=516,Vd=517,Qd=518,Gd=519,qh=35044;var xu="300 es",ji=2e3,Ta=2001;var Es=class{addEventListener(t,e){this._listeners===void 0&&(this._listeners={});let n=this._listeners;n[t]===void 0&&(n[t]=[]),n[t].indexOf(e)===-1&&n[t].push(e)}hasEventListener(t,e){let n=this._listeners;return n===void 0?!1:n[t]!==void 0&&n[t].indexOf(e)!==-1}removeEventListener(t,e){let n=this._listeners;if(n===void 0)return;let s=n[t];if(s!==void 0){let r=s.indexOf(e);r!==-1&&s.splice(r,1)}}dispatchEvent(t){let e=this._listeners;if(e===void 0)return;let n=e[t.type];if(n!==void 0){t.target=this;let s=n.slice(0);for(let r=0,o=s.length;r<o;r++)s[r].call(this,t);t.target=null}}},Fn=["00","01","02","03","04","05","06","07","08","09","0a","0b","0c","0d","0e","0f","10","11","12","13","14","15","16","17","18","19","1a","1b","1c","1d","1e","1f","20","21","22","23","24","25","26","27","28","29","2a","2b","2c","2d","2e","2f","30","31","32","33","34","35","36","37","38","39","3a","3b","3c","3d","3e","3f","40","41","42","43","44","45","46","47","48","49","4a","4b","4c","4d","4e","4f","50","51","52","53","54","55","56","57","58","59","5a","5b","5c","5d","5e","5f","60","61","62","63","64","65","66","67","68","69","6a","6b","6c","6d","6e","6f","70","71","72","73","74","75","76","77","78","79","7a","7b","7c","7d","7e","7f","80","81","82","83","84","85","86","87","88","89","8a","8b","8c","8d","8e","8f","90","91","92","93","94","95","96","97","98","99","9a","9b","9c","9d","9e","9f","a0","a1","a2","a3","a4","a5","a6","a7","a8","a9","aa","ab","ac","ad","ae","af","b0","b1","b2","b3","b4","b5","b6","b7","b8","b9","ba","bb","bc","bd","be","bf","c0","c1","c2","c3","c4","c5","c6","c7","c8","c9","ca","cb","cc","cd","ce","cf","d0","d1","d2","d3","d4","d5","d6","d7","d8","d9","da","db","dc","dd","de","df","e0","e1","e2","e3","e4","e5","e6","e7","e8","e9","ea","eb","ec","ed","ee","ef","f0","f1","f2","f3","f4","f5","f6","f7","f8","f9","fa","fb","fc","fd","fe","ff"],Rf=1234567,xa=Math.PI/180,Ro=180/Math.PI;function zr(){let i=Math.random()*4294967295|0,t=Math.random()*4294967295|0,e=Math.random()*4294967295|0,n=Math.random()*4294967295|0;return(Fn[i&255]+Fn[i>>8&255]+Fn[i>>16&255]+Fn[i>>24&255]+"-"+Fn[t&255]+Fn[t>>8&255]+"-"+Fn[t>>16&15|64]+Fn[t>>24&255]+"-"+Fn[e&63|128]+Fn[e>>8&255]+"-"+Fn[e>>16&255]+Fn[e>>24&255]+Fn[n&255]+Fn[n>>8&255]+Fn[n>>16&255]+Fn[n>>24&255]).toLowerCase()}function ye(i,t,e){return Math.max(t,Math.min(e,i))}function Mu(i,t){return(i%t+t)%t}function Nm(i,t,e,n,s){return n+(i-t)*(s-n)/(e-t)}function Um(i,t,e){return i!==t?(e-i)/(t-i):0}function Ma(i,t,e){return(1-e)*i+e*t}function Fm(i,t,e,n){return Ma(i,t,1-Math.exp(-e*n))}function Om(i,t=1){return t-Math.abs(Mu(i,t*2)-t)}function Bm(i,t,e){return i<=t?0:i>=e?1:(i=(i-t)/(e-t),i*i*(3-2*i))}function km(i,t,e){return i<=t?0:i>=e?1:(i=(i-t)/(e-t),i*i*i*(i*(i*6-15)+10))}function Hm(i,t){return i+Math.floor(Math.random()*(t-i+1))}function zm(i,t){return i+Math.random()*(t-i)}function Vm(i){return i*(.5-Math.random())}function Qm(i){i!==void 0&&(Rf=i);let t=Rf+=1831565813;return t=Math.imul(t^t>>>15,t|1),t^=t+Math.imul(t^t>>>7,t|61),((t^t>>>14)>>>0)/4294967296}function Gm(i){return i*xa}function Wm(i){return i*Ro}function Xm(i){return(i&i-1)===0&&i!==0}function qm(i){return Math.pow(2,Math.ceil(Math.log(i)/Math.LN2))}function Ym(i){return Math.pow(2,Math.floor(Math.log(i)/Math.LN2))}function Zm(i,t,e,n,s){let r=Math.cos,o=Math.sin,a=r(e/2),l=o(e/2),c=r((t+n)/2),h=o((t+n)/2),u=r((t-n)/2),f=o((t-n)/2),p=r((n-t)/2),g=o((n-t)/2);switch(s){case"XYX":i.set(a*h,l*u,l*f,a*c);break;case"YZY":i.set(l*f,a*h,l*u,a*c);break;case"ZXZ":i.set(l*u,l*f,a*h,a*c);break;case"XZX":i.set(a*h,l*g,l*p,a*c);break;case"YXY":i.set(l*p,a*h,l*g,a*c);break;case"ZYZ":i.set(l*g,l*p,a*h,a*c);break;default:console.warn("THREE.MathUtils: .setQuaternionFromProperEuler() encountered an unknown order: "+s)}}function wo(i,t){switch(t.constructor){case Float32Array:return i;case Uint32Array:return i/4294967295;case Uint16Array:return i/65535;case Uint8Array:return i/255;case Int32Array:return Math.max(i/2147483647,-1);case Int16Array:return Math.max(i/32767,-1);case Int8Array:return Math.max(i/127,-1);default:throw new Error("Invalid component type.")}}function zn(i,t){switch(t.constructor){case Float32Array:return i;case Uint32Array:return Math.round(i*4294967295);case Uint16Array:return Math.round(i*65535);case Uint8Array:return Math.round(i*255);case Int32Array:return Math.round(i*2147483647);case Int16Array:return Math.round(i*32767);case Int8Array:return Math.round(i*127);default:throw new Error("Invalid component type.")}}var Su={DEG2RAD:xa,RAD2DEG:Ro,generateUUID:zr,clamp:ye,euclideanModulo:Mu,mapLinear:Nm,inverseLerp:Um,lerp:Ma,damp:Fm,pingpong:Om,smoothstep:Bm,smootherstep:km,randInt:Hm,randFloat:zm,randFloatSpread:Vm,seededRandom:Qm,degToRad:Gm,radToDeg:Wm,isPowerOfTwo:Xm,ceilPowerOfTwo:qm,floorPowerOfTwo:Ym,setQuaternionFromProperEuler:Zm,normalize:zn,denormalize:wo},_t=class i{constructor(t=0,e=0){i.prototype.isVector2=!0,this.x=t,this.y=e}get width(){return this.x}set width(t){this.x=t}get height(){return this.y}set height(t){this.y=t}set(t,e){return this.x=t,this.y=e,this}setScalar(t){return this.x=t,this.y=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y)}copy(t){return this.x=t.x,this.y=t.y,this}add(t){return this.x+=t.x,this.y+=t.y,this}addScalar(t){return this.x+=t,this.y+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this}subScalar(t){return this.x-=t,this.y-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this}multiply(t){return this.x*=t.x,this.y*=t.y,this}multiplyScalar(t){return this.x*=t,this.y*=t,this}divide(t){return this.x/=t.x,this.y/=t.y,this}divideScalar(t){return this.multiplyScalar(1/t)}applyMatrix3(t){let e=this.x,n=this.y,s=t.elements;return this.x=s[0]*e+s[3]*n+s[6],this.y=s[1]*e+s[4]*n+s[7],this}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this}clamp(t,e){return this.x=ye(this.x,t.x,e.x),this.y=ye(this.y,t.y,e.y),this}clampScalar(t,e){return this.x=ye(this.x,t,e),this.y=ye(this.y,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(ye(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this}negate(){return this.x=-this.x,this.y=-this.y,this}dot(t){return this.x*t.x+this.y*t.y}cross(t){return this.x*t.y-this.y*t.x}lengthSq(){return this.x*this.x+this.y*this.y}length(){return Math.sqrt(this.x*this.x+this.y*this.y)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)}normalize(){return this.divideScalar(this.length()||1)}angle(){return Math.atan2(-this.y,-this.x)+Math.PI}angleTo(t){let e=Math.sqrt(this.lengthSq()*t.lengthSq());if(e===0)return Math.PI/2;let n=this.dot(t)/e;return Math.acos(ye(n,-1,1))}distanceTo(t){return Math.sqrt(this.distanceToSquared(t))}distanceToSquared(t){let e=this.x-t.x,n=this.y-t.y;return e*e+n*n}manhattanDistanceTo(t){return Math.abs(this.x-t.x)+Math.abs(this.y-t.y)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this}equals(t){return t.x===this.x&&t.y===this.y}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this}rotateAround(t,e){let n=Math.cos(e),s=Math.sin(e),r=this.x-t.x,o=this.y-t.y;return this.x=r*n-o*s+t.x,this.y=r*s+o*n+t.y,this}random(){return this.x=Math.random(),this.y=Math.random(),this}*[Symbol.iterator](){yield this.x,yield this.y}},ie=class i{constructor(t,e,n,s,r,o,a,l,c){i.prototype.isMatrix3=!0,this.elements=[1,0,0,0,1,0,0,0,1],t!==void 0&&this.set(t,e,n,s,r,o,a,l,c)}set(t,e,n,s,r,o,a,l,c){let h=this.elements;return h[0]=t,h[1]=s,h[2]=a,h[3]=e,h[4]=r,h[5]=l,h[6]=n,h[7]=o,h[8]=c,this}identity(){return this.set(1,0,0,0,1,0,0,0,1),this}copy(t){let e=this.elements,n=t.elements;return e[0]=n[0],e[1]=n[1],e[2]=n[2],e[3]=n[3],e[4]=n[4],e[5]=n[5],e[6]=n[6],e[7]=n[7],e[8]=n[8],this}extractBasis(t,e,n){return t.setFromMatrix3Column(this,0),e.setFromMatrix3Column(this,1),n.setFromMatrix3Column(this,2),this}setFromMatrix4(t){let e=t.elements;return this.set(e[0],e[4],e[8],e[1],e[5],e[9],e[2],e[6],e[10]),this}multiply(t){return this.multiplyMatrices(this,t)}premultiply(t){return this.multiplyMatrices(t,this)}multiplyMatrices(t,e){let n=t.elements,s=e.elements,r=this.elements,o=n[0],a=n[3],l=n[6],c=n[1],h=n[4],u=n[7],f=n[2],p=n[5],g=n[8],_=s[0],m=s[3],d=s[6],A=s[1],v=s[4],M=s[7],R=s[2],T=s[5],w=s[8];return r[0]=o*_+a*A+l*R,r[3]=o*m+a*v+l*T,r[6]=o*d+a*M+l*w,r[1]=c*_+h*A+u*R,r[4]=c*m+h*v+u*T,r[7]=c*d+h*M+u*w,r[2]=f*_+p*A+g*R,r[5]=f*m+p*v+g*T,r[8]=f*d+p*M+g*w,this}multiplyScalar(t){let e=this.elements;return e[0]*=t,e[3]*=t,e[6]*=t,e[1]*=t,e[4]*=t,e[7]*=t,e[2]*=t,e[5]*=t,e[8]*=t,this}determinant(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],o=t[4],a=t[5],l=t[6],c=t[7],h=t[8];return e*o*h-e*a*c-n*r*h+n*a*l+s*r*c-s*o*l}invert(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],o=t[4],a=t[5],l=t[6],c=t[7],h=t[8],u=h*o-a*c,f=a*l-h*r,p=c*r-o*l,g=e*u+n*f+s*p;if(g===0)return this.set(0,0,0,0,0,0,0,0,0);let _=1/g;return t[0]=u*_,t[1]=(s*c-h*n)*_,t[2]=(a*n-s*o)*_,t[3]=f*_,t[4]=(h*e-s*l)*_,t[5]=(s*r-a*e)*_,t[6]=p*_,t[7]=(n*l-c*e)*_,t[8]=(o*e-n*r)*_,this}transpose(){let t,e=this.elements;return t=e[1],e[1]=e[3],e[3]=t,t=e[2],e[2]=e[6],e[6]=t,t=e[5],e[5]=e[7],e[7]=t,this}getNormalMatrix(t){return this.setFromMatrix4(t).invert().transpose()}transposeIntoArray(t){let e=this.elements;return t[0]=e[0],t[1]=e[3],t[2]=e[6],t[3]=e[1],t[4]=e[4],t[5]=e[7],t[6]=e[2],t[7]=e[5],t[8]=e[8],this}setUvTransform(t,e,n,s,r,o,a){let l=Math.cos(r),c=Math.sin(r);return this.set(n*l,n*c,-n*(l*o+c*a)+o+t,-s*c,s*l,-s*(-c*o+l*a)+a+e,0,0,1),this}scale(t,e){return this.premultiply(vh.makeScale(t,e)),this}rotate(t){return this.premultiply(vh.makeRotation(-t)),this}translate(t,e){return this.premultiply(vh.makeTranslation(t,e)),this}makeTranslation(t,e){return t.isVector2?this.set(1,0,t.x,0,1,t.y,0,0,1):this.set(1,0,t,0,1,e,0,0,1),this}makeRotation(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,-n,0,n,e,0,0,0,1),this}makeScale(t,e){return this.set(t,0,0,0,e,0,0,0,1),this}equals(t){let e=this.elements,n=t.elements;for(let s=0;s<9;s++)if(e[s]!==n[s])return!1;return!0}fromArray(t,e=0){for(let n=0;n<9;n++)this.elements[n]=t[n+e];return this}toArray(t=[],e=0){let n=this.elements;return t[e]=n[0],t[e+1]=n[1],t[e+2]=n[2],t[e+3]=n[3],t[e+4]=n[4],t[e+5]=n[5],t[e+6]=n[6],t[e+7]=n[7],t[e+8]=n[8],t}clone(){return new this.constructor().fromArray(this.elements)}},vh=new ie;function bu(i){for(let t=i.length-1;t>=0;--t)if(i[t]>=65535)return!0;return!1}function Aa(i){return document.createElementNS("http://www.w3.org/1999/xhtml",i)}function Wd(){let i=Aa("canvas");return i.style.display="block",i}var Cf={};function sr(i){i in Cf||(Cf[i]=!0,console.warn(i))}function Xd(i,t,e){return new Promise(function(n,s){function r(){switch(i.clientWaitSync(t,i.SYNC_FLUSH_COMMANDS_BIT,0)){case i.WAIT_FAILED:s();break;case i.TIMEOUT_EXPIRED:setTimeout(r,e);break;default:n()}}setTimeout(r,e)})}function qd(i){let t=i.elements;t[2]=.5*t[2]+.5*t[3],t[6]=.5*t[6]+.5*t[7],t[10]=.5*t[10]+.5*t[11],t[14]=.5*t[14]+.5*t[15]}function Yd(i){let t=i.elements;t[11]===-1?(t[10]=-t[10]-1,t[14]=-t[14]):(t[10]=-t[10],t[14]=-t[14]+1)}var If=new ie().set(.4123908,.3575843,.1804808,.212639,.7151687,.0721923,.0193308,.1191948,.9505322),Pf=new ie().set(3.2409699,-1.5373832,-.4986108,-.9692436,1.8759675,.0415551,.0556301,-.203977,1.0569715);function $m(){let i={enabled:!0,workingColorSpace:Ir,spaces:{},convert:function(s,r,o){return this.enabled===!1||r===o||!r||!o||(this.spaces[r].transfer===De&&(s.r=Ss(s.r),s.g=Ss(s.g),s.b=Ss(s.b)),this.spaces[r].primaries!==this.spaces[o].primaries&&(s.applyMatrix3(this.spaces[r].toXYZ),s.applyMatrix3(this.spaces[o].fromXYZ)),this.spaces[o].transfer===De&&(s.r=To(s.r),s.g=To(s.g),s.b=To(s.b))),s},fromWorkingColorSpace:function(s,r){return this.convert(s,this.workingColorSpace,r)},toWorkingColorSpace:function(s,r){return this.convert(s,r,this.workingColorSpace)},getPrimaries:function(s){return this.spaces[s].primaries},getTransfer:function(s){return s===Rs?Ea:this.spaces[s].transfer},getLuminanceCoefficients:function(s,r=this.workingColorSpace){return s.fromArray(this.spaces[r].luminanceCoefficients)},define:function(s){Object.assign(this.spaces,s)},_getMatrix:function(s,r,o){return s.copy(this.spaces[r].toXYZ).multiply(this.spaces[o].fromXYZ)},_getDrawingBufferColorSpace:function(s){return this.spaces[s].outputColorSpaceConfig.drawingBufferColorSpace},_getUnpackColorSpace:function(s=this.workingColorSpace){return this.spaces[s].workingColorSpaceConfig.unpackColorSpace}},t=[.64,.33,.3,.6,.15,.06],e=[.2126,.7152,.0722],n=[.3127,.329];return i.define({[Ir]:{primaries:t,whitePoint:n,transfer:Ea,toXYZ:If,fromXYZ:Pf,luminanceCoefficients:e,workingColorSpaceConfig:{unpackColorSpace:nn},outputColorSpaceConfig:{drawingBufferColorSpace:nn}},[nn]:{primaries:t,whitePoint:n,transfer:De,toXYZ:If,fromXYZ:Pf,luminanceCoefficients:e,outputColorSpaceConfig:{drawingBufferColorSpace:nn}}}),i}var Ae=$m();function Ss(i){return i<.04045?i*.0773993808:Math.pow(i*.9478672986+.0521327014,2.4)}function To(i){return i<.0031308?i*12.92:1.055*Math.pow(i,.41666)-.055}var ho,cc=class{static getDataURL(t){if(/^data:/i.test(t.src)||typeof HTMLCanvasElement>"u")return t.src;let e;if(t instanceof HTMLCanvasElement)e=t;else{ho===void 0&&(ho=Aa("canvas")),ho.width=t.width,ho.height=t.height;let n=ho.getContext("2d");t instanceof ImageData?n.putImageData(t,0,0):n.drawImage(t,0,0,t.width,t.height),e=ho}return e.toDataURL("image/png")}static sRGBToLinear(t){if(typeof HTMLImageElement<"u"&&t instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&t instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&t instanceof ImageBitmap){let e=Aa("canvas");e.width=t.width,e.height=t.height;let n=e.getContext("2d");n.drawImage(t,0,0,t.width,t.height);let s=n.getImageData(0,0,t.width,t.height),r=s.data;for(let o=0;o<r.length;o++)r[o]=Ss(r[o]/255)*255;return n.putImageData(s,0,0),e}else if(t.data){let e=t.data.slice(0);for(let n=0;n<e.length;n++)e instanceof Uint8Array||e instanceof Uint8ClampedArray?e[n]=Math.floor(Ss(e[n]/255)*255):e[n]=Ss(e[n]);return{data:e,width:t.width,height:t.height}}else return console.warn("THREE.ImageUtils.sRGBToLinear(): Unsupported image type. No color space conversion applied."),t}},Km=0,Co=class{constructor(t=null){this.isSource=!0,Object.defineProperty(this,"id",{value:Km++}),this.uuid=zr(),this.data=t,this.dataReady=!0,this.version=0}set needsUpdate(t){t===!0&&this.version++}toJSON(t){let e=t===void 0||typeof t=="string";if(!e&&t.images[this.uuid]!==void 0)return t.images[this.uuid];let n={uuid:this.uuid,url:""},s=this.data;if(s!==null){let r;if(Array.isArray(s)){r=[];for(let o=0,a=s.length;o<a;o++)s[o].isDataTexture?r.push(_h(s[o].image)):r.push(_h(s[o]))}else r=_h(s);n.url=r}return e||(t.images[this.uuid]=n),n}};function _h(i){return typeof HTMLImageElement<"u"&&i instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&i instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&i instanceof ImageBitmap?cc.getDataURL(i):i.data?{data:Array.from(i.data),width:i.width,height:i.height,type:i.data.constructor.name}:(console.warn("THREE.Texture: Unable to serialize Texture."),{})}var Jm=0,Qn=class i extends Es{constructor(t=i.DEFAULT_IMAGE,e=i.DEFAULT_MAPPING,n=Zs,s=Zs,r=Oi,o=is,a=bi,l=ss,c=i.DEFAULT_ANISOTROPY,h=Rs){super(),this.isTexture=!0,Object.defineProperty(this,"id",{value:Jm++}),this.uuid=zr(),this.name="",this.source=new Co(t),this.mipmaps=[],this.mapping=e,this.channel=0,this.wrapS=n,this.wrapT=s,this.magFilter=r,this.minFilter=o,this.anisotropy=c,this.format=a,this.internalFormat=null,this.type=l,this.offset=new _t(0,0),this.repeat=new _t(1,1),this.center=new _t(0,0),this.rotation=0,this.matrixAutoUpdate=!0,this.matrix=new ie,this.generateMipmaps=!0,this.premultiplyAlpha=!1,this.flipY=!0,this.unpackAlignment=4,this.colorSpace=h,this.userData={},this.version=0,this.onUpdate=null,this.renderTarget=null,this.isRenderTargetTexture=!1,this.pmremVersion=0}get image(){return this.source.data}set image(t=null){this.source.data=t}updateMatrix(){this.matrix.setUvTransform(this.offset.x,this.offset.y,this.repeat.x,this.repeat.y,this.rotation,this.center.x,this.center.y)}clone(){return new this.constructor().copy(this)}copy(t){return this.name=t.name,this.source=t.source,this.mipmaps=t.mipmaps.slice(0),this.mapping=t.mapping,this.channel=t.channel,this.wrapS=t.wrapS,this.wrapT=t.wrapT,this.magFilter=t.magFilter,this.minFilter=t.minFilter,this.anisotropy=t.anisotropy,this.format=t.format,this.internalFormat=t.internalFormat,this.type=t.type,this.offset.copy(t.offset),this.repeat.copy(t.repeat),this.center.copy(t.center),this.rotation=t.rotation,this.matrixAutoUpdate=t.matrixAutoUpdate,this.matrix.copy(t.matrix),this.generateMipmaps=t.generateMipmaps,this.premultiplyAlpha=t.premultiplyAlpha,this.flipY=t.flipY,this.unpackAlignment=t.unpackAlignment,this.colorSpace=t.colorSpace,this.renderTarget=t.renderTarget,this.isRenderTargetTexture=t.isRenderTargetTexture,this.userData=JSON.parse(JSON.stringify(t.userData)),this.needsUpdate=!0,this}toJSON(t){let e=t===void 0||typeof t=="string";if(!e&&t.textures[this.uuid]!==void 0)return t.textures[this.uuid];let n={metadata:{version:4.6,type:"Texture",generator:"Texture.toJSON"},uuid:this.uuid,name:this.name,image:this.source.toJSON(t).uuid,mapping:this.mapping,channel:this.channel,repeat:[this.repeat.x,this.repeat.y],offset:[this.offset.x,this.offset.y],center:[this.center.x,this.center.y],rotation:this.rotation,wrap:[this.wrapS,this.wrapT],format:this.format,internalFormat:this.internalFormat,type:this.type,colorSpace:this.colorSpace,minFilter:this.minFilter,magFilter:this.magFilter,anisotropy:this.anisotropy,flipY:this.flipY,generateMipmaps:this.generateMipmaps,premultiplyAlpha:this.premultiplyAlpha,unpackAlignment:this.unpackAlignment};return Object.keys(this.userData).length>0&&(n.userData=this.userData),e||(t.textures[this.uuid]=n),n}dispose(){this.dispatchEvent({type:"dispose"})}transformUv(t){if(this.mapping!==lu)return t;if(t.applyMatrix3(this.matrix),t.x<0||t.x>1)switch(this.wrapS){case Ao:t.x=t.x-Math.floor(t.x);break;case Zs:t.x=t.x<0?0:1;break;case ac:Math.abs(Math.floor(t.x)%2)===1?t.x=Math.ceil(t.x)-t.x:t.x=t.x-Math.floor(t.x);break}if(t.y<0||t.y>1)switch(this.wrapT){case Ao:t.y=t.y-Math.floor(t.y);break;case Zs:t.y=t.y<0?0:1;break;case ac:Math.abs(Math.floor(t.y)%2)===1?t.y=Math.ceil(t.y)-t.y:t.y=t.y-Math.floor(t.y);break}return this.flipY&&(t.y=1-t.y),t}set needsUpdate(t){t===!0&&(this.version++,this.source.needsUpdate=!0)}set needsPMREMUpdate(t){t===!0&&this.pmremVersion++}};Qn.DEFAULT_IMAGE=null;Qn.DEFAULT_MAPPING=lu;Qn.DEFAULT_ANISOTROPY=1;var Re=class i{constructor(t=0,e=0,n=0,s=1){i.prototype.isVector4=!0,this.x=t,this.y=e,this.z=n,this.w=s}get width(){return this.z}set width(t){this.z=t}get height(){return this.w}set height(t){this.w=t}set(t,e,n,s){return this.x=t,this.y=e,this.z=n,this.w=s,this}setScalar(t){return this.x=t,this.y=t,this.z=t,this.w=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setZ(t){return this.z=t,this}setW(t){return this.w=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;case 2:this.z=e;break;case 3:this.w=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;case 2:return this.z;case 3:return this.w;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y,this.z,this.w)}copy(t){return this.x=t.x,this.y=t.y,this.z=t.z,this.w=t.w!==void 0?t.w:1,this}add(t){return this.x+=t.x,this.y+=t.y,this.z+=t.z,this.w+=t.w,this}addScalar(t){return this.x+=t,this.y+=t,this.z+=t,this.w+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this.z=t.z+e.z,this.w=t.w+e.w,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this.z+=t.z*e,this.w+=t.w*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this.z-=t.z,this.w-=t.w,this}subScalar(t){return this.x-=t,this.y-=t,this.z-=t,this.w-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this.z=t.z-e.z,this.w=t.w-e.w,this}multiply(t){return this.x*=t.x,this.y*=t.y,this.z*=t.z,this.w*=t.w,this}multiplyScalar(t){return this.x*=t,this.y*=t,this.z*=t,this.w*=t,this}applyMatrix4(t){let e=this.x,n=this.y,s=this.z,r=this.w,o=t.elements;return this.x=o[0]*e+o[4]*n+o[8]*s+o[12]*r,this.y=o[1]*e+o[5]*n+o[9]*s+o[13]*r,this.z=o[2]*e+o[6]*n+o[10]*s+o[14]*r,this.w=o[3]*e+o[7]*n+o[11]*s+o[15]*r,this}divide(t){return this.x/=t.x,this.y/=t.y,this.z/=t.z,this.w/=t.w,this}divideScalar(t){return this.multiplyScalar(1/t)}setAxisAngleFromQuaternion(t){this.w=2*Math.acos(t.w);let e=Math.sqrt(1-t.w*t.w);return e<1e-4?(this.x=1,this.y=0,this.z=0):(this.x=t.x/e,this.y=t.y/e,this.z=t.z/e),this}setAxisAngleFromRotationMatrix(t){let e,n,s,r,l=t.elements,c=l[0],h=l[4],u=l[8],f=l[1],p=l[5],g=l[9],_=l[2],m=l[6],d=l[10];if(Math.abs(h-f)<.01&&Math.abs(u-_)<.01&&Math.abs(g-m)<.01){if(Math.abs(h+f)<.1&&Math.abs(u+_)<.1&&Math.abs(g+m)<.1&&Math.abs(c+p+d-3)<.1)return this.set(1,0,0,0),this;e=Math.PI;let v=(c+1)/2,M=(p+1)/2,R=(d+1)/2,T=(h+f)/4,w=(u+_)/4,P=(g+m)/4;return v>M&&v>R?v<.01?(n=0,s=.707106781,r=.707106781):(n=Math.sqrt(v),s=T/n,r=w/n):M>R?M<.01?(n=.707106781,s=0,r=.707106781):(s=Math.sqrt(M),n=T/s,r=P/s):R<.01?(n=.707106781,s=.707106781,r=0):(r=Math.sqrt(R),n=w/r,s=P/r),this.set(n,s,r,e),this}let A=Math.sqrt((m-g)*(m-g)+(u-_)*(u-_)+(f-h)*(f-h));return Math.abs(A)<.001&&(A=1),this.x=(m-g)/A,this.y=(u-_)/A,this.z=(f-h)/A,this.w=Math.acos((c+p+d-1)/2),this}setFromMatrixPosition(t){let e=t.elements;return this.x=e[12],this.y=e[13],this.z=e[14],this.w=e[15],this}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this.z=Math.min(this.z,t.z),this.w=Math.min(this.w,t.w),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this.z=Math.max(this.z,t.z),this.w=Math.max(this.w,t.w),this}clamp(t,e){return this.x=ye(this.x,t.x,e.x),this.y=ye(this.y,t.y,e.y),this.z=ye(this.z,t.z,e.z),this.w=ye(this.w,t.w,e.w),this}clampScalar(t,e){return this.x=ye(this.x,t,e),this.y=ye(this.y,t,e),this.z=ye(this.z,t,e),this.w=ye(this.w,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(ye(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this.z=Math.floor(this.z),this.w=Math.floor(this.w),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this.z=Math.ceil(this.z),this.w=Math.ceil(this.w),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this.z=Math.round(this.z),this.w=Math.round(this.w),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this.z=Math.trunc(this.z),this.w=Math.trunc(this.w),this}negate(){return this.x=-this.x,this.y=-this.y,this.z=-this.z,this.w=-this.w,this}dot(t){return this.x*t.x+this.y*t.y+this.z*t.z+this.w*t.w}lengthSq(){return this.x*this.x+this.y*this.y+this.z*this.z+this.w*this.w}length(){return Math.sqrt(this.x*this.x+this.y*this.y+this.z*this.z+this.w*this.w)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)+Math.abs(this.z)+Math.abs(this.w)}normalize(){return this.divideScalar(this.length()||1)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this.z+=(t.z-this.z)*e,this.w+=(t.w-this.w)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this.z=t.z+(e.z-t.z)*n,this.w=t.w+(e.w-t.w)*n,this}equals(t){return t.x===this.x&&t.y===this.y&&t.z===this.z&&t.w===this.w}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this.z=t[e+2],this.w=t[e+3],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t[e+2]=this.z,t[e+3]=this.w,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this.z=t.getZ(e),this.w=t.getW(e),this}random(){return this.x=Math.random(),this.y=Math.random(),this.z=Math.random(),this.w=Math.random(),this}*[Symbol.iterator](){yield this.x,yield this.y,yield this.z,yield this.w}},hc=class extends Es{constructor(t=1,e=1,n={}){super(),this.isRenderTarget=!0,this.width=t,this.height=e,this.depth=1,this.scissor=new Re(0,0,t,e),this.scissorTest=!1,this.viewport=new Re(0,0,t,e);let s={width:t,height:e,depth:1};n=Object.assign({generateMipmaps:!1,internalFormat:null,minFilter:Oi,depthBuffer:!0,stencilBuffer:!1,resolveDepthBuffer:!0,resolveStencilBuffer:!0,depthTexture:null,samples:0,count:1},n);let r=new Qn(s,n.mapping,n.wrapS,n.wrapT,n.magFilter,n.minFilter,n.format,n.type,n.anisotropy,n.colorSpace);r.flipY=!1,r.generateMipmaps=n.generateMipmaps,r.internalFormat=n.internalFormat,this.textures=[];let o=n.count;for(let a=0;a<o;a++)this.textures[a]=r.clone(),this.textures[a].isRenderTargetTexture=!0,this.textures[a].renderTarget=this;this.depthBuffer=n.depthBuffer,this.stencilBuffer=n.stencilBuffer,this.resolveDepthBuffer=n.resolveDepthBuffer,this.resolveStencilBuffer=n.resolveStencilBuffer,this._depthTexture=null,this.depthTexture=n.depthTexture,this.samples=n.samples}get texture(){return this.textures[0]}set texture(t){this.textures[0]=t}set depthTexture(t){this._depthTexture!==null&&(this._depthTexture.renderTarget=null),t!==null&&(t.renderTarget=this),this._depthTexture=t}get depthTexture(){return this._depthTexture}setSize(t,e,n=1){if(this.width!==t||this.height!==e||this.depth!==n){this.width=t,this.height=e,this.depth=n;for(let s=0,r=this.textures.length;s<r;s++)this.textures[s].image.width=t,this.textures[s].image.height=e,this.textures[s].image.depth=n;this.dispose()}this.viewport.set(0,0,t,e),this.scissor.set(0,0,t,e)}clone(){return new this.constructor().copy(this)}copy(t){this.width=t.width,this.height=t.height,this.depth=t.depth,this.scissor.copy(t.scissor),this.scissorTest=t.scissorTest,this.viewport.copy(t.viewport),this.textures.length=0;for(let e=0,n=t.textures.length;e<n;e++){this.textures[e]=t.textures[e].clone(),this.textures[e].isRenderTargetTexture=!0,this.textures[e].renderTarget=this;let s=Object.assign({},t.textures[e].image);this.textures[e].source=new Co(s)}return this.depthBuffer=t.depthBuffer,this.stencilBuffer=t.stencilBuffer,this.resolveDepthBuffer=t.resolveDepthBuffer,this.resolveStencilBuffer=t.resolveStencilBuffer,t.depthTexture!==null&&(this.depthTexture=t.depthTexture.clone()),this.samples=t.samples,this}dispose(){this.dispatchEvent({type:"dispose"})}},Mi=class extends hc{constructor(t=1,e=1,n={}){super(t,e,n),this.isWebGLRenderTarget=!0}},Ra=class extends Qn{constructor(t=null,e=1,n=1,s=1){super(null),this.isDataArrayTexture=!0,this.image={data:t,width:e,height:n,depth:s},this.magFilter=Zn,this.minFilter=Zn,this.wrapR=Zs,this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1,this.layerUpdates=new Set}addLayerUpdate(t){this.layerUpdates.add(t)}clearLayerUpdates(){this.layerUpdates.clear()}};var uc=class extends Qn{constructor(t=null,e=1,n=1,s=1){super(null),this.isData3DTexture=!0,this.image={data:t,width:e,height:n,depth:s},this.magFilter=Zn,this.minFilter=Zn,this.wrapR=Zs,this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1}};var $n=class{constructor(t=0,e=0,n=0,s=1){this.isQuaternion=!0,this._x=t,this._y=e,this._z=n,this._w=s}static slerpFlat(t,e,n,s,r,o,a){let l=n[s+0],c=n[s+1],h=n[s+2],u=n[s+3],f=r[o+0],p=r[o+1],g=r[o+2],_=r[o+3];if(a===0){t[e+0]=l,t[e+1]=c,t[e+2]=h,t[e+3]=u;return}if(a===1){t[e+0]=f,t[e+1]=p,t[e+2]=g,t[e+3]=_;return}if(u!==_||l!==f||c!==p||h!==g){let m=1-a,d=l*f+c*p+h*g+u*_,A=d>=0?1:-1,v=1-d*d;if(v>Number.EPSILON){let R=Math.sqrt(v),T=Math.atan2(R,d*A);m=Math.sin(m*T)/R,a=Math.sin(a*T)/R}let M=a*A;if(l=l*m+f*M,c=c*m+p*M,h=h*m+g*M,u=u*m+_*M,m===1-a){let R=1/Math.sqrt(l*l+c*c+h*h+u*u);l*=R,c*=R,h*=R,u*=R}}t[e]=l,t[e+1]=c,t[e+2]=h,t[e+3]=u}static multiplyQuaternionsFlat(t,e,n,s,r,o){let a=n[s],l=n[s+1],c=n[s+2],h=n[s+3],u=r[o],f=r[o+1],p=r[o+2],g=r[o+3];return t[e]=a*g+h*u+l*p-c*f,t[e+1]=l*g+h*f+c*u-a*p,t[e+2]=c*g+h*p+a*f-l*u,t[e+3]=h*g-a*u-l*f-c*p,t}get x(){return this._x}set x(t){this._x=t,this._onChangeCallback()}get y(){return this._y}set y(t){this._y=t,this._onChangeCallback()}get z(){return this._z}set z(t){this._z=t,this._onChangeCallback()}get w(){return this._w}set w(t){this._w=t,this._onChangeCallback()}set(t,e,n,s){return this._x=t,this._y=e,this._z=n,this._w=s,this._onChangeCallback(),this}clone(){return new this.constructor(this._x,this._y,this._z,this._w)}copy(t){return this._x=t.x,this._y=t.y,this._z=t.z,this._w=t.w,this._onChangeCallback(),this}setFromEuler(t,e=!0){let n=t._x,s=t._y,r=t._z,o=t._order,a=Math.cos,l=Math.sin,c=a(n/2),h=a(s/2),u=a(r/2),f=l(n/2),p=l(s/2),g=l(r/2);switch(o){case"XYZ":this._x=f*h*u+c*p*g,this._y=c*p*u-f*h*g,this._z=c*h*g+f*p*u,this._w=c*h*u-f*p*g;break;case"YXZ":this._x=f*h*u+c*p*g,this._y=c*p*u-f*h*g,this._z=c*h*g-f*p*u,this._w=c*h*u+f*p*g;break;case"ZXY":this._x=f*h*u-c*p*g,this._y=c*p*u+f*h*g,this._z=c*h*g+f*p*u,this._w=c*h*u-f*p*g;break;case"ZYX":this._x=f*h*u-c*p*g,this._y=c*p*u+f*h*g,this._z=c*h*g-f*p*u,this._w=c*h*u+f*p*g;break;case"YZX":this._x=f*h*u+c*p*g,this._y=c*p*u+f*h*g,this._z=c*h*g-f*p*u,this._w=c*h*u-f*p*g;break;case"XZY":this._x=f*h*u-c*p*g,this._y=c*p*u-f*h*g,this._z=c*h*g+f*p*u,this._w=c*h*u+f*p*g;break;default:console.warn("THREE.Quaternion: .setFromEuler() encountered an unknown order: "+o)}return e===!0&&this._onChangeCallback(),this}setFromAxisAngle(t,e){let n=e/2,s=Math.sin(n);return this._x=t.x*s,this._y=t.y*s,this._z=t.z*s,this._w=Math.cos(n),this._onChangeCallback(),this}setFromRotationMatrix(t){let e=t.elements,n=e[0],s=e[4],r=e[8],o=e[1],a=e[5],l=e[9],c=e[2],h=e[6],u=e[10],f=n+a+u;if(f>0){let p=.5/Math.sqrt(f+1);this._w=.25/p,this._x=(h-l)*p,this._y=(r-c)*p,this._z=(o-s)*p}else if(n>a&&n>u){let p=2*Math.sqrt(1+n-a-u);this._w=(h-l)/p,this._x=.25*p,this._y=(s+o)/p,this._z=(r+c)/p}else if(a>u){let p=2*Math.sqrt(1+a-n-u);this._w=(r-c)/p,this._x=(s+o)/p,this._y=.25*p,this._z=(l+h)/p}else{let p=2*Math.sqrt(1+u-n-a);this._w=(o-s)/p,this._x=(r+c)/p,this._y=(l+h)/p,this._z=.25*p}return this._onChangeCallback(),this}setFromUnitVectors(t,e){let n=t.dot(e)+1;return n<Number.EPSILON?(n=0,Math.abs(t.x)>Math.abs(t.z)?(this._x=-t.y,this._y=t.x,this._z=0,this._w=n):(this._x=0,this._y=-t.z,this._z=t.y,this._w=n)):(this._x=t.y*e.z-t.z*e.y,this._y=t.z*e.x-t.x*e.z,this._z=t.x*e.y-t.y*e.x,this._w=n),this.normalize()}angleTo(t){return 2*Math.acos(Math.abs(ye(this.dot(t),-1,1)))}rotateTowards(t,e){let n=this.angleTo(t);if(n===0)return this;let s=Math.min(1,e/n);return this.slerp(t,s),this}identity(){return this.set(0,0,0,1)}invert(){return this.conjugate()}conjugate(){return this._x*=-1,this._y*=-1,this._z*=-1,this._onChangeCallback(),this}dot(t){return this._x*t._x+this._y*t._y+this._z*t._z+this._w*t._w}lengthSq(){return this._x*this._x+this._y*this._y+this._z*this._z+this._w*this._w}length(){return Math.sqrt(this._x*this._x+this._y*this._y+this._z*this._z+this._w*this._w)}normalize(){let t=this.length();return t===0?(this._x=0,this._y=0,this._z=0,this._w=1):(t=1/t,this._x=this._x*t,this._y=this._y*t,this._z=this._z*t,this._w=this._w*t),this._onChangeCallback(),this}multiply(t){return this.multiplyQuaternions(this,t)}premultiply(t){return this.multiplyQuaternions(t,this)}multiplyQuaternions(t,e){let n=t._x,s=t._y,r=t._z,o=t._w,a=e._x,l=e._y,c=e._z,h=e._w;return this._x=n*h+o*a+s*c-r*l,this._y=s*h+o*l+r*a-n*c,this._z=r*h+o*c+n*l-s*a,this._w=o*h-n*a-s*l-r*c,this._onChangeCallback(),this}slerp(t,e){if(e===0)return this;if(e===1)return this.copy(t);let n=this._x,s=this._y,r=this._z,o=this._w,a=o*t._w+n*t._x+s*t._y+r*t._z;if(a<0?(this._w=-t._w,this._x=-t._x,this._y=-t._y,this._z=-t._z,a=-a):this.copy(t),a>=1)return this._w=o,this._x=n,this._y=s,this._z=r,this;let l=1-a*a;if(l<=Number.EPSILON){let p=1-e;return this._w=p*o+e*this._w,this._x=p*n+e*this._x,this._y=p*s+e*this._y,this._z=p*r+e*this._z,this.normalize(),this}let c=Math.sqrt(l),h=Math.atan2(c,a),u=Math.sin((1-e)*h)/c,f=Math.sin(e*h)/c;return this._w=o*u+this._w*f,this._x=n*u+this._x*f,this._y=s*u+this._y*f,this._z=r*u+this._z*f,this._onChangeCallback(),this}slerpQuaternions(t,e,n){return this.copy(t).slerp(e,n)}random(){let t=2*Math.PI*Math.random(),e=2*Math.PI*Math.random(),n=Math.random(),s=Math.sqrt(1-n),r=Math.sqrt(n);return this.set(s*Math.sin(t),s*Math.cos(t),r*Math.sin(e),r*Math.cos(e))}equals(t){return t._x===this._x&&t._y===this._y&&t._z===this._z&&t._w===this._w}fromArray(t,e=0){return this._x=t[e],this._y=t[e+1],this._z=t[e+2],this._w=t[e+3],this._onChangeCallback(),this}toArray(t=[],e=0){return t[e]=this._x,t[e+1]=this._y,t[e+2]=this._z,t[e+3]=this._w,t}fromBufferAttribute(t,e){return this._x=t.getX(e),this._y=t.getY(e),this._z=t.getZ(e),this._w=t.getW(e),this._onChangeCallback(),this}toJSON(){return this.toArray()}_onChange(t){return this._onChangeCallback=t,this}_onChangeCallback(){}*[Symbol.iterator](){yield this._x,yield this._y,yield this._z,yield this._w}},Q=class i{constructor(t=0,e=0,n=0){i.prototype.isVector3=!0,this.x=t,this.y=e,this.z=n}set(t,e,n){return n===void 0&&(n=this.z),this.x=t,this.y=e,this.z=n,this}setScalar(t){return this.x=t,this.y=t,this.z=t,this}setX(t){return this.x=t,this}setY(t){return this.y=t,this}setZ(t){return this.z=t,this}setComponent(t,e){switch(t){case 0:this.x=e;break;case 1:this.y=e;break;case 2:this.z=e;break;default:throw new Error("index is out of range: "+t)}return this}getComponent(t){switch(t){case 0:return this.x;case 1:return this.y;case 2:return this.z;default:throw new Error("index is out of range: "+t)}}clone(){return new this.constructor(this.x,this.y,this.z)}copy(t){return this.x=t.x,this.y=t.y,this.z=t.z,this}add(t){return this.x+=t.x,this.y+=t.y,this.z+=t.z,this}addScalar(t){return this.x+=t,this.y+=t,this.z+=t,this}addVectors(t,e){return this.x=t.x+e.x,this.y=t.y+e.y,this.z=t.z+e.z,this}addScaledVector(t,e){return this.x+=t.x*e,this.y+=t.y*e,this.z+=t.z*e,this}sub(t){return this.x-=t.x,this.y-=t.y,this.z-=t.z,this}subScalar(t){return this.x-=t,this.y-=t,this.z-=t,this}subVectors(t,e){return this.x=t.x-e.x,this.y=t.y-e.y,this.z=t.z-e.z,this}multiply(t){return this.x*=t.x,this.y*=t.y,this.z*=t.z,this}multiplyScalar(t){return this.x*=t,this.y*=t,this.z*=t,this}multiplyVectors(t,e){return this.x=t.x*e.x,this.y=t.y*e.y,this.z=t.z*e.z,this}applyEuler(t){return this.applyQuaternion(Lf.setFromEuler(t))}applyAxisAngle(t,e){return this.applyQuaternion(Lf.setFromAxisAngle(t,e))}applyMatrix3(t){let e=this.x,n=this.y,s=this.z,r=t.elements;return this.x=r[0]*e+r[3]*n+r[6]*s,this.y=r[1]*e+r[4]*n+r[7]*s,this.z=r[2]*e+r[5]*n+r[8]*s,this}applyNormalMatrix(t){return this.applyMatrix3(t).normalize()}applyMatrix4(t){let e=this.x,n=this.y,s=this.z,r=t.elements,o=1/(r[3]*e+r[7]*n+r[11]*s+r[15]);return this.x=(r[0]*e+r[4]*n+r[8]*s+r[12])*o,this.y=(r[1]*e+r[5]*n+r[9]*s+r[13])*o,this.z=(r[2]*e+r[6]*n+r[10]*s+r[14])*o,this}applyQuaternion(t){let e=this.x,n=this.y,s=this.z,r=t.x,o=t.y,a=t.z,l=t.w,c=2*(o*s-a*n),h=2*(a*e-r*s),u=2*(r*n-o*e);return this.x=e+l*c+o*u-a*h,this.y=n+l*h+a*c-r*u,this.z=s+l*u+r*h-o*c,this}project(t){return this.applyMatrix4(t.matrixWorldInverse).applyMatrix4(t.projectionMatrix)}unproject(t){return this.applyMatrix4(t.projectionMatrixInverse).applyMatrix4(t.matrixWorld)}transformDirection(t){let e=this.x,n=this.y,s=this.z,r=t.elements;return this.x=r[0]*e+r[4]*n+r[8]*s,this.y=r[1]*e+r[5]*n+r[9]*s,this.z=r[2]*e+r[6]*n+r[10]*s,this.normalize()}divide(t){return this.x/=t.x,this.y/=t.y,this.z/=t.z,this}divideScalar(t){return this.multiplyScalar(1/t)}min(t){return this.x=Math.min(this.x,t.x),this.y=Math.min(this.y,t.y),this.z=Math.min(this.z,t.z),this}max(t){return this.x=Math.max(this.x,t.x),this.y=Math.max(this.y,t.y),this.z=Math.max(this.z,t.z),this}clamp(t,e){return this.x=ye(this.x,t.x,e.x),this.y=ye(this.y,t.y,e.y),this.z=ye(this.z,t.z,e.z),this}clampScalar(t,e){return this.x=ye(this.x,t,e),this.y=ye(this.y,t,e),this.z=ye(this.z,t,e),this}clampLength(t,e){let n=this.length();return this.divideScalar(n||1).multiplyScalar(ye(n,t,e))}floor(){return this.x=Math.floor(this.x),this.y=Math.floor(this.y),this.z=Math.floor(this.z),this}ceil(){return this.x=Math.ceil(this.x),this.y=Math.ceil(this.y),this.z=Math.ceil(this.z),this}round(){return this.x=Math.round(this.x),this.y=Math.round(this.y),this.z=Math.round(this.z),this}roundToZero(){return this.x=Math.trunc(this.x),this.y=Math.trunc(this.y),this.z=Math.trunc(this.z),this}negate(){return this.x=-this.x,this.y=-this.y,this.z=-this.z,this}dot(t){return this.x*t.x+this.y*t.y+this.z*t.z}lengthSq(){return this.x*this.x+this.y*this.y+this.z*this.z}length(){return Math.sqrt(this.x*this.x+this.y*this.y+this.z*this.z)}manhattanLength(){return Math.abs(this.x)+Math.abs(this.y)+Math.abs(this.z)}normalize(){return this.divideScalar(this.length()||1)}setLength(t){return this.normalize().multiplyScalar(t)}lerp(t,e){return this.x+=(t.x-this.x)*e,this.y+=(t.y-this.y)*e,this.z+=(t.z-this.z)*e,this}lerpVectors(t,e,n){return this.x=t.x+(e.x-t.x)*n,this.y=t.y+(e.y-t.y)*n,this.z=t.z+(e.z-t.z)*n,this}cross(t){return this.crossVectors(this,t)}crossVectors(t,e){let n=t.x,s=t.y,r=t.z,o=e.x,a=e.y,l=e.z;return this.x=s*l-r*a,this.y=r*o-n*l,this.z=n*a-s*o,this}projectOnVector(t){let e=t.lengthSq();if(e===0)return this.set(0,0,0);let n=t.dot(this)/e;return this.copy(t).multiplyScalar(n)}projectOnPlane(t){return xh.copy(this).projectOnVector(t),this.sub(xh)}reflect(t){return this.sub(xh.copy(t).multiplyScalar(2*this.dot(t)))}angleTo(t){let e=Math.sqrt(this.lengthSq()*t.lengthSq());if(e===0)return Math.PI/2;let n=this.dot(t)/e;return Math.acos(ye(n,-1,1))}distanceTo(t){return Math.sqrt(this.distanceToSquared(t))}distanceToSquared(t){let e=this.x-t.x,n=this.y-t.y,s=this.z-t.z;return e*e+n*n+s*s}manhattanDistanceTo(t){return Math.abs(this.x-t.x)+Math.abs(this.y-t.y)+Math.abs(this.z-t.z)}setFromSpherical(t){return this.setFromSphericalCoords(t.radius,t.phi,t.theta)}setFromSphericalCoords(t,e,n){let s=Math.sin(e)*t;return this.x=s*Math.sin(n),this.y=Math.cos(e)*t,this.z=s*Math.cos(n),this}setFromCylindrical(t){return this.setFromCylindricalCoords(t.radius,t.theta,t.y)}setFromCylindricalCoords(t,e,n){return this.x=t*Math.sin(e),this.y=n,this.z=t*Math.cos(e),this}setFromMatrixPosition(t){let e=t.elements;return this.x=e[12],this.y=e[13],this.z=e[14],this}setFromMatrixScale(t){let e=this.setFromMatrixColumn(t,0).length(),n=this.setFromMatrixColumn(t,1).length(),s=this.setFromMatrixColumn(t,2).length();return this.x=e,this.y=n,this.z=s,this}setFromMatrixColumn(t,e){return this.fromArray(t.elements,e*4)}setFromMatrix3Column(t,e){return this.fromArray(t.elements,e*3)}setFromEuler(t){return this.x=t._x,this.y=t._y,this.z=t._z,this}setFromColor(t){return this.x=t.r,this.y=t.g,this.z=t.b,this}equals(t){return t.x===this.x&&t.y===this.y&&t.z===this.z}fromArray(t,e=0){return this.x=t[e],this.y=t[e+1],this.z=t[e+2],this}toArray(t=[],e=0){return t[e]=this.x,t[e+1]=this.y,t[e+2]=this.z,t}fromBufferAttribute(t,e){return this.x=t.getX(e),this.y=t.getY(e),this.z=t.getZ(e),this}random(){return this.x=Math.random(),this.y=Math.random(),this.z=Math.random(),this}randomDirection(){let t=Math.random()*Math.PI*2,e=Math.random()*2-1,n=Math.sqrt(1-e*e);return this.x=n*Math.cos(t),this.y=e,this.z=n*Math.sin(t),this}*[Symbol.iterator](){yield this.x,yield this.y,yield this.z}},xh=new Q,Lf=new $n,ts=class{constructor(t=new Q(1/0,1/0,1/0),e=new Q(-1/0,-1/0,-1/0)){this.isBox3=!0,this.min=t,this.max=e}set(t,e){return this.min.copy(t),this.max.copy(e),this}setFromArray(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e+=3)this.expandByPoint(Ni.fromArray(t,e));return this}setFromBufferAttribute(t){this.makeEmpty();for(let e=0,n=t.count;e<n;e++)this.expandByPoint(Ni.fromBufferAttribute(t,e));return this}setFromPoints(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e++)this.expandByPoint(t[e]);return this}setFromCenterAndSize(t,e){let n=Ni.copy(e).multiplyScalar(.5);return this.min.copy(t).sub(n),this.max.copy(t).add(n),this}setFromObject(t,e=!1){return this.makeEmpty(),this.expandByObject(t,e)}clone(){return new this.constructor().copy(this)}copy(t){return this.min.copy(t.min),this.max.copy(t.max),this}makeEmpty(){return this.min.x=this.min.y=this.min.z=1/0,this.max.x=this.max.y=this.max.z=-1/0,this}isEmpty(){return this.max.x<this.min.x||this.max.y<this.min.y||this.max.z<this.min.z}getCenter(t){return this.isEmpty()?t.set(0,0,0):t.addVectors(this.min,this.max).multiplyScalar(.5)}getSize(t){return this.isEmpty()?t.set(0,0,0):t.subVectors(this.max,this.min)}expandByPoint(t){return this.min.min(t),this.max.max(t),this}expandByVector(t){return this.min.sub(t),this.max.add(t),this}expandByScalar(t){return this.min.addScalar(-t),this.max.addScalar(t),this}expandByObject(t,e=!1){t.updateWorldMatrix(!1,!1);let n=t.geometry;if(n!==void 0){let r=n.getAttribute("position");if(e===!0&&r!==void 0&&t.isInstancedMesh!==!0)for(let o=0,a=r.count;o<a;o++)t.isMesh===!0?t.getVertexPosition(o,Ni):Ni.fromBufferAttribute(r,o),Ni.applyMatrix4(t.matrixWorld),this.expandByPoint(Ni);else t.boundingBox!==void 0?(t.boundingBox===null&&t.computeBoundingBox(),Fl.copy(t.boundingBox)):(n.boundingBox===null&&n.computeBoundingBox(),Fl.copy(n.boundingBox)),Fl.applyMatrix4(t.matrixWorld),this.union(Fl)}let s=t.children;for(let r=0,o=s.length;r<o;r++)this.expandByObject(s[r],e);return this}containsPoint(t){return t.x>=this.min.x&&t.x<=this.max.x&&t.y>=this.min.y&&t.y<=this.max.y&&t.z>=this.min.z&&t.z<=this.max.z}containsBox(t){return this.min.x<=t.min.x&&t.max.x<=this.max.x&&this.min.y<=t.min.y&&t.max.y<=this.max.y&&this.min.z<=t.min.z&&t.max.z<=this.max.z}getParameter(t,e){return e.set((t.x-this.min.x)/(this.max.x-this.min.x),(t.y-this.min.y)/(this.max.y-this.min.y),(t.z-this.min.z)/(this.max.z-this.min.z))}intersectsBox(t){return t.max.x>=this.min.x&&t.min.x<=this.max.x&&t.max.y>=this.min.y&&t.min.y<=this.max.y&&t.max.z>=this.min.z&&t.min.z<=this.max.z}intersectsSphere(t){return this.clampPoint(t.center,Ni),Ni.distanceToSquared(t.center)<=t.radius*t.radius}intersectsPlane(t){let e,n;return t.normal.x>0?(e=t.normal.x*this.min.x,n=t.normal.x*this.max.x):(e=t.normal.x*this.max.x,n=t.normal.x*this.min.x),t.normal.y>0?(e+=t.normal.y*this.min.y,n+=t.normal.y*this.max.y):(e+=t.normal.y*this.max.y,n+=t.normal.y*this.min.y),t.normal.z>0?(e+=t.normal.z*this.min.z,n+=t.normal.z*this.max.z):(e+=t.normal.z*this.max.z,n+=t.normal.z*this.min.z),e<=-t.constant&&n>=-t.constant}intersectsTriangle(t){if(this.isEmpty())return!1;this.getCenter(da),Ol.subVectors(this.max,da),uo.subVectors(t.a,da),fo.subVectors(t.b,da),po.subVectors(t.c,da),Vs.subVectors(fo,uo),Qs.subVectors(po,fo),Sr.subVectors(uo,po);let e=[0,-Vs.z,Vs.y,0,-Qs.z,Qs.y,0,-Sr.z,Sr.y,Vs.z,0,-Vs.x,Qs.z,0,-Qs.x,Sr.z,0,-Sr.x,-Vs.y,Vs.x,0,-Qs.y,Qs.x,0,-Sr.y,Sr.x,0];return!Mh(e,uo,fo,po,Ol)||(e=[1,0,0,0,1,0,0,0,1],!Mh(e,uo,fo,po,Ol))?!1:(Bl.crossVectors(Vs,Qs),e=[Bl.x,Bl.y,Bl.z],Mh(e,uo,fo,po,Ol))}clampPoint(t,e){return e.copy(t).clamp(this.min,this.max)}distanceToPoint(t){return this.clampPoint(t,Ni).distanceTo(t)}getBoundingSphere(t){return this.isEmpty()?t.makeEmpty():(this.getCenter(t.center),t.radius=this.getSize(Ni).length()*.5),t}intersect(t){return this.min.max(t.min),this.max.min(t.max),this.isEmpty()&&this.makeEmpty(),this}union(t){return this.min.min(t.min),this.max.max(t.max),this}applyMatrix4(t){return this.isEmpty()?this:(gs[0].set(this.min.x,this.min.y,this.min.z).applyMatrix4(t),gs[1].set(this.min.x,this.min.y,this.max.z).applyMatrix4(t),gs[2].set(this.min.x,this.max.y,this.min.z).applyMatrix4(t),gs[3].set(this.min.x,this.max.y,this.max.z).applyMatrix4(t),gs[4].set(this.max.x,this.min.y,this.min.z).applyMatrix4(t),gs[5].set(this.max.x,this.min.y,this.max.z).applyMatrix4(t),gs[6].set(this.max.x,this.max.y,this.min.z).applyMatrix4(t),gs[7].set(this.max.x,this.max.y,this.max.z).applyMatrix4(t),this.setFromPoints(gs),this)}translate(t){return this.min.add(t),this.max.add(t),this}equals(t){return t.min.equals(this.min)&&t.max.equals(this.max)}},gs=[new Q,new Q,new Q,new Q,new Q,new Q,new Q,new Q],Ni=new Q,Fl=new ts,uo=new Q,fo=new Q,po=new Q,Vs=new Q,Qs=new Q,Sr=new Q,da=new Q,Ol=new Q,Bl=new Q,br=new Q;function Mh(i,t,e,n,s){for(let r=0,o=i.length-3;r<=o;r+=3){br.fromArray(i,r);let a=s.x*Math.abs(br.x)+s.y*Math.abs(br.y)+s.z*Math.abs(br.z),l=t.dot(br),c=e.dot(br),h=n.dot(br);if(Math.max(-Math.max(l,c,h),Math.min(l,c,h))>a)return!1}return!0}var jm=new ts,pa=new Q,Sh=new Q,Ks=class{constructor(t=new Q,e=-1){this.isSphere=!0,this.center=t,this.radius=e}set(t,e){return this.center.copy(t),this.radius=e,this}setFromPoints(t,e){let n=this.center;e!==void 0?n.copy(e):jm.setFromPoints(t).getCenter(n);let s=0;for(let r=0,o=t.length;r<o;r++)s=Math.max(s,n.distanceToSquared(t[r]));return this.radius=Math.sqrt(s),this}copy(t){return this.center.copy(t.center),this.radius=t.radius,this}isEmpty(){return this.radius<0}makeEmpty(){return this.center.set(0,0,0),this.radius=-1,this}containsPoint(t){return t.distanceToSquared(this.center)<=this.radius*this.radius}distanceToPoint(t){return t.distanceTo(this.center)-this.radius}intersectsSphere(t){let e=this.radius+t.radius;return t.center.distanceToSquared(this.center)<=e*e}intersectsBox(t){return t.intersectsSphere(this)}intersectsPlane(t){return Math.abs(t.distanceToPoint(this.center))<=this.radius}clampPoint(t,e){let n=this.center.distanceToSquared(t);return e.copy(t),n>this.radius*this.radius&&(e.sub(this.center).normalize(),e.multiplyScalar(this.radius).add(this.center)),e}getBoundingBox(t){return this.isEmpty()?(t.makeEmpty(),t):(t.set(this.center,this.center),t.expandByScalar(this.radius),t)}applyMatrix4(t){return this.center.applyMatrix4(t),this.radius=this.radius*t.getMaxScaleOnAxis(),this}translate(t){return this.center.add(t),this}expandByPoint(t){if(this.isEmpty())return this.center.copy(t),this.radius=0,this;pa.subVectors(t,this.center);let e=pa.lengthSq();if(e>this.radius*this.radius){let n=Math.sqrt(e),s=(n-this.radius)*.5;this.center.addScaledVector(pa,s/n),this.radius+=s}return this}union(t){return t.isEmpty()?this:this.isEmpty()?(this.copy(t),this):(this.center.equals(t.center)===!0?this.radius=Math.max(this.radius,t.radius):(Sh.subVectors(t.center,this.center).setLength(t.radius),this.expandByPoint(pa.copy(t.center).add(Sh)),this.expandByPoint(pa.copy(t.center).sub(Sh))),this)}equals(t){return t.center.equals(this.center)&&t.radius===this.radius}clone(){return new this.constructor().copy(this)}},ys=new Q,bh=new Q,kl=new Q,Gs=new Q,wh=new Q,Hl=new Q,Eh=new Q,Ca=class{constructor(t=new Q,e=new Q(0,0,-1)){this.origin=t,this.direction=e}set(t,e){return this.origin.copy(t),this.direction.copy(e),this}copy(t){return this.origin.copy(t.origin),this.direction.copy(t.direction),this}at(t,e){return e.copy(this.origin).addScaledVector(this.direction,t)}lookAt(t){return this.direction.copy(t).sub(this.origin).normalize(),this}recast(t){return this.origin.copy(this.at(t,ys)),this}closestPointToPoint(t,e){e.subVectors(t,this.origin);let n=e.dot(this.direction);return n<0?e.copy(this.origin):e.copy(this.origin).addScaledVector(this.direction,n)}distanceToPoint(t){return Math.sqrt(this.distanceSqToPoint(t))}distanceSqToPoint(t){let e=ys.subVectors(t,this.origin).dot(this.direction);return e<0?this.origin.distanceToSquared(t):(ys.copy(this.origin).addScaledVector(this.direction,e),ys.distanceToSquared(t))}distanceSqToSegment(t,e,n,s){bh.copy(t).add(e).multiplyScalar(.5),kl.copy(e).sub(t).normalize(),Gs.copy(this.origin).sub(bh);let r=t.distanceTo(e)*.5,o=-this.direction.dot(kl),a=Gs.dot(this.direction),l=-Gs.dot(kl),c=Gs.lengthSq(),h=Math.abs(1-o*o),u,f,p,g;if(h>0)if(u=o*l-a,f=o*a-l,g=r*h,u>=0)if(f>=-g)if(f<=g){let _=1/h;u*=_,f*=_,p=u*(u+o*f+2*a)+f*(o*u+f+2*l)+c}else f=r,u=Math.max(0,-(o*f+a)),p=-u*u+f*(f+2*l)+c;else f=-r,u=Math.max(0,-(o*f+a)),p=-u*u+f*(f+2*l)+c;else f<=-g?(u=Math.max(0,-(-o*r+a)),f=u>0?-r:Math.min(Math.max(-r,-l),r),p=-u*u+f*(f+2*l)+c):f<=g?(u=0,f=Math.min(Math.max(-r,-l),r),p=f*(f+2*l)+c):(u=Math.max(0,-(o*r+a)),f=u>0?r:Math.min(Math.max(-r,-l),r),p=-u*u+f*(f+2*l)+c);else f=o>0?-r:r,u=Math.max(0,-(o*f+a)),p=-u*u+f*(f+2*l)+c;return n&&n.copy(this.origin).addScaledVector(this.direction,u),s&&s.copy(bh).addScaledVector(kl,f),p}intersectSphere(t,e){ys.subVectors(t.center,this.origin);let n=ys.dot(this.direction),s=ys.dot(ys)-n*n,r=t.radius*t.radius;if(s>r)return null;let o=Math.sqrt(r-s),a=n-o,l=n+o;return l<0?null:a<0?this.at(l,e):this.at(a,e)}intersectsSphere(t){return this.distanceSqToPoint(t.center)<=t.radius*t.radius}distanceToPlane(t){let e=t.normal.dot(this.direction);if(e===0)return t.distanceToPoint(this.origin)===0?0:null;let n=-(this.origin.dot(t.normal)+t.constant)/e;return n>=0?n:null}intersectPlane(t,e){let n=this.distanceToPlane(t);return n===null?null:this.at(n,e)}intersectsPlane(t){let e=t.distanceToPoint(this.origin);return e===0||t.normal.dot(this.direction)*e<0}intersectBox(t,e){let n,s,r,o,a,l,c=1/this.direction.x,h=1/this.direction.y,u=1/this.direction.z,f=this.origin;return c>=0?(n=(t.min.x-f.x)*c,s=(t.max.x-f.x)*c):(n=(t.max.x-f.x)*c,s=(t.min.x-f.x)*c),h>=0?(r=(t.min.y-f.y)*h,o=(t.max.y-f.y)*h):(r=(t.max.y-f.y)*h,o=(t.min.y-f.y)*h),n>o||r>s||((r>n||isNaN(n))&&(n=r),(o<s||isNaN(s))&&(s=o),u>=0?(a=(t.min.z-f.z)*u,l=(t.max.z-f.z)*u):(a=(t.max.z-f.z)*u,l=(t.min.z-f.z)*u),n>l||a>s)||((a>n||n!==n)&&(n=a),(l<s||s!==s)&&(s=l),s<0)?null:this.at(n>=0?n:s,e)}intersectsBox(t){return this.intersectBox(t,ys)!==null}intersectTriangle(t,e,n,s,r){wh.subVectors(e,t),Hl.subVectors(n,t),Eh.crossVectors(wh,Hl);let o=this.direction.dot(Eh),a;if(o>0){if(s)return null;a=1}else if(o<0)a=-1,o=-o;else return null;Gs.subVectors(this.origin,t);let l=a*this.direction.dot(Hl.crossVectors(Gs,Hl));if(l<0)return null;let c=a*this.direction.dot(wh.cross(Gs));if(c<0||l+c>o)return null;let h=-a*Gs.dot(Eh);return h<0?null:this.at(h/o,r)}applyMatrix4(t){return this.origin.applyMatrix4(t),this.direction.transformDirection(t),this}equals(t){return t.origin.equals(this.origin)&&t.direction.equals(this.direction)}clone(){return new this.constructor().copy(this)}},Oe=class i{constructor(t,e,n,s,r,o,a,l,c,h,u,f,p,g,_,m){i.prototype.isMatrix4=!0,this.elements=[1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1],t!==void 0&&this.set(t,e,n,s,r,o,a,l,c,h,u,f,p,g,_,m)}set(t,e,n,s,r,o,a,l,c,h,u,f,p,g,_,m){let d=this.elements;return d[0]=t,d[4]=e,d[8]=n,d[12]=s,d[1]=r,d[5]=o,d[9]=a,d[13]=l,d[2]=c,d[6]=h,d[10]=u,d[14]=f,d[3]=p,d[7]=g,d[11]=_,d[15]=m,this}identity(){return this.set(1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1),this}clone(){return new i().fromArray(this.elements)}copy(t){let e=this.elements,n=t.elements;return e[0]=n[0],e[1]=n[1],e[2]=n[2],e[3]=n[3],e[4]=n[4],e[5]=n[5],e[6]=n[6],e[7]=n[7],e[8]=n[8],e[9]=n[9],e[10]=n[10],e[11]=n[11],e[12]=n[12],e[13]=n[13],e[14]=n[14],e[15]=n[15],this}copyPosition(t){let e=this.elements,n=t.elements;return e[12]=n[12],e[13]=n[13],e[14]=n[14],this}setFromMatrix3(t){let e=t.elements;return this.set(e[0],e[3],e[6],0,e[1],e[4],e[7],0,e[2],e[5],e[8],0,0,0,0,1),this}extractBasis(t,e,n){return t.setFromMatrixColumn(this,0),e.setFromMatrixColumn(this,1),n.setFromMatrixColumn(this,2),this}makeBasis(t,e,n){return this.set(t.x,e.x,n.x,0,t.y,e.y,n.y,0,t.z,e.z,n.z,0,0,0,0,1),this}extractRotation(t){let e=this.elements,n=t.elements,s=1/mo.setFromMatrixColumn(t,0).length(),r=1/mo.setFromMatrixColumn(t,1).length(),o=1/mo.setFromMatrixColumn(t,2).length();return e[0]=n[0]*s,e[1]=n[1]*s,e[2]=n[2]*s,e[3]=0,e[4]=n[4]*r,e[5]=n[5]*r,e[6]=n[6]*r,e[7]=0,e[8]=n[8]*o,e[9]=n[9]*o,e[10]=n[10]*o,e[11]=0,e[12]=0,e[13]=0,e[14]=0,e[15]=1,this}makeRotationFromEuler(t){let e=this.elements,n=t.x,s=t.y,r=t.z,o=Math.cos(n),a=Math.sin(n),l=Math.cos(s),c=Math.sin(s),h=Math.cos(r),u=Math.sin(r);if(t.order==="XYZ"){let f=o*h,p=o*u,g=a*h,_=a*u;e[0]=l*h,e[4]=-l*u,e[8]=c,e[1]=p+g*c,e[5]=f-_*c,e[9]=-a*l,e[2]=_-f*c,e[6]=g+p*c,e[10]=o*l}else if(t.order==="YXZ"){let f=l*h,p=l*u,g=c*h,_=c*u;e[0]=f+_*a,e[4]=g*a-p,e[8]=o*c,e[1]=o*u,e[5]=o*h,e[9]=-a,e[2]=p*a-g,e[6]=_+f*a,e[10]=o*l}else if(t.order==="ZXY"){let f=l*h,p=l*u,g=c*h,_=c*u;e[0]=f-_*a,e[4]=-o*u,e[8]=g+p*a,e[1]=p+g*a,e[5]=o*h,e[9]=_-f*a,e[2]=-o*c,e[6]=a,e[10]=o*l}else if(t.order==="ZYX"){let f=o*h,p=o*u,g=a*h,_=a*u;e[0]=l*h,e[4]=g*c-p,e[8]=f*c+_,e[1]=l*u,e[5]=_*c+f,e[9]=p*c-g,e[2]=-c,e[6]=a*l,e[10]=o*l}else if(t.order==="YZX"){let f=o*l,p=o*c,g=a*l,_=a*c;e[0]=l*h,e[4]=_-f*u,e[8]=g*u+p,e[1]=u,e[5]=o*h,e[9]=-a*h,e[2]=-c*h,e[6]=p*u+g,e[10]=f-_*u}else if(t.order==="XZY"){let f=o*l,p=o*c,g=a*l,_=a*c;e[0]=l*h,e[4]=-u,e[8]=c*h,e[1]=f*u+_,e[5]=o*h,e[9]=p*u-g,e[2]=g*u-p,e[6]=a*h,e[10]=_*u+f}return e[3]=0,e[7]=0,e[11]=0,e[12]=0,e[13]=0,e[14]=0,e[15]=1,this}makeRotationFromQuaternion(t){return this.compose(t1,t,e1)}lookAt(t,e,n){let s=this.elements;return li.subVectors(t,e),li.lengthSq()===0&&(li.z=1),li.normalize(),Ws.crossVectors(n,li),Ws.lengthSq()===0&&(Math.abs(n.z)===1?li.x+=1e-4:li.z+=1e-4,li.normalize(),Ws.crossVectors(n,li)),Ws.normalize(),zl.crossVectors(li,Ws),s[0]=Ws.x,s[4]=zl.x,s[8]=li.x,s[1]=Ws.y,s[5]=zl.y,s[9]=li.y,s[2]=Ws.z,s[6]=zl.z,s[10]=li.z,this}multiply(t){return this.multiplyMatrices(this,t)}premultiply(t){return this.multiplyMatrices(t,this)}multiplyMatrices(t,e){let n=t.elements,s=e.elements,r=this.elements,o=n[0],a=n[4],l=n[8],c=n[12],h=n[1],u=n[5],f=n[9],p=n[13],g=n[2],_=n[6],m=n[10],d=n[14],A=n[3],v=n[7],M=n[11],R=n[15],T=s[0],w=s[4],P=s[8],y=s[12],x=s[1],N=s[5],z=s[9],Z=s[13],$=s[2],ot=s[6],j=s[10],ut=s[14],G=s[3],Mt=s[7],At=s[11],Ct=s[15];return r[0]=o*T+a*x+l*$+c*G,r[4]=o*w+a*N+l*ot+c*Mt,r[8]=o*P+a*z+l*j+c*At,r[12]=o*y+a*Z+l*ut+c*Ct,r[1]=h*T+u*x+f*$+p*G,r[5]=h*w+u*N+f*ot+p*Mt,r[9]=h*P+u*z+f*j+p*At,r[13]=h*y+u*Z+f*ut+p*Ct,r[2]=g*T+_*x+m*$+d*G,r[6]=g*w+_*N+m*ot+d*Mt,r[10]=g*P+_*z+m*j+d*At,r[14]=g*y+_*Z+m*ut+d*Ct,r[3]=A*T+v*x+M*$+R*G,r[7]=A*w+v*N+M*ot+R*Mt,r[11]=A*P+v*z+M*j+R*At,r[15]=A*y+v*Z+M*ut+R*Ct,this}multiplyScalar(t){let e=this.elements;return e[0]*=t,e[4]*=t,e[8]*=t,e[12]*=t,e[1]*=t,e[5]*=t,e[9]*=t,e[13]*=t,e[2]*=t,e[6]*=t,e[10]*=t,e[14]*=t,e[3]*=t,e[7]*=t,e[11]*=t,e[15]*=t,this}determinant(){let t=this.elements,e=t[0],n=t[4],s=t[8],r=t[12],o=t[1],a=t[5],l=t[9],c=t[13],h=t[2],u=t[6],f=t[10],p=t[14],g=t[3],_=t[7],m=t[11],d=t[15];return g*(+r*l*u-s*c*u-r*a*f+n*c*f+s*a*p-n*l*p)+_*(+e*l*p-e*c*f+r*o*f-s*o*p+s*c*h-r*l*h)+m*(+e*c*u-e*a*p-r*o*u+n*o*p+r*a*h-n*c*h)+d*(-s*a*h-e*l*u+e*a*f+s*o*u-n*o*f+n*l*h)}transpose(){let t=this.elements,e;return e=t[1],t[1]=t[4],t[4]=e,e=t[2],t[2]=t[8],t[8]=e,e=t[6],t[6]=t[9],t[9]=e,e=t[3],t[3]=t[12],t[12]=e,e=t[7],t[7]=t[13],t[13]=e,e=t[11],t[11]=t[14],t[14]=e,this}setPosition(t,e,n){let s=this.elements;return t.isVector3?(s[12]=t.x,s[13]=t.y,s[14]=t.z):(s[12]=t,s[13]=e,s[14]=n),this}invert(){let t=this.elements,e=t[0],n=t[1],s=t[2],r=t[3],o=t[4],a=t[5],l=t[6],c=t[7],h=t[8],u=t[9],f=t[10],p=t[11],g=t[12],_=t[13],m=t[14],d=t[15],A=u*m*c-_*f*c+_*l*p-a*m*p-u*l*d+a*f*d,v=g*f*c-h*m*c-g*l*p+o*m*p+h*l*d-o*f*d,M=h*_*c-g*u*c+g*a*p-o*_*p-h*a*d+o*u*d,R=g*u*l-h*_*l-g*a*f+o*_*f+h*a*m-o*u*m,T=e*A+n*v+s*M+r*R;if(T===0)return this.set(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);let w=1/T;return t[0]=A*w,t[1]=(_*f*r-u*m*r-_*s*p+n*m*p+u*s*d-n*f*d)*w,t[2]=(a*m*r-_*l*r+_*s*c-n*m*c-a*s*d+n*l*d)*w,t[3]=(u*l*r-a*f*r-u*s*c+n*f*c+a*s*p-n*l*p)*w,t[4]=v*w,t[5]=(h*m*r-g*f*r+g*s*p-e*m*p-h*s*d+e*f*d)*w,t[6]=(g*l*r-o*m*r-g*s*c+e*m*c+o*s*d-e*l*d)*w,t[7]=(o*f*r-h*l*r+h*s*c-e*f*c-o*s*p+e*l*p)*w,t[8]=M*w,t[9]=(g*u*r-h*_*r-g*n*p+e*_*p+h*n*d-e*u*d)*w,t[10]=(o*_*r-g*a*r+g*n*c-e*_*c-o*n*d+e*a*d)*w,t[11]=(h*a*r-o*u*r-h*n*c+e*u*c+o*n*p-e*a*p)*w,t[12]=R*w,t[13]=(h*_*s-g*u*s+g*n*f-e*_*f-h*n*m+e*u*m)*w,t[14]=(g*a*s-o*_*s-g*n*l+e*_*l+o*n*m-e*a*m)*w,t[15]=(o*u*s-h*a*s+h*n*l-e*u*l-o*n*f+e*a*f)*w,this}scale(t){let e=this.elements,n=t.x,s=t.y,r=t.z;return e[0]*=n,e[4]*=s,e[8]*=r,e[1]*=n,e[5]*=s,e[9]*=r,e[2]*=n,e[6]*=s,e[10]*=r,e[3]*=n,e[7]*=s,e[11]*=r,this}getMaxScaleOnAxis(){let t=this.elements,e=t[0]*t[0]+t[1]*t[1]+t[2]*t[2],n=t[4]*t[4]+t[5]*t[5]+t[6]*t[6],s=t[8]*t[8]+t[9]*t[9]+t[10]*t[10];return Math.sqrt(Math.max(e,n,s))}makeTranslation(t,e,n){return t.isVector3?this.set(1,0,0,t.x,0,1,0,t.y,0,0,1,t.z,0,0,0,1):this.set(1,0,0,t,0,1,0,e,0,0,1,n,0,0,0,1),this}makeRotationX(t){let e=Math.cos(t),n=Math.sin(t);return this.set(1,0,0,0,0,e,-n,0,0,n,e,0,0,0,0,1),this}makeRotationY(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,0,n,0,0,1,0,0,-n,0,e,0,0,0,0,1),this}makeRotationZ(t){let e=Math.cos(t),n=Math.sin(t);return this.set(e,-n,0,0,n,e,0,0,0,0,1,0,0,0,0,1),this}makeRotationAxis(t,e){let n=Math.cos(e),s=Math.sin(e),r=1-n,o=t.x,a=t.y,l=t.z,c=r*o,h=r*a;return this.set(c*o+n,c*a-s*l,c*l+s*a,0,c*a+s*l,h*a+n,h*l-s*o,0,c*l-s*a,h*l+s*o,r*l*l+n,0,0,0,0,1),this}makeScale(t,e,n){return this.set(t,0,0,0,0,e,0,0,0,0,n,0,0,0,0,1),this}makeShear(t,e,n,s,r,o){return this.set(1,n,r,0,t,1,o,0,e,s,1,0,0,0,0,1),this}compose(t,e,n){let s=this.elements,r=e._x,o=e._y,a=e._z,l=e._w,c=r+r,h=o+o,u=a+a,f=r*c,p=r*h,g=r*u,_=o*h,m=o*u,d=a*u,A=l*c,v=l*h,M=l*u,R=n.x,T=n.y,w=n.z;return s[0]=(1-(_+d))*R,s[1]=(p+M)*R,s[2]=(g-v)*R,s[3]=0,s[4]=(p-M)*T,s[5]=(1-(f+d))*T,s[6]=(m+A)*T,s[7]=0,s[8]=(g+v)*w,s[9]=(m-A)*w,s[10]=(1-(f+_))*w,s[11]=0,s[12]=t.x,s[13]=t.y,s[14]=t.z,s[15]=1,this}decompose(t,e,n){let s=this.elements,r=mo.set(s[0],s[1],s[2]).length(),o=mo.set(s[4],s[5],s[6]).length(),a=mo.set(s[8],s[9],s[10]).length();this.determinant()<0&&(r=-r),t.x=s[12],t.y=s[13],t.z=s[14],Ui.copy(this);let c=1/r,h=1/o,u=1/a;return Ui.elements[0]*=c,Ui.elements[1]*=c,Ui.elements[2]*=c,Ui.elements[4]*=h,Ui.elements[5]*=h,Ui.elements[6]*=h,Ui.elements[8]*=u,Ui.elements[9]*=u,Ui.elements[10]*=u,e.setFromRotationMatrix(Ui),n.x=r,n.y=o,n.z=a,this}makePerspective(t,e,n,s,r,o,a=ji){let l=this.elements,c=2*r/(e-t),h=2*r/(n-s),u=(e+t)/(e-t),f=(n+s)/(n-s),p,g;if(a===ji)p=-(o+r)/(o-r),g=-2*o*r/(o-r);else if(a===Ta)p=-o/(o-r),g=-o*r/(o-r);else throw new Error("THREE.Matrix4.makePerspective(): Invalid coordinate system: "+a);return l[0]=c,l[4]=0,l[8]=u,l[12]=0,l[1]=0,l[5]=h,l[9]=f,l[13]=0,l[2]=0,l[6]=0,l[10]=p,l[14]=g,l[3]=0,l[7]=0,l[11]=-1,l[15]=0,this}makeOrthographic(t,e,n,s,r,o,a=ji){let l=this.elements,c=1/(e-t),h=1/(n-s),u=1/(o-r),f=(e+t)*c,p=(n+s)*h,g,_;if(a===ji)g=(o+r)*u,_=-2*u;else if(a===Ta)g=r*u,_=-1*u;else throw new Error("THREE.Matrix4.makeOrthographic(): Invalid coordinate system: "+a);return l[0]=2*c,l[4]=0,l[8]=0,l[12]=-f,l[1]=0,l[5]=2*h,l[9]=0,l[13]=-p,l[2]=0,l[6]=0,l[10]=_,l[14]=-g,l[3]=0,l[7]=0,l[11]=0,l[15]=1,this}equals(t){let e=this.elements,n=t.elements;for(let s=0;s<16;s++)if(e[s]!==n[s])return!1;return!0}fromArray(t,e=0){for(let n=0;n<16;n++)this.elements[n]=t[n+e];return this}toArray(t=[],e=0){let n=this.elements;return t[e]=n[0],t[e+1]=n[1],t[e+2]=n[2],t[e+3]=n[3],t[e+4]=n[4],t[e+5]=n[5],t[e+6]=n[6],t[e+7]=n[7],t[e+8]=n[8],t[e+9]=n[9],t[e+10]=n[10],t[e+11]=n[11],t[e+12]=n[12],t[e+13]=n[13],t[e+14]=n[14],t[e+15]=n[15],t}},mo=new Q,Ui=new Oe,t1=new Q(0,0,0),e1=new Q(1,1,1),Ws=new Q,zl=new Q,li=new Q,Df=new Oe,Nf=new $n,Kn=class i{constructor(t=0,e=0,n=0,s=i.DEFAULT_ORDER){this.isEuler=!0,this._x=t,this._y=e,this._z=n,this._order=s}get x(){return this._x}set x(t){this._x=t,this._onChangeCallback()}get y(){return this._y}set y(t){this._y=t,this._onChangeCallback()}get z(){return this._z}set z(t){this._z=t,this._onChangeCallback()}get order(){return this._order}set order(t){this._order=t,this._onChangeCallback()}set(t,e,n,s=this._order){return this._x=t,this._y=e,this._z=n,this._order=s,this._onChangeCallback(),this}clone(){return new this.constructor(this._x,this._y,this._z,this._order)}copy(t){return this._x=t._x,this._y=t._y,this._z=t._z,this._order=t._order,this._onChangeCallback(),this}setFromRotationMatrix(t,e=this._order,n=!0){let s=t.elements,r=s[0],o=s[4],a=s[8],l=s[1],c=s[5],h=s[9],u=s[2],f=s[6],p=s[10];switch(e){case"XYZ":this._y=Math.asin(ye(a,-1,1)),Math.abs(a)<.9999999?(this._x=Math.atan2(-h,p),this._z=Math.atan2(-o,r)):(this._x=Math.atan2(f,c),this._z=0);break;case"YXZ":this._x=Math.asin(-ye(h,-1,1)),Math.abs(h)<.9999999?(this._y=Math.atan2(a,p),this._z=Math.atan2(l,c)):(this._y=Math.atan2(-u,r),this._z=0);break;case"ZXY":this._x=Math.asin(ye(f,-1,1)),Math.abs(f)<.9999999?(this._y=Math.atan2(-u,p),this._z=Math.atan2(-o,c)):(this._y=0,this._z=Math.atan2(l,r));break;case"ZYX":this._y=Math.asin(-ye(u,-1,1)),Math.abs(u)<.9999999?(this._x=Math.atan2(f,p),this._z=Math.atan2(l,r)):(this._x=0,this._z=Math.atan2(-o,c));break;case"YZX":this._z=Math.asin(ye(l,-1,1)),Math.abs(l)<.9999999?(this._x=Math.atan2(-h,c),this._y=Math.atan2(-u,r)):(this._x=0,this._y=Math.atan2(a,p));break;case"XZY":this._z=Math.asin(-ye(o,-1,1)),Math.abs(o)<.9999999?(this._x=Math.atan2(f,c),this._y=Math.atan2(a,r)):(this._x=Math.atan2(-h,p),this._y=0);break;default:console.warn("THREE.Euler: .setFromRotationMatrix() encountered an unknown order: "+e)}return this._order=e,n===!0&&this._onChangeCallback(),this}setFromQuaternion(t,e,n){return Df.makeRotationFromQuaternion(t),this.setFromRotationMatrix(Df,e,n)}setFromVector3(t,e=this._order){return this.set(t.x,t.y,t.z,e)}reorder(t){return Nf.setFromEuler(this),this.setFromQuaternion(Nf,t)}equals(t){return t._x===this._x&&t._y===this._y&&t._z===this._z&&t._order===this._order}fromArray(t){return this._x=t[0],this._y=t[1],this._z=t[2],t[3]!==void 0&&(this._order=t[3]),this._onChangeCallback(),this}toArray(t=[],e=0){return t[e]=this._x,t[e+1]=this._y,t[e+2]=this._z,t[e+3]=this._order,t}_onChange(t){return this._onChangeCallback=t,this}_onChangeCallback(){}*[Symbol.iterator](){yield this._x,yield this._y,yield this._z,yield this._order}};Kn.DEFAULT_ORDER="XYZ";var Io=class{constructor(){this.mask=1}set(t){this.mask=(1<<t|0)>>>0}enable(t){this.mask|=1<<t|0}enableAll(){this.mask=-1}toggle(t){this.mask^=1<<t|0}disable(t){this.mask&=~(1<<t|0)}disableAll(){this.mask=0}test(t){return(this.mask&t.mask)!==0}isEnabled(t){return(this.mask&(1<<t|0))!==0}},n1=0,Uf=new Q,go=new $n,vs=new Oe,Vl=new Q,ma=new Q,i1=new Q,s1=new $n,Ff=new Q(1,0,0),Of=new Q(0,1,0),Bf=new Q(0,0,1),kf={type:"added"},r1={type:"removed"},yo={type:"childadded",child:null},Th={type:"childremoved",child:null},hn=class i extends Es{constructor(){super(),this.isObject3D=!0,Object.defineProperty(this,"id",{value:n1++}),this.uuid=zr(),this.name="",this.type="Object3D",this.parent=null,this.children=[],this.up=i.DEFAULT_UP.clone();let t=new Q,e=new Kn,n=new $n,s=new Q(1,1,1);function r(){n.setFromEuler(e,!1)}function o(){e.setFromQuaternion(n,void 0,!1)}e._onChange(r),n._onChange(o),Object.defineProperties(this,{position:{configurable:!0,enumerable:!0,value:t},rotation:{configurable:!0,enumerable:!0,value:e},quaternion:{configurable:!0,enumerable:!0,value:n},scale:{configurable:!0,enumerable:!0,value:s},modelViewMatrix:{value:new Oe},normalMatrix:{value:new ie}}),this.matrix=new Oe,this.matrixWorld=new Oe,this.matrixAutoUpdate=i.DEFAULT_MATRIX_AUTO_UPDATE,this.matrixWorldAutoUpdate=i.DEFAULT_MATRIX_WORLD_AUTO_UPDATE,this.matrixWorldNeedsUpdate=!1,this.layers=new Io,this.visible=!0,this.castShadow=!1,this.receiveShadow=!1,this.frustumCulled=!0,this.renderOrder=0,this.animations=[],this.userData={}}onBeforeShadow(){}onAfterShadow(){}onBeforeRender(){}onAfterRender(){}applyMatrix4(t){this.matrixAutoUpdate&&this.updateMatrix(),this.matrix.premultiply(t),this.matrix.decompose(this.position,this.quaternion,this.scale)}applyQuaternion(t){return this.quaternion.premultiply(t),this}setRotationFromAxisAngle(t,e){this.quaternion.setFromAxisAngle(t,e)}setRotationFromEuler(t){this.quaternion.setFromEuler(t,!0)}setRotationFromMatrix(t){this.quaternion.setFromRotationMatrix(t)}setRotationFromQuaternion(t){this.quaternion.copy(t)}rotateOnAxis(t,e){return go.setFromAxisAngle(t,e),this.quaternion.multiply(go),this}rotateOnWorldAxis(t,e){return go.setFromAxisAngle(t,e),this.quaternion.premultiply(go),this}rotateX(t){return this.rotateOnAxis(Ff,t)}rotateY(t){return this.rotateOnAxis(Of,t)}rotateZ(t){return this.rotateOnAxis(Bf,t)}translateOnAxis(t,e){return Uf.copy(t).applyQuaternion(this.quaternion),this.position.add(Uf.multiplyScalar(e)),this}translateX(t){return this.translateOnAxis(Ff,t)}translateY(t){return this.translateOnAxis(Of,t)}translateZ(t){return this.translateOnAxis(Bf,t)}localToWorld(t){return this.updateWorldMatrix(!0,!1),t.applyMatrix4(this.matrixWorld)}worldToLocal(t){return this.updateWorldMatrix(!0,!1),t.applyMatrix4(vs.copy(this.matrixWorld).invert())}lookAt(t,e,n){t.isVector3?Vl.copy(t):Vl.set(t,e,n);let s=this.parent;this.updateWorldMatrix(!0,!1),ma.setFromMatrixPosition(this.matrixWorld),this.isCamera||this.isLight?vs.lookAt(ma,Vl,this.up):vs.lookAt(Vl,ma,this.up),this.quaternion.setFromRotationMatrix(vs),s&&(vs.extractRotation(s.matrixWorld),go.setFromRotationMatrix(vs),this.quaternion.premultiply(go.invert()))}add(t){if(arguments.length>1){for(let e=0;e<arguments.length;e++)this.add(arguments[e]);return this}return t===this?(console.error("THREE.Object3D.add: object can't be added as a child of itself.",t),this):(t&&t.isObject3D?(t.removeFromParent(),t.parent=this,this.children.push(t),t.dispatchEvent(kf),yo.child=t,this.dispatchEvent(yo),yo.child=null):console.error("THREE.Object3D.add: object not an instance of THREE.Object3D.",t),this)}remove(t){if(arguments.length>1){for(let n=0;n<arguments.length;n++)this.remove(arguments[n]);return this}let e=this.children.indexOf(t);return e!==-1&&(t.parent=null,this.children.splice(e,1),t.dispatchEvent(r1),Th.child=t,this.dispatchEvent(Th),Th.child=null),this}removeFromParent(){let t=this.parent;return t!==null&&t.remove(this),this}clear(){return this.remove(...this.children)}attach(t){return this.updateWorldMatrix(!0,!1),vs.copy(this.matrixWorld).invert(),t.parent!==null&&(t.parent.updateWorldMatrix(!0,!1),vs.multiply(t.parent.matrixWorld)),t.applyMatrix4(vs),t.removeFromParent(),t.parent=this,this.children.push(t),t.updateWorldMatrix(!1,!0),t.dispatchEvent(kf),yo.child=t,this.dispatchEvent(yo),yo.child=null,this}getObjectById(t){return this.getObjectByProperty("id",t)}getObjectByName(t){return this.getObjectByProperty("name",t)}getObjectByProperty(t,e){if(this[t]===e)return this;for(let n=0,s=this.children.length;n<s;n++){let o=this.children[n].getObjectByProperty(t,e);if(o!==void 0)return o}}getObjectsByProperty(t,e,n=[]){this[t]===e&&n.push(this);let s=this.children;for(let r=0,o=s.length;r<o;r++)s[r].getObjectsByProperty(t,e,n);return n}getWorldPosition(t){return this.updateWorldMatrix(!0,!1),t.setFromMatrixPosition(this.matrixWorld)}getWorldQuaternion(t){return this.updateWorldMatrix(!0,!1),this.matrixWorld.decompose(ma,t,i1),t}getWorldScale(t){return this.updateWorldMatrix(!0,!1),this.matrixWorld.decompose(ma,s1,t),t}getWorldDirection(t){this.updateWorldMatrix(!0,!1);let e=this.matrixWorld.elements;return t.set(e[8],e[9],e[10]).normalize()}raycast(){}traverse(t){t(this);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].traverse(t)}traverseVisible(t){if(this.visible===!1)return;t(this);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].traverseVisible(t)}traverseAncestors(t){let e=this.parent;e!==null&&(t(e),e.traverseAncestors(t))}updateMatrix(){this.matrix.compose(this.position,this.quaternion,this.scale),this.matrixWorldNeedsUpdate=!0}updateMatrixWorld(t){this.matrixAutoUpdate&&this.updateMatrix(),(this.matrixWorldNeedsUpdate||t)&&(this.matrixWorldAutoUpdate===!0&&(this.parent===null?this.matrixWorld.copy(this.matrix):this.matrixWorld.multiplyMatrices(this.parent.matrixWorld,this.matrix)),this.matrixWorldNeedsUpdate=!1,t=!0);let e=this.children;for(let n=0,s=e.length;n<s;n++)e[n].updateMatrixWorld(t)}updateWorldMatrix(t,e){let n=this.parent;if(t===!0&&n!==null&&n.updateWorldMatrix(!0,!1),this.matrixAutoUpdate&&this.updateMatrix(),this.matrixWorldAutoUpdate===!0&&(this.parent===null?this.matrixWorld.copy(this.matrix):this.matrixWorld.multiplyMatrices(this.parent.matrixWorld,this.matrix)),e===!0){let s=this.children;for(let r=0,o=s.length;r<o;r++)s[r].updateWorldMatrix(!1,!0)}}toJSON(t){let e=t===void 0||typeof t=="string",n={};e&&(t={geometries:{},materials:{},textures:{},images:{},shapes:{},skeletons:{},animations:{},nodes:{}},n.metadata={version:4.6,type:"Object",generator:"Object3D.toJSON"});let s={};s.uuid=this.uuid,s.type=this.type,this.name!==""&&(s.name=this.name),this.castShadow===!0&&(s.castShadow=!0),this.receiveShadow===!0&&(s.receiveShadow=!0),this.visible===!1&&(s.visible=!1),this.frustumCulled===!1&&(s.frustumCulled=!1),this.renderOrder!==0&&(s.renderOrder=this.renderOrder),Object.keys(this.userData).length>0&&(s.userData=this.userData),s.layers=this.layers.mask,s.matrix=this.matrix.toArray(),s.up=this.up.toArray(),this.matrixAutoUpdate===!1&&(s.matrixAutoUpdate=!1),this.isInstancedMesh&&(s.type="InstancedMesh",s.count=this.count,s.instanceMatrix=this.instanceMatrix.toJSON(),this.instanceColor!==null&&(s.instanceColor=this.instanceColor.toJSON())),this.isBatchedMesh&&(s.type="BatchedMesh",s.perObjectFrustumCulled=this.perObjectFrustumCulled,s.sortObjects=this.sortObjects,s.drawRanges=this._drawRanges,s.reservedRanges=this._reservedRanges,s.visibility=this._visibility,s.active=this._active,s.bounds=this._bounds.map(a=>({boxInitialized:a.boxInitialized,boxMin:a.box.min.toArray(),boxMax:a.box.max.toArray(),sphereInitialized:a.sphereInitialized,sphereRadius:a.sphere.radius,sphereCenter:a.sphere.center.toArray()})),s.maxInstanceCount=this._maxInstanceCount,s.maxVertexCount=this._maxVertexCount,s.maxIndexCount=this._maxIndexCount,s.geometryInitialized=this._geometryInitialized,s.geometryCount=this._geometryCount,s.matricesTexture=this._matricesTexture.toJSON(t),this._colorsTexture!==null&&(s.colorsTexture=this._colorsTexture.toJSON(t)),this.boundingSphere!==null&&(s.boundingSphere={center:s.boundingSphere.center.toArray(),radius:s.boundingSphere.radius}),this.boundingBox!==null&&(s.boundingBox={min:s.boundingBox.min.toArray(),max:s.boundingBox.max.toArray()}));function r(a,l){return a[l.uuid]===void 0&&(a[l.uuid]=l.toJSON(t)),l.uuid}if(this.isScene)this.background&&(this.background.isColor?s.background=this.background.toJSON():this.background.isTexture&&(s.background=this.background.toJSON(t).uuid)),this.environment&&this.environment.isTexture&&this.environment.isRenderTargetTexture!==!0&&(s.environment=this.environment.toJSON(t).uuid);else if(this.isMesh||this.isLine||this.isPoints){s.geometry=r(t.geometries,this.geometry);let a=this.geometry.parameters;if(a!==void 0&&a.shapes!==void 0){let l=a.shapes;if(Array.isArray(l))for(let c=0,h=l.length;c<h;c++){let u=l[c];r(t.shapes,u)}else r(t.shapes,l)}}if(this.isSkinnedMesh&&(s.bindMode=this.bindMode,s.bindMatrix=this.bindMatrix.toArray(),this.skeleton!==void 0&&(r(t.skeletons,this.skeleton),s.skeleton=this.skeleton.uuid)),this.material!==void 0)if(Array.isArray(this.material)){let a=[];for(let l=0,c=this.material.length;l<c;l++)a.push(r(t.materials,this.material[l]));s.material=a}else s.material=r(t.materials,this.material);if(this.children.length>0){s.children=[];for(let a=0;a<this.children.length;a++)s.children.push(this.children[a].toJSON(t).object)}if(this.animations.length>0){s.animations=[];for(let a=0;a<this.animations.length;a++){let l=this.animations[a];s.animations.push(r(t.animations,l))}}if(e){let a=o(t.geometries),l=o(t.materials),c=o(t.textures),h=o(t.images),u=o(t.shapes),f=o(t.skeletons),p=o(t.animations),g=o(t.nodes);a.length>0&&(n.geometries=a),l.length>0&&(n.materials=l),c.length>0&&(n.textures=c),h.length>0&&(n.images=h),u.length>0&&(n.shapes=u),f.length>0&&(n.skeletons=f),p.length>0&&(n.animations=p),g.length>0&&(n.nodes=g)}return n.object=s,n;function o(a){let l=[];for(let c in a){let h=a[c];delete h.metadata,l.push(h)}return l}}clone(t){return new this.constructor().copy(this,t)}copy(t,e=!0){if(this.name=t.name,this.up.copy(t.up),this.position.copy(t.position),this.rotation.order=t.rotation.order,this.quaternion.copy(t.quaternion),this.scale.copy(t.scale),this.matrix.copy(t.matrix),this.matrixWorld.copy(t.matrixWorld),this.matrixAutoUpdate=t.matrixAutoUpdate,this.matrixWorldAutoUpdate=t.matrixWorldAutoUpdate,this.matrixWorldNeedsUpdate=t.matrixWorldNeedsUpdate,this.layers.mask=t.layers.mask,this.visible=t.visible,this.castShadow=t.castShadow,this.receiveShadow=t.receiveShadow,this.frustumCulled=t.frustumCulled,this.renderOrder=t.renderOrder,this.animations=t.animations.slice(),this.userData=JSON.parse(JSON.stringify(t.userData)),e===!0)for(let n=0;n<t.children.length;n++){let s=t.children[n];this.add(s.clone())}return this}};hn.DEFAULT_UP=new Q(0,1,0);hn.DEFAULT_MATRIX_AUTO_UPDATE=!0;hn.DEFAULT_MATRIX_WORLD_AUTO_UPDATE=!0;var Fi=new Q,_s=new Q,Ah=new Q,xs=new Q,vo=new Q,_o=new Q,Hf=new Q,Rh=new Q,Ch=new Q,Ih=new Q,Ph=new Re,Lh=new Re,Dh=new Re,Ys=class i{constructor(t=new Q,e=new Q,n=new Q){this.a=t,this.b=e,this.c=n}static getNormal(t,e,n,s){s.subVectors(n,e),Fi.subVectors(t,e),s.cross(Fi);let r=s.lengthSq();return r>0?s.multiplyScalar(1/Math.sqrt(r)):s.set(0,0,0)}static getBarycoord(t,e,n,s,r){Fi.subVectors(s,e),_s.subVectors(n,e),Ah.subVectors(t,e);let o=Fi.dot(Fi),a=Fi.dot(_s),l=Fi.dot(Ah),c=_s.dot(_s),h=_s.dot(Ah),u=o*c-a*a;if(u===0)return r.set(0,0,0),null;let f=1/u,p=(c*l-a*h)*f,g=(o*h-a*l)*f;return r.set(1-p-g,g,p)}static containsPoint(t,e,n,s){return this.getBarycoord(t,e,n,s,xs)===null?!1:xs.x>=0&&xs.y>=0&&xs.x+xs.y<=1}static getInterpolation(t,e,n,s,r,o,a,l){return this.getBarycoord(t,e,n,s,xs)===null?(l.x=0,l.y=0,"z"in l&&(l.z=0),"w"in l&&(l.w=0),null):(l.setScalar(0),l.addScaledVector(r,xs.x),l.addScaledVector(o,xs.y),l.addScaledVector(a,xs.z),l)}static getInterpolatedAttribute(t,e,n,s,r,o){return Ph.setScalar(0),Lh.setScalar(0),Dh.setScalar(0),Ph.fromBufferAttribute(t,e),Lh.fromBufferAttribute(t,n),Dh.fromBufferAttribute(t,s),o.setScalar(0),o.addScaledVector(Ph,r.x),o.addScaledVector(Lh,r.y),o.addScaledVector(Dh,r.z),o}static isFrontFacing(t,e,n,s){return Fi.subVectors(n,e),_s.subVectors(t,e),Fi.cross(_s).dot(s)<0}set(t,e,n){return this.a.copy(t),this.b.copy(e),this.c.copy(n),this}setFromPointsAndIndices(t,e,n,s){return this.a.copy(t[e]),this.b.copy(t[n]),this.c.copy(t[s]),this}setFromAttributeAndIndices(t,e,n,s){return this.a.fromBufferAttribute(t,e),this.b.fromBufferAttribute(t,n),this.c.fromBufferAttribute(t,s),this}clone(){return new this.constructor().copy(this)}copy(t){return this.a.copy(t.a),this.b.copy(t.b),this.c.copy(t.c),this}getArea(){return Fi.subVectors(this.c,this.b),_s.subVectors(this.a,this.b),Fi.cross(_s).length()*.5}getMidpoint(t){return t.addVectors(this.a,this.b).add(this.c).multiplyScalar(1/3)}getNormal(t){return i.getNormal(this.a,this.b,this.c,t)}getPlane(t){return t.setFromCoplanarPoints(this.a,this.b,this.c)}getBarycoord(t,e){return i.getBarycoord(t,this.a,this.b,this.c,e)}getInterpolation(t,e,n,s,r){return i.getInterpolation(t,this.a,this.b,this.c,e,n,s,r)}containsPoint(t){return i.containsPoint(t,this.a,this.b,this.c)}isFrontFacing(t){return i.isFrontFacing(this.a,this.b,this.c,t)}intersectsBox(t){return t.intersectsTriangle(this)}closestPointToPoint(t,e){let n=this.a,s=this.b,r=this.c,o,a;vo.subVectors(s,n),_o.subVectors(r,n),Rh.subVectors(t,n);let l=vo.dot(Rh),c=_o.dot(Rh);if(l<=0&&c<=0)return e.copy(n);Ch.subVectors(t,s);let h=vo.dot(Ch),u=_o.dot(Ch);if(h>=0&&u<=h)return e.copy(s);let f=l*u-h*c;if(f<=0&&l>=0&&h<=0)return o=l/(l-h),e.copy(n).addScaledVector(vo,o);Ih.subVectors(t,r);let p=vo.dot(Ih),g=_o.dot(Ih);if(g>=0&&p<=g)return e.copy(r);let _=p*c-l*g;if(_<=0&&c>=0&&g<=0)return a=c/(c-g),e.copy(n).addScaledVector(_o,a);let m=h*g-p*u;if(m<=0&&u-h>=0&&p-g>=0)return Hf.subVectors(r,s),a=(u-h)/(u-h+(p-g)),e.copy(s).addScaledVector(Hf,a);let d=1/(m+_+f);return o=_*d,a=f*d,e.copy(n).addScaledVector(vo,o).addScaledVector(_o,a)}equals(t){return t.a.equals(this.a)&&t.b.equals(this.b)&&t.c.equals(this.c)}},Zd={aliceblue:15792383,antiquewhite:16444375,aqua:65535,aquamarine:8388564,azure:15794175,beige:16119260,bisque:16770244,black:0,blanchedalmond:16772045,blue:255,blueviolet:9055202,brown:10824234,burlywood:14596231,cadetblue:6266528,chartreuse:8388352,chocolate:13789470,coral:16744272,cornflowerblue:6591981,cornsilk:16775388,crimson:14423100,cyan:65535,darkblue:139,darkcyan:35723,darkgoldenrod:12092939,darkgray:11119017,darkgreen:25600,darkgrey:11119017,darkkhaki:12433259,darkmagenta:9109643,darkolivegreen:5597999,darkorange:16747520,darkorchid:10040012,darkred:9109504,darksalmon:15308410,darkseagreen:9419919,darkslateblue:4734347,darkslategray:3100495,darkslategrey:3100495,darkturquoise:52945,darkviolet:9699539,deeppink:16716947,deepskyblue:49151,dimgray:6908265,dimgrey:6908265,dodgerblue:2003199,firebrick:11674146,floralwhite:16775920,forestgreen:2263842,fuchsia:16711935,gainsboro:14474460,ghostwhite:16316671,gold:16766720,goldenrod:14329120,gray:8421504,green:32768,greenyellow:11403055,grey:8421504,honeydew:15794160,hotpink:16738740,indianred:13458524,indigo:4915330,ivory:16777200,khaki:15787660,lavender:15132410,lavenderblush:16773365,lawngreen:8190976,lemonchiffon:16775885,lightblue:11393254,lightcoral:15761536,lightcyan:14745599,lightgoldenrodyellow:16448210,lightgray:13882323,lightgreen:9498256,lightgrey:13882323,lightpink:16758465,lightsalmon:16752762,lightseagreen:2142890,lightskyblue:8900346,lightslategray:7833753,lightslategrey:7833753,lightsteelblue:11584734,lightyellow:16777184,lime:65280,limegreen:3329330,linen:16445670,magenta:16711935,maroon:8388608,mediumaquamarine:6737322,mediumblue:205,mediumorchid:12211667,mediumpurple:9662683,mediumseagreen:3978097,mediumslateblue:8087790,mediumspringgreen:64154,mediumturquoise:4772300,mediumvioletred:13047173,midnightblue:1644912,mintcream:16121850,mistyrose:16770273,moccasin:16770229,navajowhite:16768685,navy:128,oldlace:16643558,olive:8421376,olivedrab:7048739,orange:16753920,orangered:16729344,orchid:14315734,palegoldenrod:15657130,palegreen:10025880,paleturquoise:11529966,palevioletred:14381203,papayawhip:16773077,peachpuff:16767673,peru:13468991,pink:16761035,plum:14524637,powderblue:11591910,purple:8388736,rebeccapurple:6697881,red:16711680,rosybrown:12357519,royalblue:4286945,saddlebrown:9127187,salmon:16416882,sandybrown:16032864,seagreen:3050327,seashell:16774638,sienna:10506797,silver:12632256,skyblue:8900331,slateblue:6970061,slategray:7372944,slategrey:7372944,snow:16775930,springgreen:65407,steelblue:4620980,tan:13808780,teal:32896,thistle:14204888,tomato:16737095,turquoise:4251856,violet:15631086,wheat:16113331,white:16777215,whitesmoke:16119285,yellow:16776960,yellowgreen:10145074},Xs={h:0,s:0,l:0},Ql={h:0,s:0,l:0};function Nh(i,t,e){return e<0&&(e+=1),e>1&&(e-=1),e<1/6?i+(t-i)*6*e:e<1/2?t:e<2/3?i+(t-i)*6*(2/3-e):i}var re=class{constructor(t,e,n){return this.isColor=!0,this.r=1,this.g=1,this.b=1,this.set(t,e,n)}set(t,e,n){if(e===void 0&&n===void 0){let s=t;s&&s.isColor?this.copy(s):typeof s=="number"?this.setHex(s):typeof s=="string"&&this.setStyle(s)}else this.setRGB(t,e,n);return this}setScalar(t){return this.r=t,this.g=t,this.b=t,this}setHex(t,e=nn){return t=Math.floor(t),this.r=(t>>16&255)/255,this.g=(t>>8&255)/255,this.b=(t&255)/255,Ae.toWorkingColorSpace(this,e),this}setRGB(t,e,n,s=Ae.workingColorSpace){return this.r=t,this.g=e,this.b=n,Ae.toWorkingColorSpace(this,s),this}setHSL(t,e,n,s=Ae.workingColorSpace){if(t=Mu(t,1),e=ye(e,0,1),n=ye(n,0,1),e===0)this.r=this.g=this.b=n;else{let r=n<=.5?n*(1+e):n+e-n*e,o=2*n-r;this.r=Nh(o,r,t+1/3),this.g=Nh(o,r,t),this.b=Nh(o,r,t-1/3)}return Ae.toWorkingColorSpace(this,s),this}setStyle(t,e=nn){function n(r){r!==void 0&&parseFloat(r)<1&&console.warn("THREE.Color: Alpha component of "+t+" will be ignored.")}let s;if(s=/^(\w+)\(([^\)]*)\)/.exec(t)){let r,o=s[1],a=s[2];switch(o){case"rgb":case"rgba":if(r=/^\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(a))return n(r[4]),this.setRGB(Math.min(255,parseInt(r[1],10))/255,Math.min(255,parseInt(r[2],10))/255,Math.min(255,parseInt(r[3],10))/255,e);if(r=/^\s*(\d+)\%\s*,\s*(\d+)\%\s*,\s*(\d+)\%\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(a))return n(r[4]),this.setRGB(Math.min(100,parseInt(r[1],10))/100,Math.min(100,parseInt(r[2],10))/100,Math.min(100,parseInt(r[3],10))/100,e);break;case"hsl":case"hsla":if(r=/^\s*(\d*\.?\d+)\s*,\s*(\d*\.?\d+)\%\s*,\s*(\d*\.?\d+)\%\s*(?:,\s*(\d*\.?\d+)\s*)?$/.exec(a))return n(r[4]),this.setHSL(parseFloat(r[1])/360,parseFloat(r[2])/100,parseFloat(r[3])/100,e);break;default:console.warn("THREE.Color: Unknown color model "+t)}}else if(s=/^\#([A-Fa-f\d]+)$/.exec(t)){let r=s[1],o=r.length;if(o===3)return this.setRGB(parseInt(r.charAt(0),16)/15,parseInt(r.charAt(1),16)/15,parseInt(r.charAt(2),16)/15,e);if(o===6)return this.setHex(parseInt(r,16),e);console.warn("THREE.Color: Invalid hex color "+t)}else if(t&&t.length>0)return this.setColorName(t,e);return this}setColorName(t,e=nn){let n=Zd[t.toLowerCase()];return n!==void 0?this.setHex(n,e):console.warn("THREE.Color: Unknown color "+t),this}clone(){return new this.constructor(this.r,this.g,this.b)}copy(t){return this.r=t.r,this.g=t.g,this.b=t.b,this}copySRGBToLinear(t){return this.r=Ss(t.r),this.g=Ss(t.g),this.b=Ss(t.b),this}copyLinearToSRGB(t){return this.r=To(t.r),this.g=To(t.g),this.b=To(t.b),this}convertSRGBToLinear(){return this.copySRGBToLinear(this),this}convertLinearToSRGB(){return this.copyLinearToSRGB(this),this}getHex(t=nn){return Ae.fromWorkingColorSpace(On.copy(this),t),Math.round(ye(On.r*255,0,255))*65536+Math.round(ye(On.g*255,0,255))*256+Math.round(ye(On.b*255,0,255))}getHexString(t=nn){return("000000"+this.getHex(t).toString(16)).slice(-6)}getHSL(t,e=Ae.workingColorSpace){Ae.fromWorkingColorSpace(On.copy(this),e);let n=On.r,s=On.g,r=On.b,o=Math.max(n,s,r),a=Math.min(n,s,r),l,c,h=(a+o)/2;if(a===o)l=0,c=0;else{let u=o-a;switch(c=h<=.5?u/(o+a):u/(2-o-a),o){case n:l=(s-r)/u+(s<r?6:0);break;case s:l=(r-n)/u+2;break;case r:l=(n-s)/u+4;break}l/=6}return t.h=l,t.s=c,t.l=h,t}getRGB(t,e=Ae.workingColorSpace){return Ae.fromWorkingColorSpace(On.copy(this),e),t.r=On.r,t.g=On.g,t.b=On.b,t}getStyle(t=nn){Ae.fromWorkingColorSpace(On.copy(this),t);let e=On.r,n=On.g,s=On.b;return t!==nn?`color(${t} ${e.toFixed(3)} ${n.toFixed(3)} ${s.toFixed(3)})`:`rgb(${Math.round(e*255)},${Math.round(n*255)},${Math.round(s*255)})`}offsetHSL(t,e,n){return this.getHSL(Xs),this.setHSL(Xs.h+t,Xs.s+e,Xs.l+n)}add(t){return this.r+=t.r,this.g+=t.g,this.b+=t.b,this}addColors(t,e){return this.r=t.r+e.r,this.g=t.g+e.g,this.b=t.b+e.b,this}addScalar(t){return this.r+=t,this.g+=t,this.b+=t,this}sub(t){return this.r=Math.max(0,this.r-t.r),this.g=Math.max(0,this.g-t.g),this.b=Math.max(0,this.b-t.b),this}multiply(t){return this.r*=t.r,this.g*=t.g,this.b*=t.b,this}multiplyScalar(t){return this.r*=t,this.g*=t,this.b*=t,this}lerp(t,e){return this.r+=(t.r-this.r)*e,this.g+=(t.g-this.g)*e,this.b+=(t.b-this.b)*e,this}lerpColors(t,e,n){return this.r=t.r+(e.r-t.r)*n,this.g=t.g+(e.g-t.g)*n,this.b=t.b+(e.b-t.b)*n,this}lerpHSL(t,e){this.getHSL(Xs),t.getHSL(Ql);let n=Ma(Xs.h,Ql.h,e),s=Ma(Xs.s,Ql.s,e),r=Ma(Xs.l,Ql.l,e);return this.setHSL(n,s,r),this}setFromVector3(t){return this.r=t.x,this.g=t.y,this.b=t.z,this}applyMatrix3(t){let e=this.r,n=this.g,s=this.b,r=t.elements;return this.r=r[0]*e+r[3]*n+r[6]*s,this.g=r[1]*e+r[4]*n+r[7]*s,this.b=r[2]*e+r[5]*n+r[8]*s,this}equals(t){return t.r===this.r&&t.g===this.g&&t.b===this.b}fromArray(t,e=0){return this.r=t[e],this.g=t[e+1],this.b=t[e+2],this}toArray(t=[],e=0){return t[e]=this.r,t[e+1]=this.g,t[e+2]=this.b,t}fromBufferAttribute(t,e){return this.r=t.getX(e),this.g=t.getY(e),this.b=t.getZ(e),this}toJSON(){return this.getHex()}*[Symbol.iterator](){yield this.r,yield this.g,yield this.b}},On=new re;re.NAMES=Zd;var o1=0,Js=class extends Es{constructor(){super(),this.isMaterial=!0,Object.defineProperty(this,"id",{value:o1++}),this.uuid=zr(),this.name="",this.type="Material",this.blending=ws,this.side=bs,this.vertexColors=!1,this.opacity=1,this.transparent=!1,this.alphaHash=!1,this.blendSrc=rc,this.blendDst=oc,this.blendEquation=$s,this.blendSrcAlpha=null,this.blendDstAlpha=null,this.blendEquationAlpha=null,this.blendColor=new re(0,0,0),this.blendAlpha=0,this.depthFunc=Rr,this.depthTest=!0,this.depthWrite=!0,this.stencilWriteMask=255,this.stencilFunc=Xh,this.stencilRef=0,this.stencilFuncMask=255,this.stencilFail=Tr,this.stencilZFail=Tr,this.stencilZPass=Tr,this.stencilWrite=!1,this.clippingPlanes=null,this.clipIntersection=!1,this.clipShadows=!1,this.shadowSide=null,this.colorWrite=!0,this.precision=null,this.polygonOffset=!1,this.polygonOffsetFactor=0,this.polygonOffsetUnits=0,this.dithering=!1,this.alphaToCoverage=!1,this.premultipliedAlpha=!1,this.forceSinglePass=!1,this.visible=!0,this.toneMapped=!0,this.userData={},this.version=0,this._alphaTest=0}get alphaTest(){return this._alphaTest}set alphaTest(t){this._alphaTest>0!=t>0&&this.version++,this._alphaTest=t}onBeforeRender(){}onBeforeCompile(){}customProgramCacheKey(){return this.onBeforeCompile.toString()}setValues(t){if(t!==void 0)for(let e in t){let n=t[e];if(n===void 0){console.warn(`THREE.Material: parameter '${e}' has value of undefined.`);continue}let s=this[e];if(s===void 0){console.warn(`THREE.Material: '${e}' is not a property of THREE.${this.type}.`);continue}s&&s.isColor?s.set(n):s&&s.isVector3&&n&&n.isVector3?s.copy(n):this[e]=n}}toJSON(t){let e=t===void 0||typeof t=="string";e&&(t={textures:{},images:{}});let n={metadata:{version:4.6,type:"Material",generator:"Material.toJSON"}};n.uuid=this.uuid,n.type=this.type,this.name!==""&&(n.name=this.name),this.color&&this.color.isColor&&(n.color=this.color.getHex()),this.roughness!==void 0&&(n.roughness=this.roughness),this.metalness!==void 0&&(n.metalness=this.metalness),this.sheen!==void 0&&(n.sheen=this.sheen),this.sheenColor&&this.sheenColor.isColor&&(n.sheenColor=this.sheenColor.getHex()),this.sheenRoughness!==void 0&&(n.sheenRoughness=this.sheenRoughness),this.emissive&&this.emissive.isColor&&(n.emissive=this.emissive.getHex()),this.emissiveIntensity!==void 0&&this.emissiveIntensity!==1&&(n.emissiveIntensity=this.emissiveIntensity),this.specular&&this.specular.isColor&&(n.specular=this.specular.getHex()),this.specularIntensity!==void 0&&(n.specularIntensity=this.specularIntensity),this.specularColor&&this.specularColor.isColor&&(n.specularColor=this.specularColor.getHex()),this.shininess!==void 0&&(n.shininess=this.shininess),this.clearcoat!==void 0&&(n.clearcoat=this.clearcoat),this.clearcoatRoughness!==void 0&&(n.clearcoatRoughness=this.clearcoatRoughness),this.clearcoatMap&&this.clearcoatMap.isTexture&&(n.clearcoatMap=this.clearcoatMap.toJSON(t).uuid),this.clearcoatRoughnessMap&&this.clearcoatRoughnessMap.isTexture&&(n.clearcoatRoughnessMap=this.clearcoatRoughnessMap.toJSON(t).uuid),this.clearcoatNormalMap&&this.clearcoatNormalMap.isTexture&&(n.clearcoatNormalMap=this.clearcoatNormalMap.toJSON(t).uuid,n.clearcoatNormalScale=this.clearcoatNormalScale.toArray()),this.dispersion!==void 0&&(n.dispersion=this.dispersion),this.iridescence!==void 0&&(n.iridescence=this.iridescence),this.iridescenceIOR!==void 0&&(n.iridescenceIOR=this.iridescenceIOR),this.iridescenceThicknessRange!==void 0&&(n.iridescenceThicknessRange=this.iridescenceThicknessRange),this.iridescenceMap&&this.iridescenceMap.isTexture&&(n.iridescenceMap=this.iridescenceMap.toJSON(t).uuid),this.iridescenceThicknessMap&&this.iridescenceThicknessMap.isTexture&&(n.iridescenceThicknessMap=this.iridescenceThicknessMap.toJSON(t).uuid),this.anisotropy!==void 0&&(n.anisotropy=this.anisotropy),this.anisotropyRotation!==void 0&&(n.anisotropyRotation=this.anisotropyRotation),this.anisotropyMap&&this.anisotropyMap.isTexture&&(n.anisotropyMap=this.anisotropyMap.toJSON(t).uuid),this.map&&this.map.isTexture&&(n.map=this.map.toJSON(t).uuid),this.matcap&&this.matcap.isTexture&&(n.matcap=this.matcap.toJSON(t).uuid),this.alphaMap&&this.alphaMap.isTexture&&(n.alphaMap=this.alphaMap.toJSON(t).uuid),this.lightMap&&this.lightMap.isTexture&&(n.lightMap=this.lightMap.toJSON(t).uuid,n.lightMapIntensity=this.lightMapIntensity),this.aoMap&&this.aoMap.isTexture&&(n.aoMap=this.aoMap.toJSON(t).uuid,n.aoMapIntensity=this.aoMapIntensity),this.bumpMap&&this.bumpMap.isTexture&&(n.bumpMap=this.bumpMap.toJSON(t).uuid,n.bumpScale=this.bumpScale),this.normalMap&&this.normalMap.isTexture&&(n.normalMap=this.normalMap.toJSON(t).uuid,n.normalMapType=this.normalMapType,n.normalScale=this.normalScale.toArray()),this.displacementMap&&this.displacementMap.isTexture&&(n.displacementMap=this.displacementMap.toJSON(t).uuid,n.displacementScale=this.displacementScale,n.displacementBias=this.displacementBias),this.roughnessMap&&this.roughnessMap.isTexture&&(n.roughnessMap=this.roughnessMap.toJSON(t).uuid),this.metalnessMap&&this.metalnessMap.isTexture&&(n.metalnessMap=this.metalnessMap.toJSON(t).uuid),this.emissiveMap&&this.emissiveMap.isTexture&&(n.emissiveMap=this.emissiveMap.toJSON(t).uuid),this.specularMap&&this.specularMap.isTexture&&(n.specularMap=this.specularMap.toJSON(t).uuid),this.specularIntensityMap&&this.specularIntensityMap.isTexture&&(n.specularIntensityMap=this.specularIntensityMap.toJSON(t).uuid),this.specularColorMap&&this.specularColorMap.isTexture&&(n.specularColorMap=this.specularColorMap.toJSON(t).uuid),this.envMap&&this.envMap.isTexture&&(n.envMap=this.envMap.toJSON(t).uuid,this.combine!==void 0&&(n.combine=this.combine)),this.envMapRotation!==void 0&&(n.envMapRotation=this.envMapRotation.toArray()),this.envMapIntensity!==void 0&&(n.envMapIntensity=this.envMapIntensity),this.reflectivity!==void 0&&(n.reflectivity=this.reflectivity),this.refractionRatio!==void 0&&(n.refractionRatio=this.refractionRatio),this.gradientMap&&this.gradientMap.isTexture&&(n.gradientMap=this.gradientMap.toJSON(t).uuid),this.transmission!==void 0&&(n.transmission=this.transmission),this.transmissionMap&&this.transmissionMap.isTexture&&(n.transmissionMap=this.transmissionMap.toJSON(t).uuid),this.thickness!==void 0&&(n.thickness=this.thickness),this.thicknessMap&&this.thicknessMap.isTexture&&(n.thicknessMap=this.thicknessMap.toJSON(t).uuid),this.attenuationDistance!==void 0&&this.attenuationDistance!==1/0&&(n.attenuationDistance=this.attenuationDistance),this.attenuationColor!==void 0&&(n.attenuationColor=this.attenuationColor.getHex()),this.size!==void 0&&(n.size=this.size),this.shadowSide!==null&&(n.shadowSide=this.shadowSide),this.sizeAttenuation!==void 0&&(n.sizeAttenuation=this.sizeAttenuation),this.blending!==ws&&(n.blending=this.blending),this.side!==bs&&(n.side=this.side),this.vertexColors===!0&&(n.vertexColors=!0),this.opacity<1&&(n.opacity=this.opacity),this.transparent===!0&&(n.transparent=!0),this.blendSrc!==rc&&(n.blendSrc=this.blendSrc),this.blendDst!==oc&&(n.blendDst=this.blendDst),this.blendEquation!==$s&&(n.blendEquation=this.blendEquation),this.blendSrcAlpha!==null&&(n.blendSrcAlpha=this.blendSrcAlpha),this.blendDstAlpha!==null&&(n.blendDstAlpha=this.blendDstAlpha),this.blendEquationAlpha!==null&&(n.blendEquationAlpha=this.blendEquationAlpha),this.blendColor&&this.blendColor.isColor&&(n.blendColor=this.blendColor.getHex()),this.blendAlpha!==0&&(n.blendAlpha=this.blendAlpha),this.depthFunc!==Rr&&(n.depthFunc=this.depthFunc),this.depthTest===!1&&(n.depthTest=this.depthTest),this.depthWrite===!1&&(n.depthWrite=this.depthWrite),this.colorWrite===!1&&(n.colorWrite=this.colorWrite),this.stencilWriteMask!==255&&(n.stencilWriteMask=this.stencilWriteMask),this.stencilFunc!==Xh&&(n.stencilFunc=this.stencilFunc),this.stencilRef!==0&&(n.stencilRef=this.stencilRef),this.stencilFuncMask!==255&&(n.stencilFuncMask=this.stencilFuncMask),this.stencilFail!==Tr&&(n.stencilFail=this.stencilFail),this.stencilZFail!==Tr&&(n.stencilZFail=this.stencilZFail),this.stencilZPass!==Tr&&(n.stencilZPass=this.stencilZPass),this.stencilWrite===!0&&(n.stencilWrite=this.stencilWrite),this.rotation!==void 0&&this.rotation!==0&&(n.rotation=this.rotation),this.polygonOffset===!0&&(n.polygonOffset=!0),this.polygonOffsetFactor!==0&&(n.polygonOffsetFactor=this.polygonOffsetFactor),this.polygonOffsetUnits!==0&&(n.polygonOffsetUnits=this.polygonOffsetUnits),this.linewidth!==void 0&&this.linewidth!==1&&(n.linewidth=this.linewidth),this.dashSize!==void 0&&(n.dashSize=this.dashSize),this.gapSize!==void 0&&(n.gapSize=this.gapSize),this.scale!==void 0&&(n.scale=this.scale),this.dithering===!0&&(n.dithering=!0),this.alphaTest>0&&(n.alphaTest=this.alphaTest),this.alphaHash===!0&&(n.alphaHash=!0),this.alphaToCoverage===!0&&(n.alphaToCoverage=!0),this.premultipliedAlpha===!0&&(n.premultipliedAlpha=!0),this.forceSinglePass===!0&&(n.forceSinglePass=!0),this.wireframe===!0&&(n.wireframe=!0),this.wireframeLinewidth>1&&(n.wireframeLinewidth=this.wireframeLinewidth),this.wireframeLinecap!=="round"&&(n.wireframeLinecap=this.wireframeLinecap),this.wireframeLinejoin!=="round"&&(n.wireframeLinejoin=this.wireframeLinejoin),this.flatShading===!0&&(n.flatShading=!0),this.visible===!1&&(n.visible=!1),this.toneMapped===!1&&(n.toneMapped=!1),this.fog===!1&&(n.fog=!1),Object.keys(this.userData).length>0&&(n.userData=this.userData);function s(r){let o=[];for(let a in r){let l=r[a];delete l.metadata,o.push(l)}return o}if(e){let r=s(t.textures),o=s(t.images);r.length>0&&(n.textures=r),o.length>0&&(n.images=o)}return n}clone(){return new this.constructor().copy(this)}copy(t){this.name=t.name,this.blending=t.blending,this.side=t.side,this.vertexColors=t.vertexColors,this.opacity=t.opacity,this.transparent=t.transparent,this.blendSrc=t.blendSrc,this.blendDst=t.blendDst,this.blendEquation=t.blendEquation,this.blendSrcAlpha=t.blendSrcAlpha,this.blendDstAlpha=t.blendDstAlpha,this.blendEquationAlpha=t.blendEquationAlpha,this.blendColor.copy(t.blendColor),this.blendAlpha=t.blendAlpha,this.depthFunc=t.depthFunc,this.depthTest=t.depthTest,this.depthWrite=t.depthWrite,this.stencilWriteMask=t.stencilWriteMask,this.stencilFunc=t.stencilFunc,this.stencilRef=t.stencilRef,this.stencilFuncMask=t.stencilFuncMask,this.stencilFail=t.stencilFail,this.stencilZFail=t.stencilZFail,this.stencilZPass=t.stencilZPass,this.stencilWrite=t.stencilWrite;let e=t.clippingPlanes,n=null;if(e!==null){let s=e.length;n=new Array(s);for(let r=0;r!==s;++r)n[r]=e[r].clone()}return this.clippingPlanes=n,this.clipIntersection=t.clipIntersection,this.clipShadows=t.clipShadows,this.shadowSide=t.shadowSide,this.colorWrite=t.colorWrite,this.precision=t.precision,this.polygonOffset=t.polygonOffset,this.polygonOffsetFactor=t.polygonOffsetFactor,this.polygonOffsetUnits=t.polygonOffsetUnits,this.dithering=t.dithering,this.alphaTest=t.alphaTest,this.alphaHash=t.alphaHash,this.alphaToCoverage=t.alphaToCoverage,this.premultipliedAlpha=t.premultipliedAlpha,this.forceSinglePass=t.forceSinglePass,this.visible=t.visible,this.toneMapped=t.toneMapped,this.userData=JSON.parse(JSON.stringify(t.userData)),this}dispose(){this.dispatchEvent({type:"dispose"})}set needsUpdate(t){t===!0&&this.version++}onBuild(){console.warn("Material: onBuild() has been removed.")}},on=class extends Js{constructor(t){super(),this.isMeshBasicMaterial=!0,this.type="MeshBasicMaterial",this.color=new re(16777215),this.map=null,this.lightMap=null,this.lightMapIntensity=1,this.aoMap=null,this.aoMapIntensity=1,this.specularMap=null,this.alphaMap=null,this.envMap=null,this.envMapRotation=new Kn,this.combine=au,this.reflectivity=1,this.refractionRatio=.98,this.wireframe=!1,this.wireframeLinewidth=1,this.wireframeLinecap="round",this.wireframeLinejoin="round",this.fog=!0,this.setValues(t)}copy(t){return super.copy(t),this.color.copy(t.color),this.map=t.map,this.lightMap=t.lightMap,this.lightMapIntensity=t.lightMapIntensity,this.aoMap=t.aoMap,this.aoMapIntensity=t.aoMapIntensity,this.specularMap=t.specularMap,this.alphaMap=t.alphaMap,this.envMap=t.envMap,this.envMapRotation.copy(t.envMapRotation),this.combine=t.combine,this.reflectivity=t.reflectivity,this.refractionRatio=t.refractionRatio,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.wireframeLinecap=t.wireframeLinecap,this.wireframeLinejoin=t.wireframeLinejoin,this.fog=t.fog,this}};var cn=new Q,Gl=new _t,a1=0,rn=class{constructor(t,e,n=!1){if(Array.isArray(t))throw new TypeError("THREE.BufferAttribute: array should be a Typed Array.");this.isBufferAttribute=!0,Object.defineProperty(this,"id",{value:a1++}),this.name="",this.array=t,this.itemSize=e,this.count=t!==void 0?t.length/e:0,this.normalized=n,this.usage=qh,this.updateRanges=[],this.gpuType=Hi,this.version=0}onUploadCallback(){}set needsUpdate(t){t===!0&&this.version++}setUsage(t){return this.usage=t,this}addUpdateRange(t,e){this.updateRanges.push({start:t,count:e})}clearUpdateRanges(){this.updateRanges.length=0}copy(t){return this.name=t.name,this.array=new t.array.constructor(t.array),this.itemSize=t.itemSize,this.count=t.count,this.normalized=t.normalized,this.usage=t.usage,this.gpuType=t.gpuType,this}copyAt(t,e,n){t*=this.itemSize,n*=e.itemSize;for(let s=0,r=this.itemSize;s<r;s++)this.array[t+s]=e.array[n+s];return this}copyArray(t){return this.array.set(t),this}applyMatrix3(t){if(this.itemSize===2)for(let e=0,n=this.count;e<n;e++)Gl.fromBufferAttribute(this,e),Gl.applyMatrix3(t),this.setXY(e,Gl.x,Gl.y);else if(this.itemSize===3)for(let e=0,n=this.count;e<n;e++)cn.fromBufferAttribute(this,e),cn.applyMatrix3(t),this.setXYZ(e,cn.x,cn.y,cn.z);return this}applyMatrix4(t){for(let e=0,n=this.count;e<n;e++)cn.fromBufferAttribute(this,e),cn.applyMatrix4(t),this.setXYZ(e,cn.x,cn.y,cn.z);return this}applyNormalMatrix(t){for(let e=0,n=this.count;e<n;e++)cn.fromBufferAttribute(this,e),cn.applyNormalMatrix(t),this.setXYZ(e,cn.x,cn.y,cn.z);return this}transformDirection(t){for(let e=0,n=this.count;e<n;e++)cn.fromBufferAttribute(this,e),cn.transformDirection(t),this.setXYZ(e,cn.x,cn.y,cn.z);return this}set(t,e=0){return this.array.set(t,e),this}getComponent(t,e){let n=this.array[t*this.itemSize+e];return this.normalized&&(n=wo(n,this.array)),n}setComponent(t,e,n){return this.normalized&&(n=zn(n,this.array)),this.array[t*this.itemSize+e]=n,this}getX(t){let e=this.array[t*this.itemSize];return this.normalized&&(e=wo(e,this.array)),e}setX(t,e){return this.normalized&&(e=zn(e,this.array)),this.array[t*this.itemSize]=e,this}getY(t){let e=this.array[t*this.itemSize+1];return this.normalized&&(e=wo(e,this.array)),e}setY(t,e){return this.normalized&&(e=zn(e,this.array)),this.array[t*this.itemSize+1]=e,this}getZ(t){let e=this.array[t*this.itemSize+2];return this.normalized&&(e=wo(e,this.array)),e}setZ(t,e){return this.normalized&&(e=zn(e,this.array)),this.array[t*this.itemSize+2]=e,this}getW(t){let e=this.array[t*this.itemSize+3];return this.normalized&&(e=wo(e,this.array)),e}setW(t,e){return this.normalized&&(e=zn(e,this.array)),this.array[t*this.itemSize+3]=e,this}setXY(t,e,n){return t*=this.itemSize,this.normalized&&(e=zn(e,this.array),n=zn(n,this.array)),this.array[t+0]=e,this.array[t+1]=n,this}setXYZ(t,e,n,s){return t*=this.itemSize,this.normalized&&(e=zn(e,this.array),n=zn(n,this.array),s=zn(s,this.array)),this.array[t+0]=e,this.array[t+1]=n,this.array[t+2]=s,this}setXYZW(t,e,n,s,r){return t*=this.itemSize,this.normalized&&(e=zn(e,this.array),n=zn(n,this.array),s=zn(s,this.array),r=zn(r,this.array)),this.array[t+0]=e,this.array[t+1]=n,this.array[t+2]=s,this.array[t+3]=r,this}onUpload(t){return this.onUploadCallback=t,this}clone(){return new this.constructor(this.array,this.itemSize).copy(this)}toJSON(){let t={itemSize:this.itemSize,type:this.array.constructor.name,array:Array.from(this.array),normalized:this.normalized};return this.name!==""&&(t.name=this.name),this.usage!==qh&&(t.usage=this.usage),t}};var Ia=class extends rn{constructor(t,e,n){super(new Uint16Array(t),e,n)}};var Pa=class extends rn{constructor(t,e,n){super(new Uint32Array(t),e,n)}};var Ne=class extends rn{constructor(t,e,n){super(new Float32Array(t),e,n)}},l1=0,_i=new Oe,Uh=new hn,xo=new Q,ci=new ts,ga=new ts,bn=new Q,tn=class i extends Es{constructor(){super(),this.isBufferGeometry=!0,Object.defineProperty(this,"id",{value:l1++}),this.uuid=zr(),this.name="",this.type="BufferGeometry",this.index=null,this.indirect=null,this.attributes={},this.morphAttributes={},this.morphTargetsRelative=!1,this.groups=[],this.boundingBox=null,this.boundingSphere=null,this.drawRange={start:0,count:1/0},this.userData={}}getIndex(){return this.index}setIndex(t){return Array.isArray(t)?this.index=new(bu(t)?Pa:Ia)(t,1):this.index=t,this}setIndirect(t){return this.indirect=t,this}getIndirect(){return this.indirect}getAttribute(t){return this.attributes[t]}setAttribute(t,e){return this.attributes[t]=e,this}deleteAttribute(t){return delete this.attributes[t],this}hasAttribute(t){return this.attributes[t]!==void 0}addGroup(t,e,n=0){this.groups.push({start:t,count:e,materialIndex:n})}clearGroups(){this.groups=[]}setDrawRange(t,e){this.drawRange.start=t,this.drawRange.count=e}applyMatrix4(t){let e=this.attributes.position;e!==void 0&&(e.applyMatrix4(t),e.needsUpdate=!0);let n=this.attributes.normal;if(n!==void 0){let r=new ie().getNormalMatrix(t);n.applyNormalMatrix(r),n.needsUpdate=!0}let s=this.attributes.tangent;return s!==void 0&&(s.transformDirection(t),s.needsUpdate=!0),this.boundingBox!==null&&this.computeBoundingBox(),this.boundingSphere!==null&&this.computeBoundingSphere(),this}applyQuaternion(t){return _i.makeRotationFromQuaternion(t),this.applyMatrix4(_i),this}rotateX(t){return _i.makeRotationX(t),this.applyMatrix4(_i),this}rotateY(t){return _i.makeRotationY(t),this.applyMatrix4(_i),this}rotateZ(t){return _i.makeRotationZ(t),this.applyMatrix4(_i),this}translate(t,e,n){return _i.makeTranslation(t,e,n),this.applyMatrix4(_i),this}scale(t,e,n){return _i.makeScale(t,e,n),this.applyMatrix4(_i),this}lookAt(t){return Uh.lookAt(t),Uh.updateMatrix(),this.applyMatrix4(Uh.matrix),this}center(){return this.computeBoundingBox(),this.boundingBox.getCenter(xo).negate(),this.translate(xo.x,xo.y,xo.z),this}setFromPoints(t){let e=this.getAttribute("position");if(e===void 0){let n=[];for(let s=0,r=t.length;s<r;s++){let o=t[s];n.push(o.x,o.y,o.z||0)}this.setAttribute("position",new Ne(n,3))}else{let n=Math.min(t.length,e.count);for(let s=0;s<n;s++){let r=t[s];e.setXYZ(s,r.x,r.y,r.z||0)}t.length>e.count&&console.warn("THREE.BufferGeometry: Buffer size too small for points data. Use .dispose() and create a new geometry."),e.needsUpdate=!0}return this}computeBoundingBox(){this.boundingBox===null&&(this.boundingBox=new ts);let t=this.attributes.position,e=this.morphAttributes.position;if(t&&t.isGLBufferAttribute){console.error("THREE.BufferGeometry.computeBoundingBox(): GLBufferAttribute requires a manual bounding box.",this),this.boundingBox.set(new Q(-1/0,-1/0,-1/0),new Q(1/0,1/0,1/0));return}if(t!==void 0){if(this.boundingBox.setFromBufferAttribute(t),e)for(let n=0,s=e.length;n<s;n++){let r=e[n];ci.setFromBufferAttribute(r),this.morphTargetsRelative?(bn.addVectors(this.boundingBox.min,ci.min),this.boundingBox.expandByPoint(bn),bn.addVectors(this.boundingBox.max,ci.max),this.boundingBox.expandByPoint(bn)):(this.boundingBox.expandByPoint(ci.min),this.boundingBox.expandByPoint(ci.max))}}else this.boundingBox.makeEmpty();(isNaN(this.boundingBox.min.x)||isNaN(this.boundingBox.min.y)||isNaN(this.boundingBox.min.z))&&console.error('THREE.BufferGeometry.computeBoundingBox(): Computed min/max have NaN values. The "position" attribute is likely to have NaN values.',this)}computeBoundingSphere(){this.boundingSphere===null&&(this.boundingSphere=new Ks);let t=this.attributes.position,e=this.morphAttributes.position;if(t&&t.isGLBufferAttribute){console.error("THREE.BufferGeometry.computeBoundingSphere(): GLBufferAttribute requires a manual bounding sphere.",this),this.boundingSphere.set(new Q,1/0);return}if(t){let n=this.boundingSphere.center;if(ci.setFromBufferAttribute(t),e)for(let r=0,o=e.length;r<o;r++){let a=e[r];ga.setFromBufferAttribute(a),this.morphTargetsRelative?(bn.addVectors(ci.min,ga.min),ci.expandByPoint(bn),bn.addVectors(ci.max,ga.max),ci.expandByPoint(bn)):(ci.expandByPoint(ga.min),ci.expandByPoint(ga.max))}ci.getCenter(n);let s=0;for(let r=0,o=t.count;r<o;r++)bn.fromBufferAttribute(t,r),s=Math.max(s,n.distanceToSquared(bn));if(e)for(let r=0,o=e.length;r<o;r++){let a=e[r],l=this.morphTargetsRelative;for(let c=0,h=a.count;c<h;c++)bn.fromBufferAttribute(a,c),l&&(xo.fromBufferAttribute(t,c),bn.add(xo)),s=Math.max(s,n.distanceToSquared(bn))}this.boundingSphere.radius=Math.sqrt(s),isNaN(this.boundingSphere.radius)&&console.error('THREE.BufferGeometry.computeBoundingSphere(): Computed radius is NaN. The "position" attribute is likely to have NaN values.',this)}}computeTangents(){let t=this.index,e=this.attributes;if(t===null||e.position===void 0||e.normal===void 0||e.uv===void 0){console.error("THREE.BufferGeometry: .computeTangents() failed. Missing required attributes (index, position, normal or uv)");return}let n=e.position,s=e.normal,r=e.uv;this.hasAttribute("tangent")===!1&&this.setAttribute("tangent",new rn(new Float32Array(4*n.count),4));let o=this.getAttribute("tangent"),a=[],l=[];for(let P=0;P<n.count;P++)a[P]=new Q,l[P]=new Q;let c=new Q,h=new Q,u=new Q,f=new _t,p=new _t,g=new _t,_=new Q,m=new Q;function d(P,y,x){c.fromBufferAttribute(n,P),h.fromBufferAttribute(n,y),u.fromBufferAttribute(n,x),f.fromBufferAttribute(r,P),p.fromBufferAttribute(r,y),g.fromBufferAttribute(r,x),h.sub(c),u.sub(c),p.sub(f),g.sub(f);let N=1/(p.x*g.y-g.x*p.y);isFinite(N)&&(_.copy(h).multiplyScalar(g.y).addScaledVector(u,-p.y).multiplyScalar(N),m.copy(u).multiplyScalar(p.x).addScaledVector(h,-g.x).multiplyScalar(N),a[P].add(_),a[y].add(_),a[x].add(_),l[P].add(m),l[y].add(m),l[x].add(m))}let A=this.groups;A.length===0&&(A=[{start:0,count:t.count}]);for(let P=0,y=A.length;P<y;++P){let x=A[P],N=x.start,z=x.count;for(let Z=N,$=N+z;Z<$;Z+=3)d(t.getX(Z+0),t.getX(Z+1),t.getX(Z+2))}let v=new Q,M=new Q,R=new Q,T=new Q;function w(P){R.fromBufferAttribute(s,P),T.copy(R);let y=a[P];v.copy(y),v.sub(R.multiplyScalar(R.dot(y))).normalize(),M.crossVectors(T,y);let N=M.dot(l[P])<0?-1:1;o.setXYZW(P,v.x,v.y,v.z,N)}for(let P=0,y=A.length;P<y;++P){let x=A[P],N=x.start,z=x.count;for(let Z=N,$=N+z;Z<$;Z+=3)w(t.getX(Z+0)),w(t.getX(Z+1)),w(t.getX(Z+2))}}computeVertexNormals(){let t=this.index,e=this.getAttribute("position");if(e!==void 0){let n=this.getAttribute("normal");if(n===void 0)n=new rn(new Float32Array(e.count*3),3),this.setAttribute("normal",n);else for(let f=0,p=n.count;f<p;f++)n.setXYZ(f,0,0,0);let s=new Q,r=new Q,o=new Q,a=new Q,l=new Q,c=new Q,h=new Q,u=new Q;if(t)for(let f=0,p=t.count;f<p;f+=3){let g=t.getX(f+0),_=t.getX(f+1),m=t.getX(f+2);s.fromBufferAttribute(e,g),r.fromBufferAttribute(e,_),o.fromBufferAttribute(e,m),h.subVectors(o,r),u.subVectors(s,r),h.cross(u),a.fromBufferAttribute(n,g),l.fromBufferAttribute(n,_),c.fromBufferAttribute(n,m),a.add(h),l.add(h),c.add(h),n.setXYZ(g,a.x,a.y,a.z),n.setXYZ(_,l.x,l.y,l.z),n.setXYZ(m,c.x,c.y,c.z)}else for(let f=0,p=e.count;f<p;f+=3)s.fromBufferAttribute(e,f+0),r.fromBufferAttribute(e,f+1),o.fromBufferAttribute(e,f+2),h.subVectors(o,r),u.subVectors(s,r),h.cross(u),n.setXYZ(f+0,h.x,h.y,h.z),n.setXYZ(f+1,h.x,h.y,h.z),n.setXYZ(f+2,h.x,h.y,h.z);this.normalizeNormals(),n.needsUpdate=!0}}normalizeNormals(){let t=this.attributes.normal;for(let e=0,n=t.count;e<n;e++)bn.fromBufferAttribute(t,e),bn.normalize(),t.setXYZ(e,bn.x,bn.y,bn.z)}toNonIndexed(){function t(a,l){let c=a.array,h=a.itemSize,u=a.normalized,f=new c.constructor(l.length*h),p=0,g=0;for(let _=0,m=l.length;_<m;_++){a.isInterleavedBufferAttribute?p=l[_]*a.data.stride+a.offset:p=l[_]*h;for(let d=0;d<h;d++)f[g++]=c[p++]}return new rn(f,h,u)}if(this.index===null)return console.warn("THREE.BufferGeometry.toNonIndexed(): BufferGeometry is already non-indexed."),this;let e=new i,n=this.index.array,s=this.attributes;for(let a in s){let l=s[a],c=t(l,n);e.setAttribute(a,c)}let r=this.morphAttributes;for(let a in r){let l=[],c=r[a];for(let h=0,u=c.length;h<u;h++){let f=c[h],p=t(f,n);l.push(p)}e.morphAttributes[a]=l}e.morphTargetsRelative=this.morphTargetsRelative;let o=this.groups;for(let a=0,l=o.length;a<l;a++){let c=o[a];e.addGroup(c.start,c.count,c.materialIndex)}return e}toJSON(){let t={metadata:{version:4.6,type:"BufferGeometry",generator:"BufferGeometry.toJSON"}};if(t.uuid=this.uuid,t.type=this.type,this.name!==""&&(t.name=this.name),Object.keys(this.userData).length>0&&(t.userData=this.userData),this.parameters!==void 0){let l=this.parameters;for(let c in l)l[c]!==void 0&&(t[c]=l[c]);return t}t.data={attributes:{}};let e=this.index;e!==null&&(t.data.index={type:e.array.constructor.name,array:Array.prototype.slice.call(e.array)});let n=this.attributes;for(let l in n){let c=n[l];t.data.attributes[l]=c.toJSON(t.data)}let s={},r=!1;for(let l in this.morphAttributes){let c=this.morphAttributes[l],h=[];for(let u=0,f=c.length;u<f;u++){let p=c[u];h.push(p.toJSON(t.data))}h.length>0&&(s[l]=h,r=!0)}r&&(t.data.morphAttributes=s,t.data.morphTargetsRelative=this.morphTargetsRelative);let o=this.groups;o.length>0&&(t.data.groups=JSON.parse(JSON.stringify(o)));let a=this.boundingSphere;return a!==null&&(t.data.boundingSphere={center:a.center.toArray(),radius:a.radius}),t}clone(){return new this.constructor().copy(this)}copy(t){this.index=null,this.attributes={},this.morphAttributes={},this.groups=[],this.boundingBox=null,this.boundingSphere=null;let e={};this.name=t.name;let n=t.index;n!==null&&this.setIndex(n.clone(e));let s=t.attributes;for(let c in s){let h=s[c];this.setAttribute(c,h.clone(e))}let r=t.morphAttributes;for(let c in r){let h=[],u=r[c];for(let f=0,p=u.length;f<p;f++)h.push(u[f].clone(e));this.morphAttributes[c]=h}this.morphTargetsRelative=t.morphTargetsRelative;let o=t.groups;for(let c=0,h=o.length;c<h;c++){let u=o[c];this.addGroup(u.start,u.count,u.materialIndex)}let a=t.boundingBox;a!==null&&(this.boundingBox=a.clone());let l=t.boundingSphere;return l!==null&&(this.boundingSphere=l.clone()),this.drawRange.start=t.drawRange.start,this.drawRange.count=t.drawRange.count,this.userData=t.userData,this}dispose(){this.dispatchEvent({type:"dispose"})}},zf=new Oe,wr=new Ca,Wl=new Ks,Vf=new Q,Xl=new Q,ql=new Q,Yl=new Q,Fh=new Q,Zl=new Q,Qf=new Q,$l=new Q,Yt=class extends hn{constructor(t=new tn,e=new on){super(),this.isMesh=!0,this.type="Mesh",this.geometry=t,this.material=e,this.morphTargetDictionary=void 0,this.morphTargetInfluences=void 0,this.updateMorphTargets()}copy(t,e){return super.copy(t,e),t.morphTargetInfluences!==void 0&&(this.morphTargetInfluences=t.morphTargetInfluences.slice()),t.morphTargetDictionary!==void 0&&(this.morphTargetDictionary=Object.assign({},t.morphTargetDictionary)),this.material=Array.isArray(t.material)?t.material.slice():t.material,this.geometry=t.geometry,this}updateMorphTargets(){let e=this.geometry.morphAttributes,n=Object.keys(e);if(n.length>0){let s=e[n[0]];if(s!==void 0){this.morphTargetInfluences=[],this.morphTargetDictionary={};for(let r=0,o=s.length;r<o;r++){let a=s[r].name||String(r);this.morphTargetInfluences.push(0),this.morphTargetDictionary[a]=r}}}}getVertexPosition(t,e){let n=this.geometry,s=n.attributes.position,r=n.morphAttributes.position,o=n.morphTargetsRelative;e.fromBufferAttribute(s,t);let a=this.morphTargetInfluences;if(r&&a){Zl.set(0,0,0);for(let l=0,c=r.length;l<c;l++){let h=a[l],u=r[l];h!==0&&(Fh.fromBufferAttribute(u,t),o?Zl.addScaledVector(Fh,h):Zl.addScaledVector(Fh.sub(e),h))}e.add(Zl)}return e}raycast(t,e){let n=this.geometry,s=this.material,r=this.matrixWorld;s!==void 0&&(n.boundingSphere===null&&n.computeBoundingSphere(),Wl.copy(n.boundingSphere),Wl.applyMatrix4(r),wr.copy(t.ray).recast(t.near),!(Wl.containsPoint(wr.origin)===!1&&(wr.intersectSphere(Wl,Vf)===null||wr.origin.distanceToSquared(Vf)>(t.far-t.near)**2))&&(zf.copy(r).invert(),wr.copy(t.ray).applyMatrix4(zf),!(n.boundingBox!==null&&wr.intersectsBox(n.boundingBox)===!1)&&this._computeIntersections(t,e,wr)))}_computeIntersections(t,e,n){let s,r=this.geometry,o=this.material,a=r.index,l=r.attributes.position,c=r.attributes.uv,h=r.attributes.uv1,u=r.attributes.normal,f=r.groups,p=r.drawRange;if(a!==null)if(Array.isArray(o))for(let g=0,_=f.length;g<_;g++){let m=f[g],d=o[m.materialIndex],A=Math.max(m.start,p.start),v=Math.min(a.count,Math.min(m.start+m.count,p.start+p.count));for(let M=A,R=v;M<R;M+=3){let T=a.getX(M),w=a.getX(M+1),P=a.getX(M+2);s=Kl(this,d,t,n,c,h,u,T,w,P),s&&(s.faceIndex=Math.floor(M/3),s.face.materialIndex=m.materialIndex,e.push(s))}}else{let g=Math.max(0,p.start),_=Math.min(a.count,p.start+p.count);for(let m=g,d=_;m<d;m+=3){let A=a.getX(m),v=a.getX(m+1),M=a.getX(m+2);s=Kl(this,o,t,n,c,h,u,A,v,M),s&&(s.faceIndex=Math.floor(m/3),e.push(s))}}else if(l!==void 0)if(Array.isArray(o))for(let g=0,_=f.length;g<_;g++){let m=f[g],d=o[m.materialIndex],A=Math.max(m.start,p.start),v=Math.min(l.count,Math.min(m.start+m.count,p.start+p.count));for(let M=A,R=v;M<R;M+=3){let T=M,w=M+1,P=M+2;s=Kl(this,d,t,n,c,h,u,T,w,P),s&&(s.faceIndex=Math.floor(M/3),s.face.materialIndex=m.materialIndex,e.push(s))}}else{let g=Math.max(0,p.start),_=Math.min(l.count,p.start+p.count);for(let m=g,d=_;m<d;m+=3){let A=m,v=m+1,M=m+2;s=Kl(this,o,t,n,c,h,u,A,v,M),s&&(s.faceIndex=Math.floor(m/3),e.push(s))}}}};function c1(i,t,e,n,s,r,o,a){let l;if(t.side===Pn?l=n.intersectTriangle(o,r,s,!0,a):l=n.intersectTriangle(s,r,o,t.side===bs,a),l===null)return null;$l.copy(a),$l.applyMatrix4(i.matrixWorld);let c=e.ray.origin.distanceTo($l);return c<e.near||c>e.far?null:{distance:c,point:$l.clone(),object:i}}function Kl(i,t,e,n,s,r,o,a,l,c){i.getVertexPosition(a,Xl),i.getVertexPosition(l,ql),i.getVertexPosition(c,Yl);let h=c1(i,t,e,n,Xl,ql,Yl,Qf);if(h){let u=new Q;Ys.getBarycoord(Qf,Xl,ql,Yl,u),s&&(h.uv=Ys.getInterpolatedAttribute(s,a,l,c,u,new _t)),r&&(h.uv1=Ys.getInterpolatedAttribute(r,a,l,c,u,new _t)),o&&(h.normal=Ys.getInterpolatedAttribute(o,a,l,c,u,new Q),h.normal.dot(n.direction)>0&&h.normal.multiplyScalar(-1));let f={a,b:l,c,normal:new Q,materialIndex:0};Ys.getNormal(Xl,ql,Yl,f.normal),h.face=f,h.barycoord=u}return h}var es=class i extends tn{constructor(t=1,e=1,n=1,s=1,r=1,o=1){super(),this.type="BoxGeometry",this.parameters={width:t,height:e,depth:n,widthSegments:s,heightSegments:r,depthSegments:o};let a=this;s=Math.floor(s),r=Math.floor(r),o=Math.floor(o);let l=[],c=[],h=[],u=[],f=0,p=0;g("z","y","x",-1,-1,n,e,t,o,r,0),g("z","y","x",1,-1,n,e,-t,o,r,1),g("x","z","y",1,1,t,n,e,s,o,2),g("x","z","y",1,-1,t,n,-e,s,o,3),g("x","y","z",1,-1,t,e,n,s,r,4),g("x","y","z",-1,-1,t,e,-n,s,r,5),this.setIndex(l),this.setAttribute("position",new Ne(c,3)),this.setAttribute("normal",new Ne(h,3)),this.setAttribute("uv",new Ne(u,2));function g(_,m,d,A,v,M,R,T,w,P,y){let x=M/w,N=R/P,z=M/2,Z=R/2,$=T/2,ot=w+1,j=P+1,ut=0,G=0,Mt=new Q;for(let At=0;At<j;At++){let Ct=At*N-Z;for(let Zt=0;Zt<ot;Zt++){let ee=Zt*x-z;Mt[_]=ee*A,Mt[m]=Ct*v,Mt[d]=$,c.push(Mt.x,Mt.y,Mt.z),Mt[_]=0,Mt[m]=0,Mt[d]=T>0?1:-1,h.push(Mt.x,Mt.y,Mt.z),u.push(Zt/w),u.push(1-At/P),ut+=1}}for(let At=0;At<P;At++)for(let Ct=0;Ct<w;Ct++){let Zt=f+Ct+ot*At,ee=f+Ct+ot*(At+1),k=f+(Ct+1)+ot*(At+1),B=f+(Ct+1)+ot*At;l.push(Zt,ee,B),l.push(ee,k,B),G+=6}a.addGroup(p,G,y),p+=G,f+=ut}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.width,t.height,t.depth,t.widthSegments,t.heightSegments,t.depthSegments)}};function Vr(i){let t={};for(let e in i){t[e]={};for(let n in i[e]){let s=i[e][n];s&&(s.isColor||s.isMatrix3||s.isMatrix4||s.isVector2||s.isVector3||s.isVector4||s.isTexture||s.isQuaternion)?s.isRenderTargetTexture?(console.warn("UniformsUtils: Textures of render targets cannot be cloned via cloneUniforms() or mergeUniforms()."),t[e][n]=null):t[e][n]=s.clone():Array.isArray(s)?t[e][n]=s.slice():t[e][n]=s}}return t}function Bn(i){let t={};for(let e=0;e<i.length;e++){let n=Vr(i[e]);for(let s in n)t[s]=n[s]}return t}function h1(i){let t=[];for(let e=0;e<i.length;e++)t.push(i[e].clone());return t}function wu(i){let t=i.getRenderTarget();return t===null?i.outputColorSpace:t.isXRRenderTarget===!0?t.texture.colorSpace:Ae.workingColorSpace}var $d={clone:Vr,merge:Bn},u1=`void main() {
	gl_Position = projectionMatrix * modelViewMatrix * vec4( position, 1.0 );
}`,f1=`void main() {
	gl_FragColor = vec4( 1.0, 0.0, 0.0, 1.0 );
}`,wn=class extends Js{constructor(t){super(),this.isShaderMaterial=!0,this.type="ShaderMaterial",this.defines={},this.uniforms={},this.uniformsGroups=[],this.vertexShader=u1,this.fragmentShader=f1,this.linewidth=1,this.wireframe=!1,this.wireframeLinewidth=1,this.fog=!1,this.lights=!1,this.clipping=!1,this.forceSinglePass=!0,this.extensions={clipCullDistance:!1,multiDraw:!1},this.defaultAttributeValues={color:[1,1,1],uv:[0,0],uv1:[0,0]},this.index0AttributeName=void 0,this.uniformsNeedUpdate=!1,this.glslVersion=null,t!==void 0&&this.setValues(t)}copy(t){return super.copy(t),this.fragmentShader=t.fragmentShader,this.vertexShader=t.vertexShader,this.uniforms=Vr(t.uniforms),this.uniformsGroups=h1(t.uniformsGroups),this.defines=Object.assign({},t.defines),this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.fog=t.fog,this.lights=t.lights,this.clipping=t.clipping,this.extensions=Object.assign({},t.extensions),this.glslVersion=t.glslVersion,this}toJSON(t){let e=super.toJSON(t);e.glslVersion=this.glslVersion,e.uniforms={};for(let s in this.uniforms){let o=this.uniforms[s].value;o&&o.isTexture?e.uniforms[s]={type:"t",value:o.toJSON(t).uuid}:o&&o.isColor?e.uniforms[s]={type:"c",value:o.getHex()}:o&&o.isVector2?e.uniforms[s]={type:"v2",value:o.toArray()}:o&&o.isVector3?e.uniforms[s]={type:"v3",value:o.toArray()}:o&&o.isVector4?e.uniforms[s]={type:"v4",value:o.toArray()}:o&&o.isMatrix3?e.uniforms[s]={type:"m3",value:o.toArray()}:o&&o.isMatrix4?e.uniforms[s]={type:"m4",value:o.toArray()}:e.uniforms[s]={value:o}}Object.keys(this.defines).length>0&&(e.defines=this.defines),e.vertexShader=this.vertexShader,e.fragmentShader=this.fragmentShader,e.lights=this.lights,e.clipping=this.clipping;let n={};for(let s in this.extensions)this.extensions[s]===!0&&(n[s]=!0);return Object.keys(n).length>0&&(e.extensions=n),e}},Pr=class extends hn{constructor(){super(),this.isCamera=!0,this.type="Camera",this.matrixWorldInverse=new Oe,this.projectionMatrix=new Oe,this.projectionMatrixInverse=new Oe,this.coordinateSystem=ji}copy(t,e){return super.copy(t,e),this.matrixWorldInverse.copy(t.matrixWorldInverse),this.projectionMatrix.copy(t.projectionMatrix),this.projectionMatrixInverse.copy(t.projectionMatrixInverse),this.coordinateSystem=t.coordinateSystem,this}getWorldDirection(t){return super.getWorldDirection(t).negate()}updateMatrixWorld(t){super.updateMatrixWorld(t),this.matrixWorldInverse.copy(this.matrixWorld).invert()}updateWorldMatrix(t,e){super.updateWorldMatrix(t,e),this.matrixWorldInverse.copy(this.matrixWorld).invert()}clone(){return new this.constructor().copy(this)}},qs=new Q,Gf=new _t,Wf=new _t,In=class extends Pr{constructor(t=50,e=1,n=.1,s=2e3){super(),this.isPerspectiveCamera=!0,this.type="PerspectiveCamera",this.fov=t,this.zoom=1,this.near=n,this.far=s,this.focus=10,this.aspect=e,this.view=null,this.filmGauge=35,this.filmOffset=0,this.updateProjectionMatrix()}copy(t,e){return super.copy(t,e),this.fov=t.fov,this.zoom=t.zoom,this.near=t.near,this.far=t.far,this.focus=t.focus,this.aspect=t.aspect,this.view=t.view===null?null:Object.assign({},t.view),this.filmGauge=t.filmGauge,this.filmOffset=t.filmOffset,this}setFocalLength(t){let e=.5*this.getFilmHeight()/t;this.fov=Ro*2*Math.atan(e),this.updateProjectionMatrix()}getFocalLength(){let t=Math.tan(xa*.5*this.fov);return .5*this.getFilmHeight()/t}getEffectiveFOV(){return Ro*2*Math.atan(Math.tan(xa*.5*this.fov)/this.zoom)}getFilmWidth(){return this.filmGauge*Math.min(this.aspect,1)}getFilmHeight(){return this.filmGauge/Math.max(this.aspect,1)}getViewBounds(t,e,n){qs.set(-1,-1,.5).applyMatrix4(this.projectionMatrixInverse),e.set(qs.x,qs.y).multiplyScalar(-t/qs.z),qs.set(1,1,.5).applyMatrix4(this.projectionMatrixInverse),n.set(qs.x,qs.y).multiplyScalar(-t/qs.z)}getViewSize(t,e){return this.getViewBounds(t,Gf,Wf),e.subVectors(Wf,Gf)}setViewOffset(t,e,n,s,r,o){this.aspect=t/e,this.view===null&&(this.view={enabled:!0,fullWidth:1,fullHeight:1,offsetX:0,offsetY:0,width:1,height:1}),this.view.enabled=!0,this.view.fullWidth=t,this.view.fullHeight=e,this.view.offsetX=n,this.view.offsetY=s,this.view.width=r,this.view.height=o,this.updateProjectionMatrix()}clearViewOffset(){this.view!==null&&(this.view.enabled=!1),this.updateProjectionMatrix()}updateProjectionMatrix(){let t=this.near,e=t*Math.tan(xa*.5*this.fov)/this.zoom,n=2*e,s=this.aspect*n,r=-.5*s,o=this.view;if(this.view!==null&&this.view.enabled){let l=o.fullWidth,c=o.fullHeight;r+=o.offsetX*s/l,e-=o.offsetY*n/c,s*=o.width/l,n*=o.height/c}let a=this.filmOffset;a!==0&&(r+=t*a/this.getFilmWidth()),this.projectionMatrix.makePerspective(r,r+s,e,e-n,t,this.far,this.coordinateSystem),this.projectionMatrixInverse.copy(this.projectionMatrix).invert()}toJSON(t){let e=super.toJSON(t);return e.object.fov=this.fov,e.object.zoom=this.zoom,e.object.near=this.near,e.object.far=this.far,e.object.focus=this.focus,e.object.aspect=this.aspect,this.view!==null&&(e.object.view=Object.assign({},this.view)),e.object.filmGauge=this.filmGauge,e.object.filmOffset=this.filmOffset,e}},Mo=-90,So=1,fc=class extends hn{constructor(t,e,n){super(),this.type="CubeCamera",this.renderTarget=n,this.coordinateSystem=null,this.activeMipmapLevel=0;let s=new In(Mo,So,t,e);s.layers=this.layers,this.add(s);let r=new In(Mo,So,t,e);r.layers=this.layers,this.add(r);let o=new In(Mo,So,t,e);o.layers=this.layers,this.add(o);let a=new In(Mo,So,t,e);a.layers=this.layers,this.add(a);let l=new In(Mo,So,t,e);l.layers=this.layers,this.add(l);let c=new In(Mo,So,t,e);c.layers=this.layers,this.add(c)}updateCoordinateSystem(){let t=this.coordinateSystem,e=this.children.concat(),[n,s,r,o,a,l]=e;for(let c of e)this.remove(c);if(t===ji)n.up.set(0,1,0),n.lookAt(1,0,0),s.up.set(0,1,0),s.lookAt(-1,0,0),r.up.set(0,0,-1),r.lookAt(0,1,0),o.up.set(0,0,1),o.lookAt(0,-1,0),a.up.set(0,1,0),a.lookAt(0,0,1),l.up.set(0,1,0),l.lookAt(0,0,-1);else if(t===Ta)n.up.set(0,-1,0),n.lookAt(-1,0,0),s.up.set(0,-1,0),s.lookAt(1,0,0),r.up.set(0,0,1),r.lookAt(0,1,0),o.up.set(0,0,-1),o.lookAt(0,-1,0),a.up.set(0,-1,0),a.lookAt(0,0,1),l.up.set(0,-1,0),l.lookAt(0,0,-1);else throw new Error("THREE.CubeCamera.updateCoordinateSystem(): Invalid coordinate system: "+t);for(let c of e)this.add(c),c.updateMatrixWorld()}update(t,e){this.parent===null&&this.updateMatrixWorld();let{renderTarget:n,activeMipmapLevel:s}=this;this.coordinateSystem!==t.coordinateSystem&&(this.coordinateSystem=t.coordinateSystem,this.updateCoordinateSystem());let[r,o,a,l,c,h]=this.children,u=t.getRenderTarget(),f=t.getActiveCubeFace(),p=t.getActiveMipmapLevel(),g=t.xr.enabled;t.xr.enabled=!1;let _=n.texture.generateMipmaps;n.texture.generateMipmaps=!1,t.setRenderTarget(n,0,s),t.render(e,r),t.setRenderTarget(n,1,s),t.render(e,o),t.setRenderTarget(n,2,s),t.render(e,a),t.setRenderTarget(n,3,s),t.render(e,l),t.setRenderTarget(n,4,s),t.render(e,c),n.texture.generateMipmaps=_,t.setRenderTarget(n,5,s),t.render(e,h),t.setRenderTarget(u,f,p),t.xr.enabled=g,n.texture.needsPMREMUpdate=!0}},La=class extends Qn{constructor(t,e,n,s,r,o,a,l,c,h){t=t!==void 0?t:[],e=e!==void 0?e:Br,super(t,e,n,s,r,o,a,l,c,h),this.isCubeTexture=!0,this.flipY=!1}get images(){return this.image}set images(t){this.image=t}},dc=class extends Mi{constructor(t=1,e={}){super(t,t,e),this.isWebGLCubeRenderTarget=!0;let n={width:t,height:t,depth:1},s=[n,n,n,n,n,n];this.texture=new La(s,e.mapping,e.wrapS,e.wrapT,e.magFilter,e.minFilter,e.format,e.type,e.anisotropy,e.colorSpace),this.texture.isRenderTargetTexture=!0,this.texture.generateMipmaps=e.generateMipmaps!==void 0?e.generateMipmaps:!1,this.texture.minFilter=e.minFilter!==void 0?e.minFilter:Oi}fromEquirectangularTexture(t,e){this.texture.type=e.type,this.texture.colorSpace=e.colorSpace,this.texture.generateMipmaps=e.generateMipmaps,this.texture.minFilter=e.minFilter,this.texture.magFilter=e.magFilter;let n={uniforms:{tEquirect:{value:null}},vertexShader:`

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
			`},s=new es(5,5,5),r=new wn({name:"CubemapFromEquirect",uniforms:Vr(n.uniforms),vertexShader:n.vertexShader,fragmentShader:n.fragmentShader,side:Pn,blending:As});r.uniforms.tEquirect.value=e;let o=new Yt(s,r),a=e.minFilter;return e.minFilter===is&&(e.minFilter=Oi),new fc(1,10,this).update(t,o),e.minFilter=a,o.geometry.dispose(),o.material.dispose(),this}clear(t,e,n,s){let r=t.getRenderTarget();for(let o=0;o<6;o++)t.setRenderTarget(this,o),t.clear(e,n,s);t.setRenderTarget(r)}},sn=class extends hn{constructor(){super(),this.isGroup=!0,this.type="Group"}},d1={type:"move"},Po=class{constructor(){this._targetRay=null,this._grip=null,this._hand=null}getHandSpace(){return this._hand===null&&(this._hand=new sn,this._hand.matrixAutoUpdate=!1,this._hand.visible=!1,this._hand.joints={},this._hand.inputState={pinching:!1}),this._hand}getTargetRaySpace(){return this._targetRay===null&&(this._targetRay=new sn,this._targetRay.matrixAutoUpdate=!1,this._targetRay.visible=!1,this._targetRay.hasLinearVelocity=!1,this._targetRay.linearVelocity=new Q,this._targetRay.hasAngularVelocity=!1,this._targetRay.angularVelocity=new Q),this._targetRay}getGripSpace(){return this._grip===null&&(this._grip=new sn,this._grip.matrixAutoUpdate=!1,this._grip.visible=!1,this._grip.hasLinearVelocity=!1,this._grip.linearVelocity=new Q,this._grip.hasAngularVelocity=!1,this._grip.angularVelocity=new Q),this._grip}dispatchEvent(t){return this._targetRay!==null&&this._targetRay.dispatchEvent(t),this._grip!==null&&this._grip.dispatchEvent(t),this._hand!==null&&this._hand.dispatchEvent(t),this}connect(t){if(t&&t.hand){let e=this._hand;if(e)for(let n of t.hand.values())this._getHandJoint(e,n)}return this.dispatchEvent({type:"connected",data:t}),this}disconnect(t){return this.dispatchEvent({type:"disconnected",data:t}),this._targetRay!==null&&(this._targetRay.visible=!1),this._grip!==null&&(this._grip.visible=!1),this._hand!==null&&(this._hand.visible=!1),this}update(t,e,n){let s=null,r=null,o=null,a=this._targetRay,l=this._grip,c=this._hand;if(t&&e.session.visibilityState!=="visible-blurred"){if(c&&t.hand){o=!0;for(let _ of t.hand.values()){let m=e.getJointPose(_,n),d=this._getHandJoint(c,_);m!==null&&(d.matrix.fromArray(m.transform.matrix),d.matrix.decompose(d.position,d.rotation,d.scale),d.matrixWorldNeedsUpdate=!0,d.jointRadius=m.radius),d.visible=m!==null}let h=c.joints["index-finger-tip"],u=c.joints["thumb-tip"],f=h.position.distanceTo(u.position),p=.02,g=.005;c.inputState.pinching&&f>p+g?(c.inputState.pinching=!1,this.dispatchEvent({type:"pinchend",handedness:t.handedness,target:this})):!c.inputState.pinching&&f<=p-g&&(c.inputState.pinching=!0,this.dispatchEvent({type:"pinchstart",handedness:t.handedness,target:this}))}else l!==null&&t.gripSpace&&(r=e.getPose(t.gripSpace,n),r!==null&&(l.matrix.fromArray(r.transform.matrix),l.matrix.decompose(l.position,l.rotation,l.scale),l.matrixWorldNeedsUpdate=!0,r.linearVelocity?(l.hasLinearVelocity=!0,l.linearVelocity.copy(r.linearVelocity)):l.hasLinearVelocity=!1,r.angularVelocity?(l.hasAngularVelocity=!0,l.angularVelocity.copy(r.angularVelocity)):l.hasAngularVelocity=!1));a!==null&&(s=e.getPose(t.targetRaySpace,n),s===null&&r!==null&&(s=r),s!==null&&(a.matrix.fromArray(s.transform.matrix),a.matrix.decompose(a.position,a.rotation,a.scale),a.matrixWorldNeedsUpdate=!0,s.linearVelocity?(a.hasLinearVelocity=!0,a.linearVelocity.copy(s.linearVelocity)):a.hasLinearVelocity=!1,s.angularVelocity?(a.hasAngularVelocity=!0,a.angularVelocity.copy(s.angularVelocity)):a.hasAngularVelocity=!1,this.dispatchEvent(d1)))}return a!==null&&(a.visible=s!==null),l!==null&&(l.visible=r!==null),c!==null&&(c.visible=o!==null),this}_getHandJoint(t,e){if(t.joints[e.jointName]===void 0){let n=new sn;n.matrixAutoUpdate=!1,n.visible=!1,t.joints[e.jointName]=n,t.add(n)}return t.joints[e.jointName]}};var Ts=class extends hn{constructor(){super(),this.isScene=!0,this.type="Scene",this.background=null,this.environment=null,this.fog=null,this.backgroundBlurriness=0,this.backgroundIntensity=1,this.backgroundRotation=new Kn,this.environmentIntensity=1,this.environmentRotation=new Kn,this.overrideMaterial=null,typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("observe",{detail:this}))}copy(t,e){return super.copy(t,e),t.background!==null&&(this.background=t.background.clone()),t.environment!==null&&(this.environment=t.environment.clone()),t.fog!==null&&(this.fog=t.fog.clone()),this.backgroundBlurriness=t.backgroundBlurriness,this.backgroundIntensity=t.backgroundIntensity,this.backgroundRotation.copy(t.backgroundRotation),this.environmentIntensity=t.environmentIntensity,this.environmentRotation.copy(t.environmentRotation),t.overrideMaterial!==null&&(this.overrideMaterial=t.overrideMaterial.clone()),this.matrixAutoUpdate=t.matrixAutoUpdate,this}toJSON(t){let e=super.toJSON(t);return this.fog!==null&&(e.object.fog=this.fog.toJSON()),this.backgroundBlurriness>0&&(e.object.backgroundBlurriness=this.backgroundBlurriness),this.backgroundIntensity!==1&&(e.object.backgroundIntensity=this.backgroundIntensity),e.object.backgroundRotation=this.backgroundRotation.toArray(),this.environmentIntensity!==1&&(e.object.environmentIntensity=this.environmentIntensity),e.object.environmentRotation=this.environmentRotation.toArray(),e}};var pc=class extends Qn{constructor(t=null,e=1,n=1,s,r,o,a,l,c=Zn,h=Zn,u,f){super(null,o,a,l,c,h,s,r,u,f),this.isDataTexture=!0,this.image={data:t,width:e,height:n},this.generateMipmaps=!1,this.flipY=!1,this.unpackAlignment=1}};var Lo=class extends rn{constructor(t,e,n,s=1){super(t,e,n),this.isInstancedBufferAttribute=!0,this.meshPerAttribute=s}copy(t){return super.copy(t),this.meshPerAttribute=t.meshPerAttribute,this}toJSON(){let t=super.toJSON();return t.meshPerAttribute=this.meshPerAttribute,t.isInstancedBufferAttribute=!0,t}},bo=new Oe,Xf=new Oe,Jl=[],qf=new ts,p1=new Oe,ya=new Yt,va=new Ks,Da=class extends Yt{constructor(t,e,n){super(t,e),this.isInstancedMesh=!0,this.instanceMatrix=new Lo(new Float32Array(n*16),16),this.instanceColor=null,this.morphTexture=null,this.count=n,this.boundingBox=null,this.boundingSphere=null;for(let s=0;s<n;s++)this.setMatrixAt(s,p1)}computeBoundingBox(){let t=this.geometry,e=this.count;this.boundingBox===null&&(this.boundingBox=new ts),t.boundingBox===null&&t.computeBoundingBox(),this.boundingBox.makeEmpty();for(let n=0;n<e;n++)this.getMatrixAt(n,bo),qf.copy(t.boundingBox).applyMatrix4(bo),this.boundingBox.union(qf)}computeBoundingSphere(){let t=this.geometry,e=this.count;this.boundingSphere===null&&(this.boundingSphere=new Ks),t.boundingSphere===null&&t.computeBoundingSphere(),this.boundingSphere.makeEmpty();for(let n=0;n<e;n++)this.getMatrixAt(n,bo),va.copy(t.boundingSphere).applyMatrix4(bo),this.boundingSphere.union(va)}copy(t,e){return super.copy(t,e),this.instanceMatrix.copy(t.instanceMatrix),t.morphTexture!==null&&(this.morphTexture=t.morphTexture.clone()),t.instanceColor!==null&&(this.instanceColor=t.instanceColor.clone()),this.count=t.count,t.boundingBox!==null&&(this.boundingBox=t.boundingBox.clone()),t.boundingSphere!==null&&(this.boundingSphere=t.boundingSphere.clone()),this}getColorAt(t,e){e.fromArray(this.instanceColor.array,t*3)}getMatrixAt(t,e){e.fromArray(this.instanceMatrix.array,t*16)}getMorphAt(t,e){let n=e.morphTargetInfluences,s=this.morphTexture.source.data.data,r=n.length+1,o=t*r+1;for(let a=0;a<n.length;a++)n[a]=s[o+a]}raycast(t,e){let n=this.matrixWorld,s=this.count;if(ya.geometry=this.geometry,ya.material=this.material,ya.material!==void 0&&(this.boundingSphere===null&&this.computeBoundingSphere(),va.copy(this.boundingSphere),va.applyMatrix4(n),t.ray.intersectsSphere(va)!==!1))for(let r=0;r<s;r++){this.getMatrixAt(r,bo),Xf.multiplyMatrices(n,bo),ya.matrixWorld=Xf,ya.raycast(t,Jl);for(let o=0,a=Jl.length;o<a;o++){let l=Jl[o];l.instanceId=r,l.object=this,e.push(l)}Jl.length=0}}setColorAt(t,e){this.instanceColor===null&&(this.instanceColor=new Lo(new Float32Array(this.instanceMatrix.count*3).fill(1),3)),e.toArray(this.instanceColor.array,t*3)}setMatrixAt(t,e){e.toArray(this.instanceMatrix.array,t*16)}setMorphAt(t,e){let n=e.morphTargetInfluences,s=n.length+1;this.morphTexture===null&&(this.morphTexture=new pc(new Float32Array(s*this.count),s,this.count,Wc,Hi));let r=this.morphTexture.source.data.data,o=0;for(let c=0;c<n.length;c++)o+=n[c];let a=this.geometry.morphTargetsRelative?1:1-o,l=s*t;r[l]=a,r.set(n,l+1)}updateMorphTargets(){}dispose(){this.dispatchEvent({type:"dispose"}),this.morphTexture!==null&&(this.morphTexture.dispose(),this.morphTexture=null)}},Oh=new Q,m1=new Q,g1=new ie,Ji=class{constructor(t=new Q(1,0,0),e=0){this.isPlane=!0,this.normal=t,this.constant=e}set(t,e){return this.normal.copy(t),this.constant=e,this}setComponents(t,e,n,s){return this.normal.set(t,e,n),this.constant=s,this}setFromNormalAndCoplanarPoint(t,e){return this.normal.copy(t),this.constant=-e.dot(this.normal),this}setFromCoplanarPoints(t,e,n){let s=Oh.subVectors(n,e).cross(m1.subVectors(t,e)).normalize();return this.setFromNormalAndCoplanarPoint(s,t),this}copy(t){return this.normal.copy(t.normal),this.constant=t.constant,this}normalize(){let t=1/this.normal.length();return this.normal.multiplyScalar(t),this.constant*=t,this}negate(){return this.constant*=-1,this.normal.negate(),this}distanceToPoint(t){return this.normal.dot(t)+this.constant}distanceToSphere(t){return this.distanceToPoint(t.center)-t.radius}projectPoint(t,e){return e.copy(t).addScaledVector(this.normal,-this.distanceToPoint(t))}intersectLine(t,e){let n=t.delta(Oh),s=this.normal.dot(n);if(s===0)return this.distanceToPoint(t.start)===0?e.copy(t.start):null;let r=-(t.start.dot(this.normal)+this.constant)/s;return r<0||r>1?null:e.copy(t.start).addScaledVector(n,r)}intersectsLine(t){let e=this.distanceToPoint(t.start),n=this.distanceToPoint(t.end);return e<0&&n>0||n<0&&e>0}intersectsBox(t){return t.intersectsPlane(this)}intersectsSphere(t){return t.intersectsPlane(this)}coplanarPoint(t){return t.copy(this.normal).multiplyScalar(-this.constant)}applyMatrix4(t,e){let n=e||g1.getNormalMatrix(t),s=this.coplanarPoint(Oh).applyMatrix4(t),r=this.normal.applyMatrix3(n).normalize();return this.constant=-s.dot(r),this}translate(t){return this.constant-=t.dot(this.normal),this}equals(t){return t.normal.equals(this.normal)&&t.constant===this.constant}clone(){return new this.constructor().copy(this)}},Er=new Ks,jl=new Q,Do=class{constructor(t=new Ji,e=new Ji,n=new Ji,s=new Ji,r=new Ji,o=new Ji){this.planes=[t,e,n,s,r,o]}set(t,e,n,s,r,o){let a=this.planes;return a[0].copy(t),a[1].copy(e),a[2].copy(n),a[3].copy(s),a[4].copy(r),a[5].copy(o),this}copy(t){let e=this.planes;for(let n=0;n<6;n++)e[n].copy(t.planes[n]);return this}setFromProjectionMatrix(t,e=ji){let n=this.planes,s=t.elements,r=s[0],o=s[1],a=s[2],l=s[3],c=s[4],h=s[5],u=s[6],f=s[7],p=s[8],g=s[9],_=s[10],m=s[11],d=s[12],A=s[13],v=s[14],M=s[15];if(n[0].setComponents(l-r,f-c,m-p,M-d).normalize(),n[1].setComponents(l+r,f+c,m+p,M+d).normalize(),n[2].setComponents(l+o,f+h,m+g,M+A).normalize(),n[3].setComponents(l-o,f-h,m-g,M-A).normalize(),n[4].setComponents(l-a,f-u,m-_,M-v).normalize(),e===ji)n[5].setComponents(l+a,f+u,m+_,M+v).normalize();else if(e===Ta)n[5].setComponents(a,u,_,v).normalize();else throw new Error("THREE.Frustum.setFromProjectionMatrix(): Invalid coordinate system: "+e);return this}intersectsObject(t){if(t.boundingSphere!==void 0)t.boundingSphere===null&&t.computeBoundingSphere(),Er.copy(t.boundingSphere).applyMatrix4(t.matrixWorld);else{let e=t.geometry;e.boundingSphere===null&&e.computeBoundingSphere(),Er.copy(e.boundingSphere).applyMatrix4(t.matrixWorld)}return this.intersectsSphere(Er)}intersectsSprite(t){return Er.center.set(0,0,0),Er.radius=.7071067811865476,Er.applyMatrix4(t.matrixWorld),this.intersectsSphere(Er)}intersectsSphere(t){let e=this.planes,n=t.center,s=-t.radius;for(let r=0;r<6;r++)if(e[r].distanceToPoint(n)<s)return!1;return!0}intersectsBox(t){let e=this.planes;for(let n=0;n<6;n++){let s=e[n];if(jl.x=s.normal.x>0?t.max.x:t.min.x,jl.y=s.normal.y>0?t.max.y:t.min.y,jl.z=s.normal.z>0?t.max.z:t.min.z,s.distanceToPoint(jl)<0)return!1}return!0}containsPoint(t){let e=this.planes;for(let n=0;n<6;n++)if(e[n].distanceToPoint(t)<0)return!1;return!0}clone(){return new this.constructor().copy(this)}};var hi=class extends Qn{constructor(t,e,n,s,r,o,a,l,c){super(t,e,n,s,r,o,a,l,c),this.isCanvasTexture=!0,this.needsUpdate=!0}},Na=class extends Qn{constructor(t,e,n,s,r,o,a,l,c,h=Ar){if(h!==Ar&&h!==Cr)throw new Error("DepthTexture format must be either THREE.DepthFormat or THREE.DepthStencilFormat");n===void 0&&h===Ar&&(n=nr),n===void 0&&h===Cr&&(n=Hr),super(null,s,r,o,a,l,h,n,c),this.isDepthTexture=!0,this.image={width:t,height:e},this.magFilter=a!==void 0?a:Zn,this.minFilter=l!==void 0?l:Zn,this.flipY=!1,this.generateMipmaps=!1,this.compareFunction=null}copy(t){return super.copy(t),this.source=new Co(Object.assign({},t.image)),this.compareFunction=t.compareFunction,this}toJSON(t){let e=super.toJSON(t);return this.compareFunction!==null&&(e.compareFunction=this.compareFunction),e}},ui=class{constructor(){this.type="Curve",this.arcLengthDivisions=200,this.needsUpdate=!1,this.cacheArcLengths=null}getPoint(){console.warn("THREE.Curve: .getPoint() not implemented.")}getPointAt(t,e){let n=this.getUtoTmapping(t);return this.getPoint(n,e)}getPoints(t=5){let e=[];for(let n=0;n<=t;n++)e.push(this.getPoint(n/t));return e}getSpacedPoints(t=5){let e=[];for(let n=0;n<=t;n++)e.push(this.getPointAt(n/t));return e}getLength(){let t=this.getLengths();return t[t.length-1]}getLengths(t=this.arcLengthDivisions){if(this.cacheArcLengths&&this.cacheArcLengths.length===t+1&&!this.needsUpdate)return this.cacheArcLengths;this.needsUpdate=!1;let e=[],n,s=this.getPoint(0),r=0;e.push(0);for(let o=1;o<=t;o++)n=this.getPoint(o/t),r+=n.distanceTo(s),e.push(r),s=n;return this.cacheArcLengths=e,e}updateArcLengths(){this.needsUpdate=!0,this.getLengths()}getUtoTmapping(t,e=null){let n=this.getLengths(),s=0,r=n.length,o;e?o=e:o=t*n[r-1];let a=0,l=r-1,c;for(;a<=l;)if(s=Math.floor(a+(l-a)/2),c=n[s]-o,c<0)a=s+1;else if(c>0)l=s-1;else{l=s;break}if(s=l,n[s]===o)return s/(r-1);let h=n[s],f=n[s+1]-h,p=(o-h)/f;return(s+p)/(r-1)}getTangent(t,e){let s=t-1e-4,r=t+1e-4;s<0&&(s=0),r>1&&(r=1);let o=this.getPoint(s),a=this.getPoint(r),l=e||(o.isVector2?new _t:new Q);return l.copy(a).sub(o).normalize(),l}getTangentAt(t,e){let n=this.getUtoTmapping(t);return this.getTangent(n,e)}computeFrenetFrames(t,e=!1){let n=new Q,s=[],r=[],o=[],a=new Q,l=new Oe;for(let p=0;p<=t;p++){let g=p/t;s[p]=this.getTangentAt(g,new Q)}r[0]=new Q,o[0]=new Q;let c=Number.MAX_VALUE,h=Math.abs(s[0].x),u=Math.abs(s[0].y),f=Math.abs(s[0].z);h<=c&&(c=h,n.set(1,0,0)),u<=c&&(c=u,n.set(0,1,0)),f<=c&&n.set(0,0,1),a.crossVectors(s[0],n).normalize(),r[0].crossVectors(s[0],a),o[0].crossVectors(s[0],r[0]);for(let p=1;p<=t;p++){if(r[p]=r[p-1].clone(),o[p]=o[p-1].clone(),a.crossVectors(s[p-1],s[p]),a.length()>Number.EPSILON){a.normalize();let g=Math.acos(ye(s[p-1].dot(s[p]),-1,1));r[p].applyMatrix4(l.makeRotationAxis(a,g))}o[p].crossVectors(s[p],r[p])}if(e===!0){let p=Math.acos(ye(r[0].dot(r[t]),-1,1));p/=t,s[0].dot(a.crossVectors(r[0],r[t]))>0&&(p=-p);for(let g=1;g<=t;g++)r[g].applyMatrix4(l.makeRotationAxis(s[g],p*g)),o[g].crossVectors(s[g],r[g])}return{tangents:s,normals:r,binormals:o}}clone(){return new this.constructor().copy(this)}copy(t){return this.arcLengthDivisions=t.arcLengthDivisions,this}toJSON(){let t={metadata:{version:4.6,type:"Curve",generator:"Curve.toJSON"}};return t.arcLengthDivisions=this.arcLengthDivisions,t.type=this.type,t}fromJSON(t){return this.arcLengthDivisions=t.arcLengthDivisions,this}},No=class extends ui{constructor(t=0,e=0,n=1,s=1,r=0,o=Math.PI*2,a=!1,l=0){super(),this.isEllipseCurve=!0,this.type="EllipseCurve",this.aX=t,this.aY=e,this.xRadius=n,this.yRadius=s,this.aStartAngle=r,this.aEndAngle=o,this.aClockwise=a,this.aRotation=l}getPoint(t,e=new _t){let n=e,s=Math.PI*2,r=this.aEndAngle-this.aStartAngle,o=Math.abs(r)<Number.EPSILON;for(;r<0;)r+=s;for(;r>s;)r-=s;r<Number.EPSILON&&(o?r=0:r=s),this.aClockwise===!0&&!o&&(r===s?r=-s:r=r-s);let a=this.aStartAngle+t*r,l=this.aX+this.xRadius*Math.cos(a),c=this.aY+this.yRadius*Math.sin(a);if(this.aRotation!==0){let h=Math.cos(this.aRotation),u=Math.sin(this.aRotation),f=l-this.aX,p=c-this.aY;l=f*h-p*u+this.aX,c=f*u+p*h+this.aY}return n.set(l,c)}copy(t){return super.copy(t),this.aX=t.aX,this.aY=t.aY,this.xRadius=t.xRadius,this.yRadius=t.yRadius,this.aStartAngle=t.aStartAngle,this.aEndAngle=t.aEndAngle,this.aClockwise=t.aClockwise,this.aRotation=t.aRotation,this}toJSON(){let t=super.toJSON();return t.aX=this.aX,t.aY=this.aY,t.xRadius=this.xRadius,t.yRadius=this.yRadius,t.aStartAngle=this.aStartAngle,t.aEndAngle=this.aEndAngle,t.aClockwise=this.aClockwise,t.aRotation=this.aRotation,t}fromJSON(t){return super.fromJSON(t),this.aX=t.aX,this.aY=t.aY,this.xRadius=t.xRadius,this.yRadius=t.yRadius,this.aStartAngle=t.aStartAngle,this.aEndAngle=t.aEndAngle,this.aClockwise=t.aClockwise,this.aRotation=t.aRotation,this}},mc=class extends No{constructor(t,e,n,s,r,o){super(t,e,n,n,s,r,o),this.isArcCurve=!0,this.type="ArcCurve"}};function Eu(){let i=0,t=0,e=0,n=0;function s(r,o,a,l){i=r,t=a,e=-3*r+3*o-2*a-l,n=2*r-2*o+a+l}return{initCatmullRom:function(r,o,a,l,c){s(o,a,c*(a-r),c*(l-o))},initNonuniformCatmullRom:function(r,o,a,l,c,h,u){let f=(o-r)/c-(a-r)/(c+h)+(a-o)/h,p=(a-o)/h-(l-o)/(h+u)+(l-a)/u;f*=h,p*=h,s(o,a,f,p)},calc:function(r){let o=r*r,a=o*r;return i+t*r+e*o+n*a}}}var tc=new Q,Bh=new Eu,kh=new Eu,Hh=new Eu,Uo=class extends ui{constructor(t=[],e=!1,n="centripetal",s=.5){super(),this.isCatmullRomCurve3=!0,this.type="CatmullRomCurve3",this.points=t,this.closed=e,this.curveType=n,this.tension=s}getPoint(t,e=new Q){let n=e,s=this.points,r=s.length,o=(r-(this.closed?0:1))*t,a=Math.floor(o),l=o-a;this.closed?a+=a>0?0:(Math.floor(Math.abs(a)/r)+1)*r:l===0&&a===r-1&&(a=r-2,l=1);let c,h;this.closed||a>0?c=s[(a-1)%r]:(tc.subVectors(s[0],s[1]).add(s[0]),c=tc);let u=s[a%r],f=s[(a+1)%r];if(this.closed||a+2<r?h=s[(a+2)%r]:(tc.subVectors(s[r-1],s[r-2]).add(s[r-1]),h=tc),this.curveType==="centripetal"||this.curveType==="chordal"){let p=this.curveType==="chordal"?.5:.25,g=Math.pow(c.distanceToSquared(u),p),_=Math.pow(u.distanceToSquared(f),p),m=Math.pow(f.distanceToSquared(h),p);_<1e-4&&(_=1),g<1e-4&&(g=_),m<1e-4&&(m=_),Bh.initNonuniformCatmullRom(c.x,u.x,f.x,h.x,g,_,m),kh.initNonuniformCatmullRom(c.y,u.y,f.y,h.y,g,_,m),Hh.initNonuniformCatmullRom(c.z,u.z,f.z,h.z,g,_,m)}else this.curveType==="catmullrom"&&(Bh.initCatmullRom(c.x,u.x,f.x,h.x,this.tension),kh.initCatmullRom(c.y,u.y,f.y,h.y,this.tension),Hh.initCatmullRom(c.z,u.z,f.z,h.z,this.tension));return n.set(Bh.calc(l),kh.calc(l),Hh.calc(l)),n}copy(t){super.copy(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(s.clone())}return this.closed=t.closed,this.curveType=t.curveType,this.tension=t.tension,this}toJSON(){let t=super.toJSON();t.points=[];for(let e=0,n=this.points.length;e<n;e++){let s=this.points[e];t.points.push(s.toArray())}return t.closed=this.closed,t.curveType=this.curveType,t.tension=this.tension,t}fromJSON(t){super.fromJSON(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(new Q().fromArray(s))}return this.closed=t.closed,this.curveType=t.curveType,this.tension=t.tension,this}};function Yf(i,t,e,n,s){let r=(n-t)*.5,o=(s-e)*.5,a=i*i,l=i*a;return(2*e-2*n+r+o)*l+(-3*e+3*n-2*r-o)*a+r*i+e}function y1(i,t){let e=1-i;return e*e*t}function v1(i,t){return 2*(1-i)*i*t}function _1(i,t){return i*i*t}function Sa(i,t,e,n){return y1(i,t)+v1(i,e)+_1(i,n)}function x1(i,t){let e=1-i;return e*e*e*t}function M1(i,t){let e=1-i;return 3*e*e*i*t}function S1(i,t){return 3*(1-i)*i*i*t}function b1(i,t){return i*i*i*t}function ba(i,t,e,n,s){return x1(i,t)+M1(i,e)+S1(i,n)+b1(i,s)}var Ua=class extends ui{constructor(t=new _t,e=new _t,n=new _t,s=new _t){super(),this.isCubicBezierCurve=!0,this.type="CubicBezierCurve",this.v0=t,this.v1=e,this.v2=n,this.v3=s}getPoint(t,e=new _t){let n=e,s=this.v0,r=this.v1,o=this.v2,a=this.v3;return n.set(ba(t,s.x,r.x,o.x,a.x),ba(t,s.y,r.y,o.y,a.y)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this.v3.copy(t.v3),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t.v3=this.v3.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this.v3.fromArray(t.v3),this}},gc=class extends ui{constructor(t=new Q,e=new Q,n=new Q,s=new Q){super(),this.isCubicBezierCurve3=!0,this.type="CubicBezierCurve3",this.v0=t,this.v1=e,this.v2=n,this.v3=s}getPoint(t,e=new Q){let n=e,s=this.v0,r=this.v1,o=this.v2,a=this.v3;return n.set(ba(t,s.x,r.x,o.x,a.x),ba(t,s.y,r.y,o.y,a.y),ba(t,s.z,r.z,o.z,a.z)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this.v3.copy(t.v3),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t.v3=this.v3.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this.v3.fromArray(t.v3),this}},Fa=class extends ui{constructor(t=new _t,e=new _t){super(),this.isLineCurve=!0,this.type="LineCurve",this.v1=t,this.v2=e}getPoint(t,e=new _t){let n=e;return t===1?n.copy(this.v2):(n.copy(this.v2).sub(this.v1),n.multiplyScalar(t).add(this.v1)),n}getPointAt(t,e){return this.getPoint(t,e)}getTangent(t,e=new _t){return e.subVectors(this.v2,this.v1).normalize()}getTangentAt(t,e){return this.getTangent(t,e)}copy(t){return super.copy(t),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},yc=class extends ui{constructor(t=new Q,e=new Q){super(),this.isLineCurve3=!0,this.type="LineCurve3",this.v1=t,this.v2=e}getPoint(t,e=new Q){let n=e;return t===1?n.copy(this.v2):(n.copy(this.v2).sub(this.v1),n.multiplyScalar(t).add(this.v1)),n}getPointAt(t,e){return this.getPoint(t,e)}getTangent(t,e=new Q){return e.subVectors(this.v2,this.v1).normalize()}getTangentAt(t,e){return this.getTangent(t,e)}copy(t){return super.copy(t),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Oa=class extends ui{constructor(t=new _t,e=new _t,n=new _t){super(),this.isQuadraticBezierCurve=!0,this.type="QuadraticBezierCurve",this.v0=t,this.v1=e,this.v2=n}getPoint(t,e=new _t){let n=e,s=this.v0,r=this.v1,o=this.v2;return n.set(Sa(t,s.x,r.x,o.x),Sa(t,s.y,r.y,o.y)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},Ba=class extends ui{constructor(t=new Q,e=new Q,n=new Q){super(),this.isQuadraticBezierCurve3=!0,this.type="QuadraticBezierCurve3",this.v0=t,this.v1=e,this.v2=n}getPoint(t,e=new Q){let n=e,s=this.v0,r=this.v1,o=this.v2;return n.set(Sa(t,s.x,r.x,o.x),Sa(t,s.y,r.y,o.y),Sa(t,s.z,r.z,o.z)),n}copy(t){return super.copy(t),this.v0.copy(t.v0),this.v1.copy(t.v1),this.v2.copy(t.v2),this}toJSON(){let t=super.toJSON();return t.v0=this.v0.toArray(),t.v1=this.v1.toArray(),t.v2=this.v2.toArray(),t}fromJSON(t){return super.fromJSON(t),this.v0.fromArray(t.v0),this.v1.fromArray(t.v1),this.v2.fromArray(t.v2),this}},ka=class extends ui{constructor(t=[]){super(),this.isSplineCurve=!0,this.type="SplineCurve",this.points=t}getPoint(t,e=new _t){let n=e,s=this.points,r=(s.length-1)*t,o=Math.floor(r),a=r-o,l=s[o===0?o:o-1],c=s[o],h=s[o>s.length-2?s.length-1:o+1],u=s[o>s.length-3?s.length-1:o+2];return n.set(Yf(a,l.x,c.x,h.x,u.x),Yf(a,l.y,c.y,h.y,u.y)),n}copy(t){super.copy(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(s.clone())}return this}toJSON(){let t=super.toJSON();t.points=[];for(let e=0,n=this.points.length;e<n;e++){let s=this.points[e];t.points.push(s.toArray())}return t}fromJSON(t){super.fromJSON(t),this.points=[];for(let e=0,n=t.points.length;e<n;e++){let s=t.points[e];this.points.push(new _t().fromArray(s))}return this}},vc=Object.freeze({__proto__:null,ArcCurve:mc,CatmullRomCurve3:Uo,CubicBezierCurve:Ua,CubicBezierCurve3:gc,EllipseCurve:No,LineCurve:Fa,LineCurve3:yc,QuadraticBezierCurve:Oa,QuadraticBezierCurve3:Ba,SplineCurve:ka}),_c=class extends ui{constructor(){super(),this.type="CurvePath",this.curves=[],this.autoClose=!1}add(t){this.curves.push(t)}closePath(){let t=this.curves[0].getPoint(0),e=this.curves[this.curves.length-1].getPoint(1);if(!t.equals(e)){let n=t.isVector2===!0?"LineCurve":"LineCurve3";this.curves.push(new vc[n](e,t))}return this}getPoint(t,e){let n=t*this.getLength(),s=this.getCurveLengths(),r=0;for(;r<s.length;){if(s[r]>=n){let o=s[r]-n,a=this.curves[r],l=a.getLength(),c=l===0?0:1-o/l;return a.getPointAt(c,e)}r++}return null}getLength(){let t=this.getCurveLengths();return t[t.length-1]}updateArcLengths(){this.needsUpdate=!0,this.cacheLengths=null,this.getCurveLengths()}getCurveLengths(){if(this.cacheLengths&&this.cacheLengths.length===this.curves.length)return this.cacheLengths;let t=[],e=0;for(let n=0,s=this.curves.length;n<s;n++)e+=this.curves[n].getLength(),t.push(e);return this.cacheLengths=t,t}getSpacedPoints(t=40){let e=[];for(let n=0;n<=t;n++)e.push(this.getPoint(n/t));return this.autoClose&&e.push(e[0]),e}getPoints(t=12){let e=[],n;for(let s=0,r=this.curves;s<r.length;s++){let o=r[s],a=o.isEllipseCurve?t*2:o.isLineCurve||o.isLineCurve3?1:o.isSplineCurve?t*o.points.length:t,l=o.getPoints(a);for(let c=0;c<l.length;c++){let h=l[c];n&&n.equals(h)||(e.push(h),n=h)}}return this.autoClose&&e.length>1&&!e[e.length-1].equals(e[0])&&e.push(e[0]),e}copy(t){super.copy(t),this.curves=[];for(let e=0,n=t.curves.length;e<n;e++){let s=t.curves[e];this.curves.push(s.clone())}return this.autoClose=t.autoClose,this}toJSON(){let t=super.toJSON();t.autoClose=this.autoClose,t.curves=[];for(let e=0,n=this.curves.length;e<n;e++){let s=this.curves[e];t.curves.push(s.toJSON())}return t}fromJSON(t){super.fromJSON(t),this.autoClose=t.autoClose,this.curves=[];for(let e=0,n=t.curves.length;e<n;e++){let s=t.curves[e];this.curves.push(new vc[s.type]().fromJSON(s))}return this}},fi=class extends _c{constructor(t){super(),this.type="Path",this.currentPoint=new _t,t&&this.setFromPoints(t)}setFromPoints(t){this.moveTo(t[0].x,t[0].y);for(let e=1,n=t.length;e<n;e++)this.lineTo(t[e].x,t[e].y);return this}moveTo(t,e){return this.currentPoint.set(t,e),this}lineTo(t,e){let n=new Fa(this.currentPoint.clone(),new _t(t,e));return this.curves.push(n),this.currentPoint.set(t,e),this}quadraticCurveTo(t,e,n,s){let r=new Oa(this.currentPoint.clone(),new _t(t,e),new _t(n,s));return this.curves.push(r),this.currentPoint.set(n,s),this}bezierCurveTo(t,e,n,s,r,o){let a=new Ua(this.currentPoint.clone(),new _t(t,e),new _t(n,s),new _t(r,o));return this.curves.push(a),this.currentPoint.set(r,o),this}splineThru(t){let e=[this.currentPoint.clone()].concat(t),n=new ka(e);return this.curves.push(n),this.currentPoint.copy(t[t.length-1]),this}arc(t,e,n,s,r,o){let a=this.currentPoint.x,l=this.currentPoint.y;return this.absarc(t+a,e+l,n,s,r,o),this}absarc(t,e,n,s,r,o){return this.absellipse(t,e,n,n,s,r,o),this}ellipse(t,e,n,s,r,o,a,l){let c=this.currentPoint.x,h=this.currentPoint.y;return this.absellipse(t+c,e+h,n,s,r,o,a,l),this}absellipse(t,e,n,s,r,o,a,l){let c=new No(t,e,n,s,r,o,a,l);if(this.curves.length>0){let u=c.getPoint(0);u.equals(this.currentPoint)||this.lineTo(u.x,u.y)}this.curves.push(c);let h=c.getPoint(1);return this.currentPoint.copy(h),this}copy(t){return super.copy(t),this.currentPoint.copy(t.currentPoint),this}toJSON(){let t=super.toJSON();return t.currentPoint=this.currentPoint.toArray(),t}fromJSON(t){return super.fromJSON(t),this.currentPoint.fromArray(t.currentPoint),this}};var Ha=class i extends tn{constructor(t=1,e=32,n=0,s=Math.PI*2){super(),this.type="CircleGeometry",this.parameters={radius:t,segments:e,thetaStart:n,thetaLength:s},e=Math.max(3,e);let r=[],o=[],a=[],l=[],c=new Q,h=new _t;o.push(0,0,0),a.push(0,0,1),l.push(.5,.5);for(let u=0,f=3;u<=e;u++,f+=3){let p=n+u/e*s;c.x=t*Math.cos(p),c.y=t*Math.sin(p),o.push(c.x,c.y,c.z),a.push(0,0,1),h.x=(o[f]/t+1)/2,h.y=(o[f+1]/t+1)/2,l.push(h.x,h.y)}for(let u=1;u<=e;u++)r.push(u,u+1,0);this.setIndex(r),this.setAttribute("position",new Ne(o,3)),this.setAttribute("normal",new Ne(a,3)),this.setAttribute("uv",new Ne(l,2))}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.radius,t.segments,t.thetaStart,t.thetaLength)}},Fo=class i extends tn{constructor(t=1,e=1,n=1,s=32,r=1,o=!1,a=0,l=Math.PI*2){super(),this.type="CylinderGeometry",this.parameters={radiusTop:t,radiusBottom:e,height:n,radialSegments:s,heightSegments:r,openEnded:o,thetaStart:a,thetaLength:l};let c=this;s=Math.floor(s),r=Math.floor(r);let h=[],u=[],f=[],p=[],g=0,_=[],m=n/2,d=0;A(),o===!1&&(t>0&&v(!0),e>0&&v(!1)),this.setIndex(h),this.setAttribute("position",new Ne(u,3)),this.setAttribute("normal",new Ne(f,3)),this.setAttribute("uv",new Ne(p,2));function A(){let M=new Q,R=new Q,T=0,w=(e-t)/n;for(let P=0;P<=r;P++){let y=[],x=P/r,N=x*(e-t)+t;for(let z=0;z<=s;z++){let Z=z/s,$=Z*l+a,ot=Math.sin($),j=Math.cos($);R.x=N*ot,R.y=-x*n+m,R.z=N*j,u.push(R.x,R.y,R.z),M.set(ot,w,j).normalize(),f.push(M.x,M.y,M.z),p.push(Z,1-x),y.push(g++)}_.push(y)}for(let P=0;P<s;P++)for(let y=0;y<r;y++){let x=_[y][P],N=_[y+1][P],z=_[y+1][P+1],Z=_[y][P+1];(t>0||y!==0)&&(h.push(x,N,Z),T+=3),(e>0||y!==r-1)&&(h.push(N,z,Z),T+=3)}c.addGroup(d,T,0),d+=T}function v(M){let R=g,T=new _t,w=new Q,P=0,y=M===!0?t:e,x=M===!0?1:-1;for(let z=1;z<=s;z++)u.push(0,m*x,0),f.push(0,x,0),p.push(.5,.5),g++;let N=g;for(let z=0;z<=s;z++){let $=z/s*l+a,ot=Math.cos($),j=Math.sin($);w.x=y*j,w.y=m*x,w.z=y*ot,u.push(w.x,w.y,w.z),f.push(0,x,0),T.x=ot*.5+.5,T.y=j*.5*x+.5,p.push(T.x,T.y),g++}for(let z=0;z<s;z++){let Z=R+z,$=N+z;M===!0?h.push($,$+1,Z):h.push($+1,$,Z),P+=3}c.addGroup(d,P,M===!0?1:2),d+=P}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.radiusTop,t.radiusBottom,t.height,t.radialSegments,t.heightSegments,t.openEnded,t.thetaStart,t.thetaLength)}};var Vn=class extends fi{constructor(t){super(t),this.uuid=zr(),this.type="Shape",this.holes=[]}getPointsHoles(t){let e=[];for(let n=0,s=this.holes.length;n<s;n++)e[n]=this.holes[n].getPoints(t);return e}extractPoints(t){return{shape:this.getPoints(t),holes:this.getPointsHoles(t)}}copy(t){super.copy(t),this.holes=[];for(let e=0,n=t.holes.length;e<n;e++){let s=t.holes[e];this.holes.push(s.clone())}return this}toJSON(){let t=super.toJSON();t.uuid=this.uuid,t.holes=[];for(let e=0,n=this.holes.length;e<n;e++){let s=this.holes[e];t.holes.push(s.toJSON())}return t}fromJSON(t){super.fromJSON(t),this.uuid=t.uuid,this.holes=[];for(let e=0,n=t.holes.length;e<n;e++){let s=t.holes[e];this.holes.push(new fi().fromJSON(s))}return this}},Yh=class{static triangulate(t,e,n=2){let s=e&&e.length,r=s?e[0]*n:t.length,o=Kd(t,0,r,n,!0),a=[];if(!o||o.next===o.prev)return a;let l,c,h,u,f,p,g;if(s&&(o=R1(t,e,o,n)),t.length>80*n){l=h=t[0],c=u=t[1];for(let _=n;_<r;_+=n)f=t[_],p=t[_+1],f<l&&(l=f),p<c&&(c=p),f>h&&(h=f),p>u&&(u=p);g=Math.max(h-l,u-c),g=g!==0?32767/g:0}return za(o,a,n,l,c,g,0),a}};function Kd(i,t,e,n,s){let r,o;if(s===k1(i,t,e,n)>0)for(r=t;r<e;r+=n)o=Zf(r,i[r],i[r+1],o);else for(r=e-n;r>=t;r-=n)o=Zf(r,i[r],i[r+1],o);return o&&M0(o,o.next)&&(Qa(o),o=o.next),o}function Lr(i,t){if(!i)return i;t||(t=i);let e=i,n;do if(n=!1,!e.steiner&&(M0(e,e.next)||Je(e.prev,e,e.next)===0)){if(Qa(e),e=t=e.prev,e===e.next)break;n=!0}else e=e.next;while(n||e!==t);return t}function za(i,t,e,n,s,r,o){if(!i)return;!o&&r&&D1(i,n,s,r);let a=i,l,c;for(;i.prev!==i.next;){if(l=i.prev,c=i.next,r?E1(i,n,s,r):w1(i)){t.push(l.i/e|0),t.push(i.i/e|0),t.push(c.i/e|0),Qa(i),i=c.next,a=c.next;continue}if(i=c,i===a){o?o===1?(i=T1(Lr(i),t,e),za(i,t,e,n,s,r,2)):o===2&&A1(i,t,e,n,s,r):za(Lr(i),t,e,n,s,r,1);break}}}function w1(i){let t=i.prev,e=i,n=i.next;if(Je(t,e,n)>=0)return!1;let s=t.x,r=e.x,o=n.x,a=t.y,l=e.y,c=n.y,h=s<r?s<o?s:o:r<o?r:o,u=a<l?a<c?a:c:l<c?l:c,f=s>r?s>o?s:o:r>o?r:o,p=a>l?a>c?a:c:l>c?l:c,g=n.next;for(;g!==t;){if(g.x>=h&&g.x<=f&&g.y>=u&&g.y<=p&&Eo(s,a,r,l,o,c,g.x,g.y)&&Je(g.prev,g,g.next)>=0)return!1;g=g.next}return!0}function E1(i,t,e,n){let s=i.prev,r=i,o=i.next;if(Je(s,r,o)>=0)return!1;let a=s.x,l=r.x,c=o.x,h=s.y,u=r.y,f=o.y,p=a<l?a<c?a:c:l<c?l:c,g=h<u?h<f?h:f:u<f?u:f,_=a>l?a>c?a:c:l>c?l:c,m=h>u?h>f?h:f:u>f?u:f,d=Zh(p,g,t,e,n),A=Zh(_,m,t,e,n),v=i.prevZ,M=i.nextZ;for(;v&&v.z>=d&&M&&M.z<=A;){if(v.x>=p&&v.x<=_&&v.y>=g&&v.y<=m&&v!==s&&v!==o&&Eo(a,h,l,u,c,f,v.x,v.y)&&Je(v.prev,v,v.next)>=0||(v=v.prevZ,M.x>=p&&M.x<=_&&M.y>=g&&M.y<=m&&M!==s&&M!==o&&Eo(a,h,l,u,c,f,M.x,M.y)&&Je(M.prev,M,M.next)>=0))return!1;M=M.nextZ}for(;v&&v.z>=d;){if(v.x>=p&&v.x<=_&&v.y>=g&&v.y<=m&&v!==s&&v!==o&&Eo(a,h,l,u,c,f,v.x,v.y)&&Je(v.prev,v,v.next)>=0)return!1;v=v.prevZ}for(;M&&M.z<=A;){if(M.x>=p&&M.x<=_&&M.y>=g&&M.y<=m&&M!==s&&M!==o&&Eo(a,h,l,u,c,f,M.x,M.y)&&Je(M.prev,M,M.next)>=0)return!1;M=M.nextZ}return!0}function T1(i,t,e){let n=i;do{let s=n.prev,r=n.next.next;!M0(s,r)&&Jd(s,n,n.next,r)&&Va(s,r)&&Va(r,s)&&(t.push(s.i/e|0),t.push(n.i/e|0),t.push(r.i/e|0),Qa(n),Qa(n.next),n=i=r),n=n.next}while(n!==i);return Lr(n)}function A1(i,t,e,n,s,r){let o=i;do{let a=o.next.next;for(;a!==o.prev;){if(o.i!==a.i&&F1(o,a)){let l=jd(o,a);o=Lr(o,o.next),l=Lr(l,l.next),za(o,t,e,n,s,r,0),za(l,t,e,n,s,r,0);return}a=a.next}o=o.next}while(o!==i)}function R1(i,t,e,n){let s=[],r,o,a,l,c;for(r=0,o=t.length;r<o;r++)a=t[r]*n,l=r<o-1?t[r+1]*n:i.length,c=Kd(i,a,l,n,!1),c===c.next&&(c.steiner=!0),s.push(U1(c));for(s.sort(C1),r=0;r<s.length;r++)e=I1(s[r],e);return e}function C1(i,t){return i.x-t.x}function I1(i,t){let e=P1(i,t);if(!e)return t;let n=jd(e,i);return Lr(n,n.next),Lr(e,e.next)}function P1(i,t){let e=t,n=-1/0,s,r=i.x,o=i.y;do{if(o<=e.y&&o>=e.next.y&&e.next.y!==e.y){let f=e.x+(o-e.y)*(e.next.x-e.x)/(e.next.y-e.y);if(f<=r&&f>n&&(n=f,s=e.x<e.next.x?e:e.next,f===r))return s}e=e.next}while(e!==t);if(!s)return null;let a=s,l=s.x,c=s.y,h=1/0,u;e=s;do r>=e.x&&e.x>=l&&r!==e.x&&Eo(o<c?r:n,o,l,c,o<c?n:r,o,e.x,e.y)&&(u=Math.abs(o-e.y)/(r-e.x),Va(e,i)&&(u<h||u===h&&(e.x>s.x||e.x===s.x&&L1(s,e)))&&(s=e,h=u)),e=e.next;while(e!==a);return s}function L1(i,t){return Je(i.prev,i,t.prev)<0&&Je(t.next,i,i.next)<0}function D1(i,t,e,n){let s=i;do s.z===0&&(s.z=Zh(s.x,s.y,t,e,n)),s.prevZ=s.prev,s.nextZ=s.next,s=s.next;while(s!==i);s.prevZ.nextZ=null,s.prevZ=null,N1(s)}function N1(i){let t,e,n,s,r,o,a,l,c=1;do{for(e=i,i=null,r=null,o=0;e;){for(o++,n=e,a=0,t=0;t<c&&(a++,n=n.nextZ,!!n);t++);for(l=c;a>0||l>0&&n;)a!==0&&(l===0||!n||e.z<=n.z)?(s=e,e=e.nextZ,a--):(s=n,n=n.nextZ,l--),r?r.nextZ=s:i=s,s.prevZ=r,r=s;e=n}r.nextZ=null,c*=2}while(o>1);return i}function Zh(i,t,e,n,s){return i=(i-e)*s|0,t=(t-n)*s|0,i=(i|i<<8)&16711935,i=(i|i<<4)&252645135,i=(i|i<<2)&858993459,i=(i|i<<1)&1431655765,t=(t|t<<8)&16711935,t=(t|t<<4)&252645135,t=(t|t<<2)&858993459,t=(t|t<<1)&1431655765,i|t<<1}function U1(i){let t=i,e=i;do(t.x<e.x||t.x===e.x&&t.y<e.y)&&(e=t),t=t.next;while(t!==i);return e}function Eo(i,t,e,n,s,r,o,a){return(s-o)*(t-a)>=(i-o)*(r-a)&&(i-o)*(n-a)>=(e-o)*(t-a)&&(e-o)*(r-a)>=(s-o)*(n-a)}function F1(i,t){return i.next.i!==t.i&&i.prev.i!==t.i&&!O1(i,t)&&(Va(i,t)&&Va(t,i)&&B1(i,t)&&(Je(i.prev,i,t.prev)||Je(i,t.prev,t))||M0(i,t)&&Je(i.prev,i,i.next)>0&&Je(t.prev,t,t.next)>0)}function Je(i,t,e){return(t.y-i.y)*(e.x-t.x)-(t.x-i.x)*(e.y-t.y)}function M0(i,t){return i.x===t.x&&i.y===t.y}function Jd(i,t,e,n){let s=nc(Je(i,t,e)),r=nc(Je(i,t,n)),o=nc(Je(e,n,i)),a=nc(Je(e,n,t));return!!(s!==r&&o!==a||s===0&&ec(i,e,t)||r===0&&ec(i,n,t)||o===0&&ec(e,i,n)||a===0&&ec(e,t,n))}function ec(i,t,e){return t.x<=Math.max(i.x,e.x)&&t.x>=Math.min(i.x,e.x)&&t.y<=Math.max(i.y,e.y)&&t.y>=Math.min(i.y,e.y)}function nc(i){return i>0?1:i<0?-1:0}function O1(i,t){let e=i;do{if(e.i!==i.i&&e.next.i!==i.i&&e.i!==t.i&&e.next.i!==t.i&&Jd(e,e.next,i,t))return!0;e=e.next}while(e!==i);return!1}function Va(i,t){return Je(i.prev,i,i.next)<0?Je(i,t,i.next)>=0&&Je(i,i.prev,t)>=0:Je(i,t,i.prev)<0||Je(i,i.next,t)<0}function B1(i,t){let e=i,n=!1,s=(i.x+t.x)/2,r=(i.y+t.y)/2;do e.y>r!=e.next.y>r&&e.next.y!==e.y&&s<(e.next.x-e.x)*(r-e.y)/(e.next.y-e.y)+e.x&&(n=!n),e=e.next;while(e!==i);return n}function jd(i,t){let e=new $h(i.i,i.x,i.y),n=new $h(t.i,t.x,t.y),s=i.next,r=t.prev;return i.next=t,t.prev=i,e.next=s,s.prev=e,n.next=e,e.prev=n,r.next=n,n.prev=r,n}function Zf(i,t,e,n){let s=new $h(i,t,e);return n?(s.next=n.next,s.prev=n,n.next.prev=s,n.next=s):(s.prev=s,s.next=s),s}function Qa(i){i.next.prev=i.prev,i.prev.next=i.next,i.prevZ&&(i.prevZ.nextZ=i.nextZ),i.nextZ&&(i.nextZ.prevZ=i.prevZ)}function $h(i,t,e){this.i=i,this.x=t,this.y=e,this.prev=null,this.next=null,this.z=0,this.prevZ=null,this.nextZ=null,this.steiner=!1}function k1(i,t,e,n){let s=0;for(let r=t,o=e-n;r<e;r+=n)s+=(i[o]-i[r])*(i[r+1]+i[o+1]),o=r;return s}var xi=class i{static area(t){let e=t.length,n=0;for(let s=e-1,r=0;r<e;s=r++)n+=t[s].x*t[r].y-t[r].x*t[s].y;return n*.5}static isClockWise(t){return i.area(t)<0}static triangulateShape(t,e){let n=[],s=[],r=[];$f(t),Kf(n,t);let o=t.length;e.forEach($f);for(let l=0;l<e.length;l++)s.push(o),o+=e[l].length,Kf(n,e[l]);let a=Yh.triangulate(n,s);for(let l=0;l<a.length;l+=3)r.push(a.slice(l,l+3));return r}};function $f(i){let t=i.length;t>2&&i[t-1].equals(i[0])&&i.pop()}function Kf(i,t){for(let e=0;e<t.length;e++)i.push(t[e].x),i.push(t[e].y)}var js=class i extends tn{constructor(t=new Vn([new _t(.5,.5),new _t(-.5,.5),new _t(-.5,-.5),new _t(.5,-.5)]),e={}){super(),this.type="ExtrudeGeometry",this.parameters={shapes:t,options:e},t=Array.isArray(t)?t:[t];let n=this,s=[],r=[];for(let a=0,l=t.length;a<l;a++){let c=t[a];o(c)}this.setAttribute("position",new Ne(s,3)),this.setAttribute("uv",new Ne(r,2)),this.computeVertexNormals();function o(a){let l=[],c=e.curveSegments!==void 0?e.curveSegments:12,h=e.steps!==void 0?e.steps:1,u=e.depth!==void 0?e.depth:1,f=e.bevelEnabled!==void 0?e.bevelEnabled:!0,p=e.bevelThickness!==void 0?e.bevelThickness:.2,g=e.bevelSize!==void 0?e.bevelSize:p-.1,_=e.bevelOffset!==void 0?e.bevelOffset:0,m=e.bevelSegments!==void 0?e.bevelSegments:3,d=e.extrudePath,A=e.UVGenerator!==void 0?e.UVGenerator:H1,v,M=!1,R,T,w,P;d&&(v=d.getSpacedPoints(h),M=!0,f=!1,R=d.computeFrenetFrames(h,!1),T=new Q,w=new Q,P=new Q),f||(m=0,p=0,g=0,_=0);let y=a.extractPoints(c),x=y.shape,N=y.holes;if(!xi.isClockWise(x)){x=x.reverse();for(let W=0,V=N.length;W<V;W++){let S=N[W];xi.isClockWise(S)&&(N[W]=S.reverse())}}let Z=xi.triangulateShape(x,N),$=x;for(let W=0,V=N.length;W<V;W++){let S=N[W];x=x.concat(S)}function ot(W,V,S){return V||console.error("THREE.ExtrudeGeometry: vec does not exist"),W.clone().addScaledVector(V,S)}let j=x.length,ut=Z.length;function G(W,V,S){let et,q,nt,O=W.x-V.x,F=W.y-V.y,ct=S.x-W.x,C=S.y-W.y,b=O*O+F*F,rt=O*C-F*ct;if(Math.abs(rt)>Number.EPSILON){let pt=Math.sqrt(b),St=Math.sqrt(ct*ct+C*C),mt=V.x-F/pt,Vt=V.y+O/pt,Nt=S.x-C/St,Bt=S.y+ct/St,ue=((Nt-mt)*C-(Bt-Vt)*ct)/(O*C-F*ct);et=mt+O*ue-W.x,q=Vt+F*ue-W.y;let Tt=et*et+q*q;if(Tt<=2)return new _t(et,q);nt=Math.sqrt(Tt/2)}else{let pt=!1;O>Number.EPSILON?ct>Number.EPSILON&&(pt=!0):O<-Number.EPSILON?ct<-Number.EPSILON&&(pt=!0):Math.sign(F)===Math.sign(C)&&(pt=!0),pt?(et=-F,q=O,nt=Math.sqrt(b)):(et=O,q=F,nt=Math.sqrt(b/2))}return new _t(et/nt,q/nt)}let Mt=[];for(let W=0,V=$.length,S=V-1,et=W+1;W<V;W++,S++,et++)S===V&&(S=0),et===V&&(et=0),Mt[W]=G($[W],$[S],$[et]);let At=[],Ct,Zt=Mt.concat();for(let W=0,V=N.length;W<V;W++){let S=N[W];Ct=[];for(let et=0,q=S.length,nt=q-1,O=et+1;et<q;et++,nt++,O++)nt===q&&(nt=0),O===q&&(O=0),Ct[et]=G(S[et],S[nt],S[O]);At.push(Ct),Zt=Zt.concat(Ct)}for(let W=0;W<m;W++){let V=W/m,S=p*Math.cos(V*Math.PI/2),et=g*Math.sin(V*Math.PI/2)+_;for(let q=0,nt=$.length;q<nt;q++){let O=ot($[q],Mt[q],et);E(O.x,O.y,-S)}for(let q=0,nt=N.length;q<nt;q++){let O=N[q];Ct=At[q];for(let F=0,ct=O.length;F<ct;F++){let C=ot(O[F],Ct[F],et);E(C.x,C.y,-S)}}}let ee=g+_;for(let W=0;W<j;W++){let V=f?ot(x[W],Zt[W],ee):x[W];M?(w.copy(R.normals[0]).multiplyScalar(V.x),T.copy(R.binormals[0]).multiplyScalar(V.y),P.copy(v[0]).add(w).add(T),E(P.x,P.y,P.z)):E(V.x,V.y,0)}for(let W=1;W<=h;W++)for(let V=0;V<j;V++){let S=f?ot(x[V],Zt[V],ee):x[V];M?(w.copy(R.normals[W]).multiplyScalar(S.x),T.copy(R.binormals[W]).multiplyScalar(S.y),P.copy(v[W]).add(w).add(T),E(P.x,P.y,P.z)):E(S.x,S.y,u/h*W)}for(let W=m-1;W>=0;W--){let V=W/m,S=p*Math.cos(V*Math.PI/2),et=g*Math.sin(V*Math.PI/2)+_;for(let q=0,nt=$.length;q<nt;q++){let O=ot($[q],Mt[q],et);E(O.x,O.y,u+S)}for(let q=0,nt=N.length;q<nt;q++){let O=N[q];Ct=At[q];for(let F=0,ct=O.length;F<ct;F++){let C=ot(O[F],Ct[F],et);M?E(C.x,C.y+v[h-1].y,v[h-1].x+S):E(C.x,C.y,u+S)}}}k(),B();function k(){let W=s.length/3;if(f){let V=0,S=j*V;for(let et=0;et<ut;et++){let q=Z[et];at(q[2]+S,q[1]+S,q[0]+S)}V=h+m*2,S=j*V;for(let et=0;et<ut;et++){let q=Z[et];at(q[0]+S,q[1]+S,q[2]+S)}}else{for(let V=0;V<ut;V++){let S=Z[V];at(S[2],S[1],S[0])}for(let V=0;V<ut;V++){let S=Z[V];at(S[0]+j*h,S[1]+j*h,S[2]+j*h)}}n.addGroup(W,s.length/3-W,0)}function B(){let W=s.length/3,V=0;D($,V),V+=$.length;for(let S=0,et=N.length;S<et;S++){let q=N[S];D(q,V),V+=q.length}n.addGroup(W,s.length/3-W,1)}function D(W,V){let S=W.length;for(;--S>=0;){let et=S,q=S-1;q<0&&(q=W.length-1);for(let nt=0,O=h+m*2;nt<O;nt++){let F=j*nt,ct=j*(nt+1),C=V+et+F,b=V+q+F,rt=V+q+ct,pt=V+et+ct;tt(C,b,rt,pt)}}}function E(W,V,S){l.push(W),l.push(V),l.push(S)}function at(W,V,S){H(W),H(V),H(S);let et=s.length/3,q=A.generateTopUV(n,s,et-3,et-2,et-1);it(q[0]),it(q[1]),it(q[2])}function tt(W,V,S,et){H(W),H(V),H(et),H(V),H(S),H(et);let q=s.length/3,nt=A.generateSideWallUV(n,s,q-6,q-3,q-2,q-1);it(nt[0]),it(nt[1]),it(nt[3]),it(nt[1]),it(nt[2]),it(nt[3])}function H(W){s.push(l[W*3+0]),s.push(l[W*3+1]),s.push(l[W*3+2])}function it(W){r.push(W.x),r.push(W.y)}}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}toJSON(){let t=super.toJSON(),e=this.parameters.shapes,n=this.parameters.options;return z1(e,n,t)}static fromJSON(t,e){let n=[];for(let r=0,o=t.shapes.length;r<o;r++){let a=e[t.shapes[r]];n.push(a)}let s=t.options.extrudePath;return s!==void 0&&(t.options.extrudePath=new vc[s.type]().fromJSON(s)),new i(n,t.options)}},H1={generateTopUV:function(i,t,e,n,s){let r=t[e*3],o=t[e*3+1],a=t[n*3],l=t[n*3+1],c=t[s*3],h=t[s*3+1];return[new _t(r,o),new _t(a,l),new _t(c,h)]},generateSideWallUV:function(i,t,e,n,s,r){let o=t[e*3],a=t[e*3+1],l=t[e*3+2],c=t[n*3],h=t[n*3+1],u=t[n*3+2],f=t[s*3],p=t[s*3+1],g=t[s*3+2],_=t[r*3],m=t[r*3+1],d=t[r*3+2];return Math.abs(a-h)<Math.abs(o-c)?[new _t(o,1-l),new _t(c,1-u),new _t(f,1-g),new _t(_,1-d)]:[new _t(a,1-l),new _t(h,1-u),new _t(p,1-g),new _t(m,1-d)]}};function z1(i,t,e){if(e.shapes=[],Array.isArray(i))for(let n=0,s=i.length;n<s;n++){let r=i[n];e.shapes.push(r.uuid)}else e.shapes.push(i.uuid);return e.options=Object.assign({},t),t.extrudePath!==void 0&&(e.options.extrudePath=t.extrudePath.toJSON()),e}var Jn=class i extends tn{constructor(t=1,e=1,n=1,s=1){super(),this.type="PlaneGeometry",this.parameters={width:t,height:e,widthSegments:n,heightSegments:s};let r=t/2,o=e/2,a=Math.floor(n),l=Math.floor(s),c=a+1,h=l+1,u=t/a,f=e/l,p=[],g=[],_=[],m=[];for(let d=0;d<h;d++){let A=d*f-o;for(let v=0;v<c;v++){let M=v*u-r;g.push(M,-A,0),_.push(0,0,1),m.push(v/a),m.push(1-d/l)}}for(let d=0;d<l;d++)for(let A=0;A<a;A++){let v=A+c*d,M=A+c*(d+1),R=A+1+c*(d+1),T=A+1+c*d;p.push(v,M,T),p.push(M,R,T)}this.setIndex(p),this.setAttribute("position",new Ne(g,3)),this.setAttribute("normal",new Ne(_,3)),this.setAttribute("uv",new Ne(m,2))}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}static fromJSON(t){return new i(t.width,t.height,t.widthSegments,t.heightSegments)}};var Gn=class i extends tn{constructor(t=new Vn([new _t(0,.5),new _t(-.5,-.5),new _t(.5,-.5)]),e=12){super(),this.type="ShapeGeometry",this.parameters={shapes:t,curveSegments:e};let n=[],s=[],r=[],o=[],a=0,l=0;if(Array.isArray(t)===!1)c(t);else for(let h=0;h<t.length;h++)c(t[h]),this.addGroup(a,l,h),a+=l,l=0;this.setIndex(n),this.setAttribute("position",new Ne(s,3)),this.setAttribute("normal",new Ne(r,3)),this.setAttribute("uv",new Ne(o,2));function c(h){let u=s.length/3,f=h.extractPoints(e),p=f.shape,g=f.holes;xi.isClockWise(p)===!1&&(p=p.reverse());for(let m=0,d=g.length;m<d;m++){let A=g[m];xi.isClockWise(A)===!0&&(g[m]=A.reverse())}let _=xi.triangulateShape(p,g);for(let m=0,d=g.length;m<d;m++){let A=g[m];p=p.concat(A)}for(let m=0,d=p.length;m<d;m++){let A=p[m];s.push(A.x,A.y,0),r.push(0,0,1),o.push(A.x,A.y)}for(let m=0,d=_.length;m<d;m++){let A=_[m],v=A[0]+u,M=A[1]+u,R=A[2]+u;n.push(v,M,R),l+=3}}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}toJSON(){let t=super.toJSON(),e=this.parameters.shapes;return V1(e,t)}static fromJSON(t,e){let n=[];for(let s=0,r=t.shapes.length;s<r;s++){let o=e[t.shapes[s]];n.push(o)}return new i(n,t.curveSegments)}};function V1(i,t){if(t.shapes=[],Array.isArray(i))for(let e=0,n=i.length;e<n;e++){let s=i[e];t.shapes.push(s.uuid)}else t.shapes.push(i.uuid);return t}var Ga=class i extends tn{constructor(t=new Ba(new Q(-1,-1,0),new Q(-1,1,0),new Q(1,1,0)),e=64,n=1,s=8,r=!1){super(),this.type="TubeGeometry",this.parameters={path:t,tubularSegments:e,radius:n,radialSegments:s,closed:r};let o=t.computeFrenetFrames(e,r);this.tangents=o.tangents,this.normals=o.normals,this.binormals=o.binormals;let a=new Q,l=new Q,c=new _t,h=new Q,u=[],f=[],p=[],g=[];_(),this.setIndex(g),this.setAttribute("position",new Ne(u,3)),this.setAttribute("normal",new Ne(f,3)),this.setAttribute("uv",new Ne(p,2));function _(){for(let v=0;v<e;v++)m(v);m(r===!1?e:0),A(),d()}function m(v){h=t.getPointAt(v/e,h);let M=o.normals[v],R=o.binormals[v];for(let T=0;T<=s;T++){let w=T/s*Math.PI*2,P=Math.sin(w),y=-Math.cos(w);l.x=y*M.x+P*R.x,l.y=y*M.y+P*R.y,l.z=y*M.z+P*R.z,l.normalize(),f.push(l.x,l.y,l.z),a.x=h.x+n*l.x,a.y=h.y+n*l.y,a.z=h.z+n*l.z,u.push(a.x,a.y,a.z)}}function d(){for(let v=1;v<=e;v++)for(let M=1;M<=s;M++){let R=(s+1)*(v-1)+(M-1),T=(s+1)*v+(M-1),w=(s+1)*v+M,P=(s+1)*(v-1)+M;g.push(R,T,P),g.push(T,w,P)}}function A(){for(let v=0;v<=e;v++)for(let M=0;M<=s;M++)c.x=v/e,c.y=M/s,p.push(c.x,c.y)}}copy(t){return super.copy(t),this.parameters=Object.assign({},t.parameters),this}toJSON(){let t=super.toJSON();return t.path=this.parameters.path.toJSON(),t}static fromJSON(t){return new i(new vc[t.path.type]().fromJSON(t.path),t.tubularSegments,t.radius,t.radialSegments,t.closed)}};var En=class extends Js{constructor(t){super(),this.isMeshStandardMaterial=!0,this.type="MeshStandardMaterial",this.defines={STANDARD:""},this.color=new re(16777215),this.roughness=1,this.metalness=0,this.map=null,this.lightMap=null,this.lightMapIntensity=1,this.aoMap=null,this.aoMapIntensity=1,this.emissive=new re(0),this.emissiveIntensity=1,this.emissiveMap=null,this.bumpMap=null,this.bumpScale=1,this.normalMap=null,this.normalMapType=vu,this.normalScale=new _t(1,1),this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.roughnessMap=null,this.metalnessMap=null,this.alphaMap=null,this.envMap=null,this.envMapRotation=new Kn,this.envMapIntensity=1,this.wireframe=!1,this.wireframeLinewidth=1,this.wireframeLinecap="round",this.wireframeLinejoin="round",this.flatShading=!1,this.fog=!0,this.setValues(t)}copy(t){return super.copy(t),this.defines={STANDARD:""},this.color.copy(t.color),this.roughness=t.roughness,this.metalness=t.metalness,this.map=t.map,this.lightMap=t.lightMap,this.lightMapIntensity=t.lightMapIntensity,this.aoMap=t.aoMap,this.aoMapIntensity=t.aoMapIntensity,this.emissive.copy(t.emissive),this.emissiveMap=t.emissiveMap,this.emissiveIntensity=t.emissiveIntensity,this.bumpMap=t.bumpMap,this.bumpScale=t.bumpScale,this.normalMap=t.normalMap,this.normalMapType=t.normalMapType,this.normalScale.copy(t.normalScale),this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this.roughnessMap=t.roughnessMap,this.metalnessMap=t.metalnessMap,this.alphaMap=t.alphaMap,this.envMap=t.envMap,this.envMapRotation.copy(t.envMapRotation),this.envMapIntensity=t.envMapIntensity,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this.wireframeLinecap=t.wireframeLinecap,this.wireframeLinejoin=t.wireframeLinejoin,this.flatShading=t.flatShading,this.fog=t.fog,this}},Dr=class extends En{constructor(t){super(),this.isMeshPhysicalMaterial=!0,this.defines={STANDARD:"",PHYSICAL:""},this.type="MeshPhysicalMaterial",this.anisotropyRotation=0,this.anisotropyMap=null,this.clearcoatMap=null,this.clearcoatRoughness=0,this.clearcoatRoughnessMap=null,this.clearcoatNormalScale=new _t(1,1),this.clearcoatNormalMap=null,this.ior=1.5,Object.defineProperty(this,"reflectivity",{get:function(){return ye(2.5*(this.ior-1)/(this.ior+1),0,1)},set:function(e){this.ior=(1+.4*e)/(1-.4*e)}}),this.iridescenceMap=null,this.iridescenceIOR=1.3,this.iridescenceThicknessRange=[100,400],this.iridescenceThicknessMap=null,this.sheenColor=new re(0),this.sheenColorMap=null,this.sheenRoughness=1,this.sheenRoughnessMap=null,this.transmissionMap=null,this.thickness=0,this.thicknessMap=null,this.attenuationDistance=1/0,this.attenuationColor=new re(1,1,1),this.specularIntensity=1,this.specularIntensityMap=null,this.specularColor=new re(1,1,1),this.specularColorMap=null,this._anisotropy=0,this._clearcoat=0,this._dispersion=0,this._iridescence=0,this._sheen=0,this._transmission=0,this.setValues(t)}get anisotropy(){return this._anisotropy}set anisotropy(t){this._anisotropy>0!=t>0&&this.version++,this._anisotropy=t}get clearcoat(){return this._clearcoat}set clearcoat(t){this._clearcoat>0!=t>0&&this.version++,this._clearcoat=t}get iridescence(){return this._iridescence}set iridescence(t){this._iridescence>0!=t>0&&this.version++,this._iridescence=t}get dispersion(){return this._dispersion}set dispersion(t){this._dispersion>0!=t>0&&this.version++,this._dispersion=t}get sheen(){return this._sheen}set sheen(t){this._sheen>0!=t>0&&this.version++,this._sheen=t}get transmission(){return this._transmission}set transmission(t){this._transmission>0!=t>0&&this.version++,this._transmission=t}copy(t){return super.copy(t),this.defines={STANDARD:"",PHYSICAL:""},this.anisotropy=t.anisotropy,this.anisotropyRotation=t.anisotropyRotation,this.anisotropyMap=t.anisotropyMap,this.clearcoat=t.clearcoat,this.clearcoatMap=t.clearcoatMap,this.clearcoatRoughness=t.clearcoatRoughness,this.clearcoatRoughnessMap=t.clearcoatRoughnessMap,this.clearcoatNormalMap=t.clearcoatNormalMap,this.clearcoatNormalScale.copy(t.clearcoatNormalScale),this.dispersion=t.dispersion,this.ior=t.ior,this.iridescence=t.iridescence,this.iridescenceMap=t.iridescenceMap,this.iridescenceIOR=t.iridescenceIOR,this.iridescenceThicknessRange=[...t.iridescenceThicknessRange],this.iridescenceThicknessMap=t.iridescenceThicknessMap,this.sheen=t.sheen,this.sheenColor.copy(t.sheenColor),this.sheenColorMap=t.sheenColorMap,this.sheenRoughness=t.sheenRoughness,this.sheenRoughnessMap=t.sheenRoughnessMap,this.transmission=t.transmission,this.transmissionMap=t.transmissionMap,this.thickness=t.thickness,this.thicknessMap=t.thicknessMap,this.attenuationDistance=t.attenuationDistance,this.attenuationColor.copy(t.attenuationColor),this.specularIntensity=t.specularIntensity,this.specularIntensityMap=t.specularIntensityMap,this.specularColor.copy(t.specularColor),this.specularColorMap=t.specularColorMap,this}};var xc=class extends Js{constructor(t){super(),this.isMeshDepthMaterial=!0,this.type="MeshDepthMaterial",this.depthPacking=Ud,this.map=null,this.alphaMap=null,this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.wireframe=!1,this.wireframeLinewidth=1,this.setValues(t)}copy(t){return super.copy(t),this.depthPacking=t.depthPacking,this.map=t.map,this.alphaMap=t.alphaMap,this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this.wireframe=t.wireframe,this.wireframeLinewidth=t.wireframeLinewidth,this}},Mc=class extends Js{constructor(t){super(),this.isMeshDistanceMaterial=!0,this.type="MeshDistanceMaterial",this.map=null,this.alphaMap=null,this.displacementMap=null,this.displacementScale=1,this.displacementBias=0,this.setValues(t)}copy(t){return super.copy(t),this.map=t.map,this.alphaMap=t.alphaMap,this.displacementMap=t.displacementMap,this.displacementScale=t.displacementScale,this.displacementBias=t.displacementBias,this}};function ic(i,t,e){return!i||!e&&i.constructor===t?i:typeof t.BYTES_PER_ELEMENT=="number"?new t(i):Array.prototype.slice.call(i)}function Q1(i){return ArrayBuffer.isView(i)&&!(i instanceof DataView)}var Nr=class{constructor(t,e,n,s){this.parameterPositions=t,this._cachedIndex=0,this.resultBuffer=s!==void 0?s:new e.constructor(n),this.sampleValues=e,this.valueSize=n,this.settings=null,this.DefaultSettings_={}}evaluate(t){let e=this.parameterPositions,n=this._cachedIndex,s=e[n],r=e[n-1];n:{t:{let o;e:{i:if(!(t<s)){for(let a=n+2;;){if(s===void 0){if(t<r)break i;return n=e.length,this._cachedIndex=n,this.copySampleValue_(n-1)}if(n===a)break;if(r=s,s=e[++n],t<s)break t}o=e.length;break e}if(!(t>=r)){let a=e[1];t<a&&(n=2,r=a);for(let l=n-2;;){if(r===void 0)return this._cachedIndex=0,this.copySampleValue_(0);if(n===l)break;if(s=r,r=e[--n-1],t>=r)break t}o=n,n=0;break e}break n}for(;n<o;){let a=n+o>>>1;t<e[a]?o=a:n=a+1}if(s=e[n],r=e[n-1],r===void 0)return this._cachedIndex=0,this.copySampleValue_(0);if(s===void 0)return n=e.length,this._cachedIndex=n,this.copySampleValue_(n-1)}this._cachedIndex=n,this.intervalChanged_(n,r,s)}return this.interpolate_(n,r,t,s)}getSettings_(){return this.settings||this.DefaultSettings_}copySampleValue_(t){let e=this.resultBuffer,n=this.sampleValues,s=this.valueSize,r=t*s;for(let o=0;o!==s;++o)e[o]=n[r+o];return e}interpolate_(){throw new Error("call to abstract method")}intervalChanged_(){}},Sc=class extends Nr{constructor(t,e,n,s){super(t,e,n,s),this._weightPrev=-0,this._offsetPrev=-0,this._weightNext=-0,this._offsetNext=-0,this.DefaultSettings_={endingStart:Qh,endingEnd:Qh}}intervalChanged_(t,e,n){let s=this.parameterPositions,r=t-2,o=t+1,a=s[r],l=s[o];if(a===void 0)switch(this.getSettings_().endingStart){case Gh:r=t,a=2*e-n;break;case Wh:r=s.length-2,a=e+s[r]-s[r+1];break;default:r=t,a=n}if(l===void 0)switch(this.getSettings_().endingEnd){case Gh:o=t,l=2*n-e;break;case Wh:o=1,l=n+s[1]-s[0];break;default:o=t-1,l=e}let c=(n-e)*.5,h=this.valueSize;this._weightPrev=c/(e-a),this._weightNext=c/(l-n),this._offsetPrev=r*h,this._offsetNext=o*h}interpolate_(t,e,n,s){let r=this.resultBuffer,o=this.sampleValues,a=this.valueSize,l=t*a,c=l-a,h=this._offsetPrev,u=this._offsetNext,f=this._weightPrev,p=this._weightNext,g=(n-e)/(s-e),_=g*g,m=_*g,d=-f*m+2*f*_-f*g,A=(1+f)*m+(-1.5-2*f)*_+(-.5+f)*g+1,v=(-1-p)*m+(1.5+p)*_+.5*g,M=p*m-p*_;for(let R=0;R!==a;++R)r[R]=d*o[h+R]+A*o[c+R]+v*o[l+R]+M*o[u+R];return r}},bc=class extends Nr{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t,e,n,s){let r=this.resultBuffer,o=this.sampleValues,a=this.valueSize,l=t*a,c=l-a,h=(n-e)/(s-e),u=1-h;for(let f=0;f!==a;++f)r[f]=o[c+f]*u+o[l+f]*h;return r}},wc=class extends Nr{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t){return this.copySampleValue_(t-1)}},Si=class{constructor(t,e,n,s){if(t===void 0)throw new Error("THREE.KeyframeTrack: track name is undefined");if(e===void 0||e.length===0)throw new Error("THREE.KeyframeTrack: no keyframes in track named "+t);this.name=t,this.times=ic(e,this.TimeBufferType),this.values=ic(n,this.ValueBufferType),this.setInterpolation(s||this.DefaultInterpolation)}static toJSON(t){let e=t.constructor,n;if(e.toJSON!==this.toJSON)n=e.toJSON(t);else{n={name:t.name,times:ic(t.times,Array),values:ic(t.values,Array)};let s=t.getInterpolation();s!==t.DefaultInterpolation&&(n.interpolation=s)}return n.type=t.ValueTypeName,n}InterpolantFactoryMethodDiscrete(t){return new wc(this.times,this.values,this.getValueSize(),t)}InterpolantFactoryMethodLinear(t){return new bc(this.times,this.values,this.getValueSize(),t)}InterpolantFactoryMethodSmooth(t){return new Sc(this.times,this.values,this.getValueSize(),t)}setInterpolation(t){let e;switch(t){case wa:e=this.InterpolantFactoryMethodDiscrete;break;case lc:e=this.InterpolantFactoryMethodLinear;break;case sc:e=this.InterpolantFactoryMethodSmooth;break}if(e===void 0){let n="unsupported interpolation for "+this.ValueTypeName+" keyframe track named "+this.name;if(this.createInterpolant===void 0)if(t!==this.DefaultInterpolation)this.setInterpolation(this.DefaultInterpolation);else throw new Error(n);return console.warn("THREE.KeyframeTrack:",n),this}return this.createInterpolant=e,this}getInterpolation(){switch(this.createInterpolant){case this.InterpolantFactoryMethodDiscrete:return wa;case this.InterpolantFactoryMethodLinear:return lc;case this.InterpolantFactoryMethodSmooth:return sc}}getValueSize(){return this.values.length/this.times.length}shift(t){if(t!==0){let e=this.times;for(let n=0,s=e.length;n!==s;++n)e[n]+=t}return this}scale(t){if(t!==1){let e=this.times;for(let n=0,s=e.length;n!==s;++n)e[n]*=t}return this}trim(t,e){let n=this.times,s=n.length,r=0,o=s-1;for(;r!==s&&n[r]<t;)++r;for(;o!==-1&&n[o]>e;)--o;if(++o,r!==0||o!==s){r>=o&&(o=Math.max(o,1),r=o-1);let a=this.getValueSize();this.times=n.slice(r,o),this.values=this.values.slice(r*a,o*a)}return this}validate(){let t=!0,e=this.getValueSize();e-Math.floor(e)!==0&&(console.error("THREE.KeyframeTrack: Invalid value size in track.",this),t=!1);let n=this.times,s=this.values,r=n.length;r===0&&(console.error("THREE.KeyframeTrack: Track is empty.",this),t=!1);let o=null;for(let a=0;a!==r;a++){let l=n[a];if(typeof l=="number"&&isNaN(l)){console.error("THREE.KeyframeTrack: Time is not a valid number.",this,a,l),t=!1;break}if(o!==null&&o>l){console.error("THREE.KeyframeTrack: Out of order keys.",this,a,l,o),t=!1;break}o=l}if(s!==void 0&&Q1(s))for(let a=0,l=s.length;a!==l;++a){let c=s[a];if(isNaN(c)){console.error("THREE.KeyframeTrack: Value is not a valid number.",this,a,c),t=!1;break}}return t}optimize(){let t=this.times.slice(),e=this.values.slice(),n=this.getValueSize(),s=this.getInterpolation()===sc,r=t.length-1,o=1;for(let a=1;a<r;++a){let l=!1,c=t[a],h=t[a+1];if(c!==h&&(a!==1||c!==t[0]))if(s)l=!0;else{let u=a*n,f=u-n,p=u+n;for(let g=0;g!==n;++g){let _=e[u+g];if(_!==e[f+g]||_!==e[p+g]){l=!0;break}}}if(l){if(a!==o){t[o]=t[a];let u=a*n,f=o*n;for(let p=0;p!==n;++p)e[f+p]=e[u+p]}++o}}if(r>0){t[o]=t[r];for(let a=r*n,l=o*n,c=0;c!==n;++c)e[l+c]=e[a+c];++o}return o!==t.length?(this.times=t.slice(0,o),this.values=e.slice(0,o*n)):(this.times=t,this.values=e),this}clone(){let t=this.times.slice(),e=this.values.slice(),n=this.constructor,s=new n(this.name,t,e);return s.createInterpolant=this.createInterpolant,s}};Si.prototype.TimeBufferType=Float32Array;Si.prototype.ValueBufferType=Float32Array;Si.prototype.DefaultInterpolation=lc;var tr=class extends Si{constructor(t,e,n){super(t,e,n)}};tr.prototype.ValueTypeName="bool";tr.prototype.ValueBufferType=Array;tr.prototype.DefaultInterpolation=wa;tr.prototype.InterpolantFactoryMethodLinear=void 0;tr.prototype.InterpolantFactoryMethodSmooth=void 0;var Ec=class extends Si{};Ec.prototype.ValueTypeName="color";var Tc=class extends Si{};Tc.prototype.ValueTypeName="number";var Ac=class extends Nr{constructor(t,e,n,s){super(t,e,n,s)}interpolate_(t,e,n,s){let r=this.resultBuffer,o=this.sampleValues,a=this.valueSize,l=(n-e)/(s-e),c=t*a;for(let h=c+a;c!==h;c+=4)$n.slerpFlat(r,0,o,c-a,o,c,l);return r}},Wa=class extends Si{InterpolantFactoryMethodLinear(t){return new Ac(this.times,this.values,this.getValueSize(),t)}};Wa.prototype.ValueTypeName="quaternion";Wa.prototype.InterpolantFactoryMethodSmooth=void 0;var er=class extends Si{constructor(t,e,n){super(t,e,n)}};er.prototype.ValueTypeName="string";er.prototype.ValueBufferType=Array;er.prototype.DefaultInterpolation=wa;er.prototype.InterpolantFactoryMethodLinear=void 0;er.prototype.InterpolantFactoryMethodSmooth=void 0;var Rc=class extends Si{};Rc.prototype.ValueTypeName="vector";var Kh={enabled:!1,files:{},add:function(i,t){this.enabled!==!1&&(this.files[i]=t)},get:function(i){if(this.enabled!==!1)return this.files[i]},remove:function(i){delete this.files[i]},clear:function(){this.files={}}},Cc=class{constructor(t,e,n){let s=this,r=!1,o=0,a=0,l,c=[];this.onStart=void 0,this.onLoad=t,this.onProgress=e,this.onError=n,this.itemStart=function(h){a++,r===!1&&s.onStart!==void 0&&s.onStart(h,o,a),r=!0},this.itemEnd=function(h){o++,s.onProgress!==void 0&&s.onProgress(h,o,a),o===a&&(r=!1,s.onLoad!==void 0&&s.onLoad())},this.itemError=function(h){s.onError!==void 0&&s.onError(h)},this.resolveURL=function(h){return l?l(h):h},this.setURLModifier=function(h){return l=h,this},this.addHandler=function(h,u){return c.push(h,u),this},this.removeHandler=function(h){let u=c.indexOf(h);return u!==-1&&c.splice(u,2),this},this.getHandler=function(h){for(let u=0,f=c.length;u<f;u+=2){let p=c[u],g=c[u+1];if(p.global&&(p.lastIndex=0),p.test(h))return g}return null}}},tp=new Cc,Ur=class{constructor(t){this.manager=t!==void 0?t:tp,this.crossOrigin="anonymous",this.withCredentials=!1,this.path="",this.resourcePath="",this.requestHeader={}}load(){}loadAsync(t,e){let n=this;return new Promise(function(s,r){n.load(t,s,e,r)})}parse(){}setCrossOrigin(t){return this.crossOrigin=t,this}setWithCredentials(t){return this.withCredentials=t,this}setPath(t){return this.path=t,this}setResourcePath(t){return this.resourcePath=t,this}setRequestHeader(t){return this.requestHeader=t,this}};Ur.DEFAULT_MATERIAL_NAME="__DEFAULT";var Ms={},Jh=class extends Error{constructor(t,e){super(t),this.response=e}},Xa=class extends Ur{constructor(t){super(t)}load(t,e,n,s){t===void 0&&(t=""),this.path!==void 0&&(t=this.path+t),t=this.manager.resolveURL(t);let r=Kh.get(t);if(r!==void 0)return this.manager.itemStart(t),setTimeout(()=>{e&&e(r),this.manager.itemEnd(t)},0),r;if(Ms[t]!==void 0){Ms[t].push({onLoad:e,onProgress:n,onError:s});return}Ms[t]=[],Ms[t].push({onLoad:e,onProgress:n,onError:s});let o=new Request(t,{headers:new Headers(this.requestHeader),credentials:this.withCredentials?"include":"same-origin"}),a=this.mimeType,l=this.responseType;fetch(o).then(c=>{if(c.status===200||c.status===0){if(c.status===0&&console.warn("THREE.FileLoader: HTTP Status 0 received."),typeof ReadableStream>"u"||c.body===void 0||c.body.getReader===void 0)return c;let h=Ms[t],u=c.body.getReader(),f=c.headers.get("X-File-Size")||c.headers.get("Content-Length"),p=f?parseInt(f):0,g=p!==0,_=0,m=new ReadableStream({start(d){A();function A(){u.read().then(({done:v,value:M})=>{if(v)d.close();else{_+=M.byteLength;let R=new ProgressEvent("progress",{lengthComputable:g,loaded:_,total:p});for(let T=0,w=h.length;T<w;T++){let P=h[T];P.onProgress&&P.onProgress(R)}d.enqueue(M),A()}},v=>{d.error(v)})}}});return new Response(m)}else throw new Jh(`fetch for "${c.url}" responded with ${c.status}: ${c.statusText}`,c)}).then(c=>{switch(l){case"arraybuffer":return c.arrayBuffer();case"blob":return c.blob();case"document":return c.text().then(h=>new DOMParser().parseFromString(h,a));case"json":return c.json();default:if(a===void 0)return c.text();{let u=/charset="?([^;"\s]*)"?/i.exec(a),f=u&&u[1]?u[1].toLowerCase():void 0,p=new TextDecoder(f);return c.arrayBuffer().then(g=>p.decode(g))}}}).then(c=>{Kh.add(t,c);let h=Ms[t];delete Ms[t];for(let u=0,f=h.length;u<f;u++){let p=h[u];p.onLoad&&p.onLoad(c)}}).catch(c=>{let h=Ms[t];if(h===void 0)throw this.manager.itemError(t),c;delete Ms[t];for(let u=0,f=h.length;u<f;u++){let p=h[u];p.onError&&p.onError(c)}this.manager.itemError(t)}).finally(()=>{this.manager.itemEnd(t)}),this.manager.itemStart(t)}setResponseType(t){return this.responseType=t,this}setMimeType(t){return this.mimeType=t,this}};var qa=class extends hn{constructor(t,e=1){super(),this.isLight=!0,this.type="Light",this.color=new re(t),this.intensity=e}dispose(){}copy(t,e){return super.copy(t,e),this.color.copy(t.color),this.intensity=t.intensity,this}toJSON(t){let e=super.toJSON(t);return e.object.color=this.color.getHex(),e.object.intensity=this.intensity,this.groundColor!==void 0&&(e.object.groundColor=this.groundColor.getHex()),this.distance!==void 0&&(e.object.distance=this.distance),this.angle!==void 0&&(e.object.angle=this.angle),this.decay!==void 0&&(e.object.decay=this.decay),this.penumbra!==void 0&&(e.object.penumbra=this.penumbra),this.shadow!==void 0&&(e.object.shadow=this.shadow.toJSON()),this.target!==void 0&&(e.object.target=this.target.uuid),e}};var zh=new Oe,Jf=new Q,jf=new Q,Ic=class{constructor(t){this.camera=t,this.intensity=1,this.bias=0,this.normalBias=0,this.radius=1,this.blurSamples=8,this.mapSize=new _t(512,512),this.map=null,this.mapPass=null,this.matrix=new Oe,this.autoUpdate=!0,this.needsUpdate=!1,this._frustum=new Do,this._frameExtents=new _t(1,1),this._viewportCount=1,this._viewports=[new Re(0,0,1,1)]}getViewportCount(){return this._viewportCount}getFrustum(){return this._frustum}updateMatrices(t){let e=this.camera,n=this.matrix;Jf.setFromMatrixPosition(t.matrixWorld),e.position.copy(Jf),jf.setFromMatrixPosition(t.target.matrixWorld),e.lookAt(jf),e.updateMatrixWorld(),zh.multiplyMatrices(e.projectionMatrix,e.matrixWorldInverse),this._frustum.setFromProjectionMatrix(zh),n.set(.5,0,0,.5,0,.5,0,.5,0,0,.5,.5,0,0,0,1),n.multiply(zh)}getViewport(t){return this._viewports[t]}getFrameExtents(){return this._frameExtents}dispose(){this.map&&this.map.dispose(),this.mapPass&&this.mapPass.dispose()}copy(t){return this.camera=t.camera.clone(),this.intensity=t.intensity,this.bias=t.bias,this.radius=t.radius,this.mapSize.copy(t.mapSize),this}clone(){return new this.constructor().copy(this)}toJSON(){let t={};return this.intensity!==1&&(t.intensity=this.intensity),this.bias!==0&&(t.bias=this.bias),this.normalBias!==0&&(t.normalBias=this.normalBias),this.radius!==1&&(t.radius=this.radius),(this.mapSize.x!==512||this.mapSize.y!==512)&&(t.mapSize=this.mapSize.toArray()),t.camera=this.camera.toJSON(!1).object,delete t.camera.matrix,t}};var td=new Oe,_a=new Q,Vh=new Q,jh=class extends Ic{constructor(){super(new In(90,1,.5,500)),this.isPointLightShadow=!0,this._frameExtents=new _t(4,2),this._viewportCount=6,this._viewports=[new Re(2,1,1,1),new Re(0,1,1,1),new Re(3,1,1,1),new Re(1,1,1,1),new Re(3,0,1,1),new Re(1,0,1,1)],this._cubeDirections=[new Q(1,0,0),new Q(-1,0,0),new Q(0,0,1),new Q(0,0,-1),new Q(0,1,0),new Q(0,-1,0)],this._cubeUps=[new Q(0,1,0),new Q(0,1,0),new Q(0,1,0),new Q(0,1,0),new Q(0,0,1),new Q(0,0,-1)]}updateMatrices(t,e=0){let n=this.camera,s=this.matrix,r=t.distance||n.far;r!==n.far&&(n.far=r,n.updateProjectionMatrix()),_a.setFromMatrixPosition(t.matrixWorld),n.position.copy(_a),Vh.copy(n.position),Vh.add(this._cubeDirections[e]),n.up.copy(this._cubeUps[e]),n.lookAt(Vh),n.updateMatrixWorld(),s.makeTranslation(-_a.x,-_a.y,-_a.z),td.multiplyMatrices(n.projectionMatrix,n.matrixWorldInverse),this._frustum.setFromProjectionMatrix(td)}},Fr=class extends qa{constructor(t,e,n=0,s=2){super(t,e),this.isPointLight=!0,this.type="PointLight",this.distance=n,this.decay=s,this.shadow=new jh}get power(){return this.intensity*4*Math.PI}set power(t){this.intensity=t/(4*Math.PI)}dispose(){this.shadow.dispose()}copy(t,e){return super.copy(t,e),this.distance=t.distance,this.decay=t.decay,this.shadow=t.shadow.clone(),this}},Ya=class extends Pr{constructor(t=-1,e=1,n=1,s=-1,r=.1,o=2e3){super(),this.isOrthographicCamera=!0,this.type="OrthographicCamera",this.zoom=1,this.view=null,this.left=t,this.right=e,this.top=n,this.bottom=s,this.near=r,this.far=o,this.updateProjectionMatrix()}copy(t,e){return super.copy(t,e),this.left=t.left,this.right=t.right,this.top=t.top,this.bottom=t.bottom,this.near=t.near,this.far=t.far,this.zoom=t.zoom,this.view=t.view===null?null:Object.assign({},t.view),this}setViewOffset(t,e,n,s,r,o){this.view===null&&(this.view={enabled:!0,fullWidth:1,fullHeight:1,offsetX:0,offsetY:0,width:1,height:1}),this.view.enabled=!0,this.view.fullWidth=t,this.view.fullHeight=e,this.view.offsetX=n,this.view.offsetY=s,this.view.width=r,this.view.height=o,this.updateProjectionMatrix()}clearViewOffset(){this.view!==null&&(this.view.enabled=!1),this.updateProjectionMatrix()}updateProjectionMatrix(){let t=(this.right-this.left)/(2*this.zoom),e=(this.top-this.bottom)/(2*this.zoom),n=(this.right+this.left)/2,s=(this.top+this.bottom)/2,r=n-t,o=n+t,a=s+e,l=s-e;if(this.view!==null&&this.view.enabled){let c=(this.right-this.left)/this.view.fullWidth/this.zoom,h=(this.top-this.bottom)/this.view.fullHeight/this.zoom;r+=c*this.view.offsetX,o=r+c*this.view.width,a-=h*this.view.offsetY,l=a-h*this.view.height}this.projectionMatrix.makeOrthographic(r,o,a,l,this.near,this.far,this.coordinateSystem),this.projectionMatrixInverse.copy(this.projectionMatrix).invert()}toJSON(t){let e=super.toJSON(t);return e.object.zoom=this.zoom,e.object.left=this.left,e.object.right=this.right,e.object.top=this.top,e.object.bottom=this.bottom,e.object.near=this.near,e.object.far=this.far,this.view!==null&&(e.object.view=Object.assign({},this.view)),e}},tu=class extends Ic{constructor(){super(new Ya(-5,5,5,-5,.5,500)),this.isDirectionalLightShadow=!0}},Oo=class extends qa{constructor(t,e){super(t,e),this.isDirectionalLight=!0,this.type="DirectionalLight",this.position.copy(hn.DEFAULT_UP),this.updateMatrix(),this.target=new hn,this.shadow=new tu}dispose(){this.shadow.dispose()}copy(t){return super.copy(t),this.target=t.target.clone(),this.shadow=t.shadow.clone(),this}};var Pc=class extends In{constructor(t=[]){super(),this.isArrayCamera=!0,this.cameras=t,this.index=0}};var Tu="\\[\\]\\.:\\/",G1=new RegExp("["+Tu+"]","g"),Au="[^"+Tu+"]",W1="[^"+Tu.replace("\\.","")+"]",X1=/((?:WC+[\/:])*)/.source.replace("WC",Au),q1=/(WCOD+)?/.source.replace("WCOD",W1),Y1=/(?:\.(WC+)(?:\[(.+)\])?)?/.source.replace("WC",Au),Z1=/\.(WC+)(?:\[(.+)\])?/.source.replace("WC",Au),$1=new RegExp("^"+X1+q1+Y1+Z1+"$"),K1=["material","materials","bones","map"],eu=class{constructor(t,e,n){let s=n||We.parseTrackName(e);this._targetGroup=t,this._bindings=t.subscribe_(e,s)}getValue(t,e){this.bind();let n=this._targetGroup.nCachedObjects_,s=this._bindings[n];s!==void 0&&s.getValue(t,e)}setValue(t,e){let n=this._bindings;for(let s=this._targetGroup.nCachedObjects_,r=n.length;s!==r;++s)n[s].setValue(t,e)}bind(){let t=this._bindings;for(let e=this._targetGroup.nCachedObjects_,n=t.length;e!==n;++e)t[e].bind()}unbind(){let t=this._bindings;for(let e=this._targetGroup.nCachedObjects_,n=t.length;e!==n;++e)t[e].unbind()}},We=class i{constructor(t,e,n){this.path=e,this.parsedPath=n||i.parseTrackName(e),this.node=i.findNode(t,this.parsedPath.nodeName),this.rootNode=t,this.getValue=this._getValue_unbound,this.setValue=this._setValue_unbound}static create(t,e,n){return t&&t.isAnimationObjectGroup?new i.Composite(t,e,n):new i(t,e,n)}static sanitizeNodeName(t){return t.replace(/\s/g,"_").replace(G1,"")}static parseTrackName(t){let e=$1.exec(t);if(e===null)throw new Error("PropertyBinding: Cannot parse trackName: "+t);let n={nodeName:e[2],objectName:e[3],objectIndex:e[4],propertyName:e[5],propertyIndex:e[6]},s=n.nodeName&&n.nodeName.lastIndexOf(".");if(s!==void 0&&s!==-1){let r=n.nodeName.substring(s+1);K1.indexOf(r)!==-1&&(n.nodeName=n.nodeName.substring(0,s),n.objectName=r)}if(n.propertyName===null||n.propertyName.length===0)throw new Error("PropertyBinding: can not parse propertyName from trackName: "+t);return n}static findNode(t,e){if(e===void 0||e===""||e==="."||e===-1||e===t.name||e===t.uuid)return t;if(t.skeleton){let n=t.skeleton.getBoneByName(e);if(n!==void 0)return n}if(t.children){let n=function(r){for(let o=0;o<r.length;o++){let a=r[o];if(a.name===e||a.uuid===e)return a;let l=n(a.children);if(l)return l}return null},s=n(t.children);if(s)return s}return null}_getValue_unavailable(){}_setValue_unavailable(){}_getValue_direct(t,e){t[e]=this.targetObject[this.propertyName]}_getValue_array(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)t[e++]=n[s]}_getValue_arrayElement(t,e){t[e]=this.resolvedProperty[this.propertyIndex]}_getValue_toArray(t,e){this.resolvedProperty.toArray(t,e)}_setValue_direct(t,e){this.targetObject[this.propertyName]=t[e]}_setValue_direct_setNeedsUpdate(t,e){this.targetObject[this.propertyName]=t[e],this.targetObject.needsUpdate=!0}_setValue_direct_setMatrixWorldNeedsUpdate(t,e){this.targetObject[this.propertyName]=t[e],this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_array(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++]}_setValue_array_setNeedsUpdate(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++];this.targetObject.needsUpdate=!0}_setValue_array_setMatrixWorldNeedsUpdate(t,e){let n=this.resolvedProperty;for(let s=0,r=n.length;s!==r;++s)n[s]=t[e++];this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_arrayElement(t,e){this.resolvedProperty[this.propertyIndex]=t[e]}_setValue_arrayElement_setNeedsUpdate(t,e){this.resolvedProperty[this.propertyIndex]=t[e],this.targetObject.needsUpdate=!0}_setValue_arrayElement_setMatrixWorldNeedsUpdate(t,e){this.resolvedProperty[this.propertyIndex]=t[e],this.targetObject.matrixWorldNeedsUpdate=!0}_setValue_fromArray(t,e){this.resolvedProperty.fromArray(t,e)}_setValue_fromArray_setNeedsUpdate(t,e){this.resolvedProperty.fromArray(t,e),this.targetObject.needsUpdate=!0}_setValue_fromArray_setMatrixWorldNeedsUpdate(t,e){this.resolvedProperty.fromArray(t,e),this.targetObject.matrixWorldNeedsUpdate=!0}_getValue_unbound(t,e){this.bind(),this.getValue(t,e)}_setValue_unbound(t,e){this.bind(),this.setValue(t,e)}bind(){let t=this.node,e=this.parsedPath,n=e.objectName,s=e.propertyName,r=e.propertyIndex;if(t||(t=i.findNode(this.rootNode,e.nodeName),this.node=t),this.getValue=this._getValue_unavailable,this.setValue=this._setValue_unavailable,!t){console.warn("THREE.PropertyBinding: No target node found for track: "+this.path+".");return}if(n){let c=e.objectIndex;switch(n){case"materials":if(!t.material){console.error("THREE.PropertyBinding: Can not bind to material as node does not have a material.",this);return}if(!t.material.materials){console.error("THREE.PropertyBinding: Can not bind to material.materials as node.material does not have a materials array.",this);return}t=t.material.materials;break;case"bones":if(!t.skeleton){console.error("THREE.PropertyBinding: Can not bind to bones as node does not have a skeleton.",this);return}t=t.skeleton.bones;for(let h=0;h<t.length;h++)if(t[h].name===c){c=h;break}break;case"map":if("map"in t){t=t.map;break}if(!t.material){console.error("THREE.PropertyBinding: Can not bind to material as node does not have a material.",this);return}if(!t.material.map){console.error("THREE.PropertyBinding: Can not bind to material.map as node.material does not have a map.",this);return}t=t.material.map;break;default:if(t[n]===void 0){console.error("THREE.PropertyBinding: Can not bind to objectName of node undefined.",this);return}t=t[n]}if(c!==void 0){if(t[c]===void 0){console.error("THREE.PropertyBinding: Trying to bind to objectIndex of objectName, but is undefined.",this,t);return}t=t[c]}}let o=t[s];if(o===void 0){let c=e.nodeName;console.error("THREE.PropertyBinding: Trying to update property for track: "+c+"."+s+" but it wasn't found.",t);return}let a=this.Versioning.None;this.targetObject=t,t.isMaterial===!0?a=this.Versioning.NeedsUpdate:t.isObject3D===!0&&(a=this.Versioning.MatrixWorldNeedsUpdate);let l=this.BindingType.Direct;if(r!==void 0){if(s==="morphTargetInfluences"){if(!t.geometry){console.error("THREE.PropertyBinding: Can not bind to morphTargetInfluences because node does not have a geometry.",this);return}if(!t.geometry.morphAttributes){console.error("THREE.PropertyBinding: Can not bind to morphTargetInfluences because node does not have a geometry.morphAttributes.",this);return}t.morphTargetDictionary[r]!==void 0&&(r=t.morphTargetDictionary[r])}l=this.BindingType.ArrayElement,this.resolvedProperty=o,this.propertyIndex=r}else o.fromArray!==void 0&&o.toArray!==void 0?(l=this.BindingType.HasFromToArray,this.resolvedProperty=o):Array.isArray(o)?(l=this.BindingType.EntireArray,this.resolvedProperty=o):this.propertyName=s;this.getValue=this.GetterByBindingType[l],this.setValue=this.SetterByBindingTypeAndVersioning[l][a]}unbind(){this.node=null,this.getValue=this._getValue_unbound,this.setValue=this._setValue_unbound}};We.Composite=eu;We.prototype.BindingType={Direct:0,EntireArray:1,ArrayElement:2,HasFromToArray:3};We.prototype.Versioning={None:0,NeedsUpdate:1,MatrixWorldNeedsUpdate:2};We.prototype.GetterByBindingType=[We.prototype._getValue_direct,We.prototype._getValue_array,We.prototype._getValue_arrayElement,We.prototype._getValue_toArray];We.prototype.SetterByBindingTypeAndVersioning=[[We.prototype._setValue_direct,We.prototype._setValue_direct_setNeedsUpdate,We.prototype._setValue_direct_setMatrixWorldNeedsUpdate],[We.prototype._setValue_array,We.prototype._setValue_array_setNeedsUpdate,We.prototype._setValue_array_setMatrixWorldNeedsUpdate],[We.prototype._setValue_arrayElement,We.prototype._setValue_arrayElement_setNeedsUpdate,We.prototype._setValue_arrayElement_setMatrixWorldNeedsUpdate],[We.prototype._setValue_fromArray,We.prototype._setValue_fromArray_setNeedsUpdate,We.prototype._setValue_fromArray_setMatrixWorldNeedsUpdate]];var Px=new Float32Array(1);var ed=new Oe,Za=class{constructor(t,e,n=0,s=1/0){this.ray=new Ca(t,e),this.near=n,this.far=s,this.camera=null,this.layers=new Io,this.params={Mesh:{},Line:{threshold:1},LOD:{},Points:{threshold:1},Sprite:{}}}set(t,e){this.ray.set(t,e)}setFromCamera(t,e){e.isPerspectiveCamera?(this.ray.origin.setFromMatrixPosition(e.matrixWorld),this.ray.direction.set(t.x,t.y,.5).unproject(e).sub(this.ray.origin).normalize(),this.camera=e):e.isOrthographicCamera?(this.ray.origin.set(t.x,t.y,(e.near+e.far)/(e.near-e.far)).unproject(e),this.ray.direction.set(0,0,-1).transformDirection(e.matrixWorld),this.camera=e):console.error("THREE.Raycaster: Unsupported camera type: "+e.type)}setFromXRController(t){return ed.identity().extractRotation(t.matrixWorld),this.ray.origin.setFromMatrixPosition(t.matrixWorld),this.ray.direction.set(0,0,-1).applyMatrix4(ed),this}intersectObject(t,e=!0,n=[]){return nu(t,this,n,e),n.sort(nd),n}intersectObjects(t,e=!0,n=[]){for(let s=0,r=t.length;s<r;s++)nu(t[s],this,n,e);return n.sort(nd),n}};function nd(i,t){return i.distance-t.distance}function nu(i,t,e,n){let s=!0;if(i.layers.test(t.layers)&&i.raycast(t,e)===!1&&(s=!1),s===!0&&n===!0){let r=i.children;for(let o=0,a=r.length;o<a;o++)nu(r[o],t,e,!0)}}var id=new _t,$a=class{constructor(t=new _t(1/0,1/0),e=new _t(-1/0,-1/0)){this.isBox2=!0,this.min=t,this.max=e}set(t,e){return this.min.copy(t),this.max.copy(e),this}setFromPoints(t){this.makeEmpty();for(let e=0,n=t.length;e<n;e++)this.expandByPoint(t[e]);return this}setFromCenterAndSize(t,e){let n=id.copy(e).multiplyScalar(.5);return this.min.copy(t).sub(n),this.max.copy(t).add(n),this}clone(){return new this.constructor().copy(this)}copy(t){return this.min.copy(t.min),this.max.copy(t.max),this}makeEmpty(){return this.min.x=this.min.y=1/0,this.max.x=this.max.y=-1/0,this}isEmpty(){return this.max.x<this.min.x||this.max.y<this.min.y}getCenter(t){return this.isEmpty()?t.set(0,0):t.addVectors(this.min,this.max).multiplyScalar(.5)}getSize(t){return this.isEmpty()?t.set(0,0):t.subVectors(this.max,this.min)}expandByPoint(t){return this.min.min(t),this.max.max(t),this}expandByVector(t){return this.min.sub(t),this.max.add(t),this}expandByScalar(t){return this.min.addScalar(-t),this.max.addScalar(t),this}containsPoint(t){return t.x>=this.min.x&&t.x<=this.max.x&&t.y>=this.min.y&&t.y<=this.max.y}containsBox(t){return this.min.x<=t.min.x&&t.max.x<=this.max.x&&this.min.y<=t.min.y&&t.max.y<=this.max.y}getParameter(t,e){return e.set((t.x-this.min.x)/(this.max.x-this.min.x),(t.y-this.min.y)/(this.max.y-this.min.y))}intersectsBox(t){return t.max.x>=this.min.x&&t.min.x<=this.max.x&&t.max.y>=this.min.y&&t.min.y<=this.max.y}clampPoint(t,e){return e.copy(t).clamp(this.min,this.max)}distanceToPoint(t){return this.clampPoint(t,id).distanceTo(t)}intersect(t){return this.min.max(t.min),this.max.min(t.max),this.isEmpty()&&this.makeEmpty(),this}union(t){return this.min.min(t.min),this.max.max(t.max),this}translate(t){return this.min.add(t),this.max.add(t),this}equals(t){return t.min.equals(this.min)&&t.max.equals(this.max)}};var Bi=class{constructor(){this.type="ShapePath",this.color=new re,this.subPaths=[],this.currentPath=null}moveTo(t,e){return this.currentPath=new fi,this.subPaths.push(this.currentPath),this.currentPath.moveTo(t,e),this}lineTo(t,e){return this.currentPath.lineTo(t,e),this}quadraticCurveTo(t,e,n,s){return this.currentPath.quadraticCurveTo(t,e,n,s),this}bezierCurveTo(t,e,n,s,r,o){return this.currentPath.bezierCurveTo(t,e,n,s,r,o),this}splineThru(t){return this.currentPath.splineThru(t),this}toShapes(t){function e(d){let A=[];for(let v=0,M=d.length;v<M;v++){let R=d[v],T=new Vn;T.curves=R.curves,A.push(T)}return A}function n(d,A){let v=A.length,M=!1;for(let R=v-1,T=0;T<v;R=T++){let w=A[R],P=A[T],y=P.x-w.x,x=P.y-w.y;if(Math.abs(x)>Number.EPSILON){if(x<0&&(w=A[T],y=-y,P=A[R],x=-x),d.y<w.y||d.y>P.y)continue;if(d.y===w.y){if(d.x===w.x)return!0}else{let N=x*(d.x-w.x)-y*(d.y-w.y);if(N===0)return!0;if(N<0)continue;M=!M}}else{if(d.y!==w.y)continue;if(P.x<=d.x&&d.x<=w.x||w.x<=d.x&&d.x<=P.x)return!0}}return M}let s=xi.isClockWise,r=this.subPaths;if(r.length===0)return[];let o,a,l,c=[];if(r.length===1)return a=r[0],l=new Vn,l.curves=a.curves,c.push(l),c;let h=!s(r[0].getPoints());h=t?!h:h;let u=[],f=[],p=[],g=0,_;f[g]=void 0,p[g]=[];for(let d=0,A=r.length;d<A;d++)a=r[d],_=a.getPoints(),o=s(_),o=t?!o:o,o?(!h&&f[g]&&g++,f[g]={s:new Vn,p:_},f[g].s.curves=a.curves,h&&g++,p[g]=[]):p[g].push({h:a,p:_[0]});if(!f[0])return e(r);if(f.length>1){let d=!1,A=0;for(let v=0,M=f.length;v<M;v++)u[v]=[];for(let v=0,M=f.length;v<M;v++){let R=p[v];for(let T=0;T<R.length;T++){let w=R[T],P=!0;for(let y=0;y<f.length;y++)n(w.p,f[y].p)&&(v!==y&&A++,P?(P=!1,u[y].push(w)):d=!0);P&&u[v].push(w)}}A>0&&d===!1&&(p=u)}let m;for(let d=0,A=f.length;d<A;d++){l=f[d].s,c.push(l),m=p[d];for(let v=0,M=m.length;v<M;v++)l.holes.push(m[v].h)}return c}};function Ru(i,t,e,n){let s=J1(n);switch(e){case fu:return i*t;case pu:return i*t;case mu:return i*t*2;case Wc:return i*t/s.components*s.byteLength;case Xc:return i*t/s.components*s.byteLength;case gu:return i*t*2/s.components*s.byteLength;case qc:return i*t*2/s.components*s.byteLength;case du:return i*t*3/s.components*s.byteLength;case bi:return i*t*4/s.components*s.byteLength;case Yc:return i*t*4/s.components*s.byteLength;case ja:case tl:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*8;case el:case nl:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case $c:case Jc:return Math.max(i,16)*Math.max(t,8)/4;case Zc:case Kc:return Math.max(i,8)*Math.max(t,8)/2;case jc:case t0:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*8;case e0:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case n0:return Math.floor((i+3)/4)*Math.floor((t+3)/4)*16;case i0:return Math.floor((i+4)/5)*Math.floor((t+3)/4)*16;case s0:return Math.floor((i+4)/5)*Math.floor((t+4)/5)*16;case r0:return Math.floor((i+5)/6)*Math.floor((t+4)/5)*16;case o0:return Math.floor((i+5)/6)*Math.floor((t+5)/6)*16;case a0:return Math.floor((i+7)/8)*Math.floor((t+4)/5)*16;case l0:return Math.floor((i+7)/8)*Math.floor((t+5)/6)*16;case c0:return Math.floor((i+7)/8)*Math.floor((t+7)/8)*16;case h0:return Math.floor((i+9)/10)*Math.floor((t+4)/5)*16;case u0:return Math.floor((i+9)/10)*Math.floor((t+5)/6)*16;case f0:return Math.floor((i+9)/10)*Math.floor((t+7)/8)*16;case d0:return Math.floor((i+9)/10)*Math.floor((t+9)/10)*16;case p0:return Math.floor((i+11)/12)*Math.floor((t+9)/10)*16;case m0:return Math.floor((i+11)/12)*Math.floor((t+11)/12)*16;case il:case g0:case y0:return Math.ceil(i/4)*Math.ceil(t/4)*16;case yu:case v0:return Math.ceil(i/4)*Math.ceil(t/4)*8;case _0:case x0:return Math.ceil(i/4)*Math.ceil(t/4)*16}throw new Error(`Unable to determine texture byte length for ${e} format.`)}function J1(i){switch(i){case ss:case cu:return{byteLength:1,components:1};case Bo:case hu:case ir:return{byteLength:2,components:1};case Qc:case Gc:return{byteLength:2,components:4};case nr:case Vc:case Hi:return{byteLength:4,components:1};case uu:return{byteLength:4,components:3}}throw new Error(`Unknown texture type ${i}.`)}typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("register",{detail:{revision:"174"}}));typeof window<"u"&&(window.__THREE__?console.warn("WARNING: Multiple instances of Three.js being imported."):window.__THREE__="174");function wp(){let i=null,t=!1,e=null,n=null;function s(r,o){e(r,o),n=i.requestAnimationFrame(s)}return{start:function(){t!==!0&&e!==null&&(n=i.requestAnimationFrame(s),t=!0)},stop:function(){i.cancelAnimationFrame(n),t=!1},setAnimationLoop:function(r){e=r},setContext:function(r){i=r}}}function rg(i){let t=new WeakMap;function e(a,l){let c=a.array,h=a.usage,u=c.byteLength,f=i.createBuffer();i.bindBuffer(l,f),i.bufferData(l,c,h),a.onUploadCallback();let p;if(c instanceof Float32Array)p=i.FLOAT;else if(c instanceof Uint16Array)a.isFloat16BufferAttribute?p=i.HALF_FLOAT:p=i.UNSIGNED_SHORT;else if(c instanceof Int16Array)p=i.SHORT;else if(c instanceof Uint32Array)p=i.UNSIGNED_INT;else if(c instanceof Int32Array)p=i.INT;else if(c instanceof Int8Array)p=i.BYTE;else if(c instanceof Uint8Array)p=i.UNSIGNED_BYTE;else if(c instanceof Uint8ClampedArray)p=i.UNSIGNED_BYTE;else throw new Error("THREE.WebGLAttributes: Unsupported buffer data format: "+c);return{buffer:f,type:p,bytesPerElement:c.BYTES_PER_ELEMENT,version:a.version,size:u}}function n(a,l,c){let h=l.array,u=l.updateRanges;if(i.bindBuffer(c,a),u.length===0)i.bufferSubData(c,0,h);else{u.sort((p,g)=>p.start-g.start);let f=0;for(let p=1;p<u.length;p++){let g=u[f],_=u[p];_.start<=g.start+g.count+1?g.count=Math.max(g.count,_.start+_.count-g.start):(++f,u[f]=_)}u.length=f+1;for(let p=0,g=u.length;p<g;p++){let _=u[p];i.bufferSubData(c,_.start*h.BYTES_PER_ELEMENT,h,_.start,_.count)}l.clearUpdateRanges()}l.onUploadCallback()}function s(a){return a.isInterleavedBufferAttribute&&(a=a.data),t.get(a)}function r(a){a.isInterleavedBufferAttribute&&(a=a.data);let l=t.get(a);l&&(i.deleteBuffer(l.buffer),t.delete(a))}function o(a,l){if(a.isInterleavedBufferAttribute&&(a=a.data),a.isGLBufferAttribute){let h=t.get(a);(!h||h.version<a.version)&&t.set(a,{buffer:a.buffer,type:a.type,bytesPerElement:a.elementSize,version:a.version});return}let c=t.get(a);if(c===void 0)t.set(a,e(a,l));else if(c.version<a.version){if(c.size!==a.array.byteLength)throw new Error("THREE.WebGLAttributes: The size of the buffer attribute's array buffer does not match the original size. Resizing buffer attributes is not supported.");n(c.buffer,a,l),c.version=a.version}}return{get:s,remove:r,update:o}}var og=`#ifdef USE_ALPHAHASH
	if ( diffuseColor.a < getAlphaHashThreshold( vPosition ) ) discard;
#endif`,ag=`#ifdef USE_ALPHAHASH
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
#endif`,lg=`#ifdef USE_ALPHAMAP
	diffuseColor.a *= texture2D( alphaMap, vAlphaMapUv ).g;
#endif`,cg=`#ifdef USE_ALPHAMAP
	uniform sampler2D alphaMap;
#endif`,hg=`#ifdef USE_ALPHATEST
	#ifdef ALPHA_TO_COVERAGE
	diffuseColor.a = smoothstep( alphaTest, alphaTest + fwidth( diffuseColor.a ), diffuseColor.a );
	if ( diffuseColor.a == 0.0 ) discard;
	#else
	if ( diffuseColor.a < alphaTest ) discard;
	#endif
#endif`,ug=`#ifdef USE_ALPHATEST
	uniform float alphaTest;
#endif`,fg=`#ifdef USE_AOMAP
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
#endif`,dg=`#ifdef USE_AOMAP
	uniform sampler2D aoMap;
	uniform float aoMapIntensity;
#endif`,pg=`#ifdef USE_BATCHING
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
#endif`,mg=`#ifdef USE_BATCHING
	mat4 batchingMatrix = getBatchingMatrix( getIndirectIndex( gl_DrawID ) );
#endif`,gg=`vec3 transformed = vec3( position );
#ifdef USE_ALPHAHASH
	vPosition = vec3( position );
#endif`,yg=`vec3 objectNormal = vec3( normal );
#ifdef USE_TANGENT
	vec3 objectTangent = vec3( tangent.xyz );
#endif`,vg=`float G_BlinnPhong_Implicit( ) {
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
} // validated`,_g=`#ifdef USE_IRIDESCENCE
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
#endif`,xg=`#ifdef USE_BUMPMAP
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
#endif`,Mg=`#if NUM_CLIPPING_PLANES > 0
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
#endif`,Sg=`#if NUM_CLIPPING_PLANES > 0
	varying vec3 vClipPosition;
	uniform vec4 clippingPlanes[ NUM_CLIPPING_PLANES ];
#endif`,bg=`#if NUM_CLIPPING_PLANES > 0
	varying vec3 vClipPosition;
#endif`,wg=`#if NUM_CLIPPING_PLANES > 0
	vClipPosition = - mvPosition.xyz;
#endif`,Eg=`#if defined( USE_COLOR_ALPHA )
	diffuseColor *= vColor;
#elif defined( USE_COLOR )
	diffuseColor.rgb *= vColor;
#endif`,Tg=`#if defined( USE_COLOR_ALPHA )
	varying vec4 vColor;
#elif defined( USE_COLOR )
	varying vec3 vColor;
#endif`,Ag=`#if defined( USE_COLOR_ALPHA )
	varying vec4 vColor;
#elif defined( USE_COLOR ) || defined( USE_INSTANCING_COLOR ) || defined( USE_BATCHING_COLOR )
	varying vec3 vColor;
#endif`,Rg=`#if defined( USE_COLOR_ALPHA )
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
#endif`,Cg=`#define PI 3.141592653589793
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
} // validated`,Ig=`#ifdef ENVMAP_TYPE_CUBE_UV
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
#endif`,Pg=`vec3 transformedNormal = objectNormal;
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
#endif`,Lg=`#ifdef USE_DISPLACEMENTMAP
	uniform sampler2D displacementMap;
	uniform float displacementScale;
	uniform float displacementBias;
#endif`,Dg=`#ifdef USE_DISPLACEMENTMAP
	transformed += normalize( objectNormal ) * ( texture2D( displacementMap, vDisplacementMapUv ).x * displacementScale + displacementBias );
#endif`,Ng=`#ifdef USE_EMISSIVEMAP
	vec4 emissiveColor = texture2D( emissiveMap, vEmissiveMapUv );
	#ifdef DECODE_VIDEO_TEXTURE_EMISSIVE
		emissiveColor = sRGBTransferEOTF( emissiveColor );
	#endif
	totalEmissiveRadiance *= emissiveColor.rgb;
#endif`,Ug=`#ifdef USE_EMISSIVEMAP
	uniform sampler2D emissiveMap;
#endif`,Fg="gl_FragColor = linearToOutputTexel( gl_FragColor );",Og=`vec4 LinearTransferOETF( in vec4 value ) {
	return value;
}
vec4 sRGBTransferEOTF( in vec4 value ) {
	return vec4( mix( pow( value.rgb * 0.9478672986 + vec3( 0.0521327014 ), vec3( 2.4 ) ), value.rgb * 0.0773993808, vec3( lessThanEqual( value.rgb, vec3( 0.04045 ) ) ) ), value.a );
}
vec4 sRGBTransferOETF( in vec4 value ) {
	return vec4( mix( pow( value.rgb, vec3( 0.41666 ) ) * 1.055 - vec3( 0.055 ), value.rgb * 12.92, vec3( lessThanEqual( value.rgb, vec3( 0.0031308 ) ) ) ), value.a );
}`,Bg=`#ifdef USE_ENVMAP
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
#endif`,kg=`#ifdef USE_ENVMAP
	uniform float envMapIntensity;
	uniform float flipEnvMap;
	uniform mat3 envMapRotation;
	#ifdef ENVMAP_TYPE_CUBE
		uniform samplerCube envMap;
	#else
		uniform sampler2D envMap;
	#endif
	
#endif`,Hg=`#ifdef USE_ENVMAP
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
#endif`,zg=`#ifdef USE_ENVMAP
	#if defined( USE_BUMPMAP ) || defined( USE_NORMALMAP ) || defined( PHONG ) || defined( LAMBERT )
		#define ENV_WORLDPOS
	#endif
	#ifdef ENV_WORLDPOS
		
		varying vec3 vWorldPosition;
	#else
		varying vec3 vReflect;
		uniform float refractionRatio;
	#endif
#endif`,Vg=`#ifdef USE_ENVMAP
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
#endif`,Qg=`#ifdef USE_FOG
	vFogDepth = - mvPosition.z;
#endif`,Gg=`#ifdef USE_FOG
	varying float vFogDepth;
#endif`,Wg=`#ifdef USE_FOG
	#ifdef FOG_EXP2
		float fogFactor = 1.0 - exp( - fogDensity * fogDensity * vFogDepth * vFogDepth );
	#else
		float fogFactor = smoothstep( fogNear, fogFar, vFogDepth );
	#endif
	gl_FragColor.rgb = mix( gl_FragColor.rgb, fogColor, fogFactor );
#endif`,Xg=`#ifdef USE_FOG
	uniform vec3 fogColor;
	varying float vFogDepth;
	#ifdef FOG_EXP2
		uniform float fogDensity;
	#else
		uniform float fogNear;
		uniform float fogFar;
	#endif
#endif`,qg=`#ifdef USE_GRADIENTMAP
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
}`,Yg=`#ifdef USE_LIGHTMAP
	uniform sampler2D lightMap;
	uniform float lightMapIntensity;
#endif`,Zg=`LambertMaterial material;
material.diffuseColor = diffuseColor.rgb;
material.specularStrength = specularStrength;`,$g=`varying vec3 vViewPosition;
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
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Lambert`,Kg=`uniform bool receiveShadow;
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
#endif`,Jg=`#ifdef USE_ENVMAP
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
#endif`,jg=`ToonMaterial material;
material.diffuseColor = diffuseColor.rgb;`,t2=`varying vec3 vViewPosition;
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
#define RE_IndirectDiffuse		RE_IndirectDiffuse_Toon`,e2=`BlinnPhongMaterial material;
material.diffuseColor = diffuseColor.rgb;
material.specularColor = specular;
material.specularShininess = shininess;
material.specularStrength = specularStrength;`,n2=`varying vec3 vViewPosition;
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
#define RE_IndirectDiffuse		RE_IndirectDiffuse_BlinnPhong`,i2=`PhysicalMaterial material;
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
#endif`,s2=`struct PhysicalMaterial {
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
}`,r2=`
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
#endif`,o2=`#if defined( RE_IndirectDiffuse )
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
#endif`,a2=`#if defined( RE_IndirectDiffuse )
	RE_IndirectDiffuse( irradiance, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
#endif
#if defined( RE_IndirectSpecular )
	RE_IndirectSpecular( radiance, iblIrradiance, clearcoatRadiance, geometryPosition, geometryNormal, geometryViewDir, geometryClearcoatNormal, material, reflectedLight );
#endif`,l2=`#if defined( USE_LOGDEPTHBUF )
	gl_FragDepth = vIsPerspective == 0.0 ? gl_FragCoord.z : log2( vFragDepth ) * logDepthBufFC * 0.5;
#endif`,c2=`#if defined( USE_LOGDEPTHBUF )
	uniform float logDepthBufFC;
	varying float vFragDepth;
	varying float vIsPerspective;
#endif`,h2=`#ifdef USE_LOGDEPTHBUF
	varying float vFragDepth;
	varying float vIsPerspective;
#endif`,u2=`#ifdef USE_LOGDEPTHBUF
	vFragDepth = 1.0 + gl_Position.w;
	vIsPerspective = float( isPerspectiveMatrix( projectionMatrix ) );
#endif`,f2=`#ifdef USE_MAP
	vec4 sampledDiffuseColor = texture2D( map, vMapUv );
	#ifdef DECODE_VIDEO_TEXTURE
		sampledDiffuseColor = sRGBTransferEOTF( sampledDiffuseColor );
	#endif
	diffuseColor *= sampledDiffuseColor;
#endif`,d2=`#ifdef USE_MAP
	uniform sampler2D map;
#endif`,p2=`#if defined( USE_MAP ) || defined( USE_ALPHAMAP )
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
#endif`,m2=`#if defined( USE_POINTS_UV )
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
#endif`,g2=`float metalnessFactor = metalness;
#ifdef USE_METALNESSMAP
	vec4 texelMetalness = texture2D( metalnessMap, vMetalnessMapUv );
	metalnessFactor *= texelMetalness.b;
#endif`,y2=`#ifdef USE_METALNESSMAP
	uniform sampler2D metalnessMap;
#endif`,v2=`#ifdef USE_INSTANCING_MORPH
	float morphTargetInfluences[ MORPHTARGETS_COUNT ];
	float morphTargetBaseInfluence = texelFetch( morphTexture, ivec2( 0, gl_InstanceID ), 0 ).r;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		morphTargetInfluences[i] =  texelFetch( morphTexture, ivec2( i + 1, gl_InstanceID ), 0 ).r;
	}
#endif`,_2=`#if defined( USE_MORPHCOLORS )
	vColor *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		#if defined( USE_COLOR_ALPHA )
			if ( morphTargetInfluences[ i ] != 0.0 ) vColor += getMorph( gl_VertexID, i, 2 ) * morphTargetInfluences[ i ];
		#elif defined( USE_COLOR )
			if ( morphTargetInfluences[ i ] != 0.0 ) vColor += getMorph( gl_VertexID, i, 2 ).rgb * morphTargetInfluences[ i ];
		#endif
	}
#endif`,x2=`#ifdef USE_MORPHNORMALS
	objectNormal *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		if ( morphTargetInfluences[ i ] != 0.0 ) objectNormal += getMorph( gl_VertexID, i, 1 ).xyz * morphTargetInfluences[ i ];
	}
#endif`,M2=`#ifdef USE_MORPHTARGETS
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
#endif`,S2=`#ifdef USE_MORPHTARGETS
	transformed *= morphTargetBaseInfluence;
	for ( int i = 0; i < MORPHTARGETS_COUNT; i ++ ) {
		if ( morphTargetInfluences[ i ] != 0.0 ) transformed += getMorph( gl_VertexID, i, 0 ).xyz * morphTargetInfluences[ i ];
	}
#endif`,b2=`float faceDirection = gl_FrontFacing ? 1.0 : - 1.0;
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
vec3 nonPerturbedNormal = normal;`,w2=`#ifdef USE_NORMALMAP_OBJECTSPACE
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
#endif`,E2=`#ifndef FLAT_SHADED
	varying vec3 vNormal;
	#ifdef USE_TANGENT
		varying vec3 vTangent;
		varying vec3 vBitangent;
	#endif
#endif`,T2=`#ifndef FLAT_SHADED
	varying vec3 vNormal;
	#ifdef USE_TANGENT
		varying vec3 vTangent;
		varying vec3 vBitangent;
	#endif
#endif`,A2=`#ifndef FLAT_SHADED
	vNormal = normalize( transformedNormal );
	#ifdef USE_TANGENT
		vTangent = normalize( transformedTangent );
		vBitangent = normalize( cross( vNormal, vTangent ) * tangent.w );
	#endif
#endif`,R2=`#ifdef USE_NORMALMAP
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
#endif`,C2=`#ifdef USE_CLEARCOAT
	vec3 clearcoatNormal = nonPerturbedNormal;
#endif`,I2=`#ifdef USE_CLEARCOAT_NORMALMAP
	vec3 clearcoatMapN = texture2D( clearcoatNormalMap, vClearcoatNormalMapUv ).xyz * 2.0 - 1.0;
	clearcoatMapN.xy *= clearcoatNormalScale;
	clearcoatNormal = normalize( tbn2 * clearcoatMapN );
#endif`,P2=`#ifdef USE_CLEARCOATMAP
	uniform sampler2D clearcoatMap;
#endif
#ifdef USE_CLEARCOAT_NORMALMAP
	uniform sampler2D clearcoatNormalMap;
	uniform vec2 clearcoatNormalScale;
#endif
#ifdef USE_CLEARCOAT_ROUGHNESSMAP
	uniform sampler2D clearcoatRoughnessMap;
#endif`,L2=`#ifdef USE_IRIDESCENCEMAP
	uniform sampler2D iridescenceMap;
#endif
#ifdef USE_IRIDESCENCE_THICKNESSMAP
	uniform sampler2D iridescenceThicknessMap;
#endif`,D2=`#ifdef OPAQUE
diffuseColor.a = 1.0;
#endif
#ifdef USE_TRANSMISSION
diffuseColor.a *= material.transmissionAlpha;
#endif
gl_FragColor = vec4( outgoingLight, diffuseColor.a );`,N2=`vec3 packNormalToRGB( const in vec3 normal ) {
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
}`,U2=`#ifdef PREMULTIPLIED_ALPHA
	gl_FragColor.rgb *= gl_FragColor.a;
#endif`,F2=`vec4 mvPosition = vec4( transformed, 1.0 );
#ifdef USE_BATCHING
	mvPosition = batchingMatrix * mvPosition;
#endif
#ifdef USE_INSTANCING
	mvPosition = instanceMatrix * mvPosition;
#endif
mvPosition = modelViewMatrix * mvPosition;
gl_Position = projectionMatrix * mvPosition;`,O2=`#ifdef DITHERING
	gl_FragColor.rgb = dithering( gl_FragColor.rgb );
#endif`,B2=`#ifdef DITHERING
	vec3 dithering( vec3 color ) {
		float grid_position = rand( gl_FragCoord.xy );
		vec3 dither_shift_RGB = vec3( 0.25 / 255.0, -0.25 / 255.0, 0.25 / 255.0 );
		dither_shift_RGB = mix( 2.0 * dither_shift_RGB, -2.0 * dither_shift_RGB, grid_position );
		return color + dither_shift_RGB;
	}
#endif`,k2=`float roughnessFactor = roughness;
#ifdef USE_ROUGHNESSMAP
	vec4 texelRoughness = texture2D( roughnessMap, vRoughnessMapUv );
	roughnessFactor *= texelRoughness.g;
#endif`,H2=`#ifdef USE_ROUGHNESSMAP
	uniform sampler2D roughnessMap;
#endif`,z2=`#if NUM_SPOT_LIGHT_COORDS > 0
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
#endif`,V2=`#if NUM_SPOT_LIGHT_COORDS > 0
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
#endif`,Q2=`#if ( defined( USE_SHADOWMAP ) && ( NUM_DIR_LIGHT_SHADOWS > 0 || NUM_POINT_LIGHT_SHADOWS > 0 ) ) || ( NUM_SPOT_LIGHT_COORDS > 0 )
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
#endif`,G2=`float getShadowMask() {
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
}`,W2=`#ifdef USE_SKINNING
	mat4 boneMatX = getBoneMatrix( skinIndex.x );
	mat4 boneMatY = getBoneMatrix( skinIndex.y );
	mat4 boneMatZ = getBoneMatrix( skinIndex.z );
	mat4 boneMatW = getBoneMatrix( skinIndex.w );
#endif`,X2=`#ifdef USE_SKINNING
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
#endif`,q2=`#ifdef USE_SKINNING
	vec4 skinVertex = bindMatrix * vec4( transformed, 1.0 );
	vec4 skinned = vec4( 0.0 );
	skinned += boneMatX * skinVertex * skinWeight.x;
	skinned += boneMatY * skinVertex * skinWeight.y;
	skinned += boneMatZ * skinVertex * skinWeight.z;
	skinned += boneMatW * skinVertex * skinWeight.w;
	transformed = ( bindMatrixInverse * skinned ).xyz;
#endif`,Y2=`#ifdef USE_SKINNING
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
#endif`,Z2=`float specularStrength;
#ifdef USE_SPECULARMAP
	vec4 texelSpecular = texture2D( specularMap, vSpecularMapUv );
	specularStrength = texelSpecular.r;
#else
	specularStrength = 1.0;
#endif`,$2=`#ifdef USE_SPECULARMAP
	uniform sampler2D specularMap;
#endif`,K2=`#if defined( TONE_MAPPING )
	gl_FragColor.rgb = toneMapping( gl_FragColor.rgb );
#endif`,J2=`#ifndef saturate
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
vec3 CustomToneMapping( vec3 color ) { return color; }`,j2=`#ifdef USE_TRANSMISSION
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
#endif`,ty=`#ifdef USE_TRANSMISSION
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
#endif`,ey=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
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
#endif`,ny=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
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
#endif`,iy=`#if defined( USE_UV ) || defined( USE_ANISOTROPY )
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
#endif`,sy=`#if defined( USE_ENVMAP ) || defined( DISTANCE ) || defined ( USE_SHADOWMAP ) || defined ( USE_TRANSMISSION ) || NUM_SPOT_LIGHT_COORDS > 0
	vec4 worldPosition = vec4( transformed, 1.0 );
	#ifdef USE_BATCHING
		worldPosition = batchingMatrix * worldPosition;
	#endif
	#ifdef USE_INSTANCING
		worldPosition = instanceMatrix * worldPosition;
	#endif
	worldPosition = modelMatrix * worldPosition;
#endif`,ry=`varying vec2 vUv;
uniform mat3 uvTransform;
void main() {
	vUv = ( uvTransform * vec3( uv, 1 ) ).xy;
	gl_Position = vec4( position.xy, 1.0, 1.0 );
}`,oy=`uniform sampler2D t2D;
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
}`,ay=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
	gl_Position.z = gl_Position.w;
}`,ly=`#ifdef ENVMAP_TYPE_CUBE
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
}`,cy=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
	gl_Position.z = gl_Position.w;
}`,hy=`uniform samplerCube tCube;
uniform float tFlip;
uniform float opacity;
varying vec3 vWorldDirection;
void main() {
	vec4 texColor = textureCube( tCube, vec3( tFlip * vWorldDirection.x, vWorldDirection.yz ) );
	gl_FragColor = texColor;
	gl_FragColor.a *= opacity;
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,uy=`#include <common>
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
}`,fy=`#if DEPTH_PACKING == 3200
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
}`,dy=`#define DISTANCE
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
}`,py=`#define DISTANCE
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
}`,my=`varying vec3 vWorldDirection;
#include <common>
void main() {
	vWorldDirection = transformDirection( position, modelMatrix );
	#include <begin_vertex>
	#include <project_vertex>
}`,gy=`uniform sampler2D tEquirect;
varying vec3 vWorldDirection;
#include <common>
void main() {
	vec3 direction = normalize( vWorldDirection );
	vec2 sampleUV = equirectUv( direction );
	gl_FragColor = texture2D( tEquirect, sampleUV );
	#include <tonemapping_fragment>
	#include <colorspace_fragment>
}`,yy=`uniform float scale;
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
}`,vy=`uniform vec3 diffuse;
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
}`,_y=`#include <common>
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
}`,xy=`uniform vec3 diffuse;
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
}`,My=`#define LAMBERT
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
}`,Sy=`#define LAMBERT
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
}`,by=`#define MATCAP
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
}`,wy=`#define MATCAP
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
}`,Ey=`#define NORMAL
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
}`,Ty=`#define NORMAL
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
}`,Ay=`#define PHONG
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
}`,Ry=`#define PHONG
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
}`,Cy=`#define STANDARD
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
}`,Iy=`#define STANDARD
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
}`,Py=`#define TOON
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
}`,Ly=`#define TOON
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
}`,Dy=`uniform float size;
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
}`,Ny=`uniform vec3 diffuse;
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
}`,Uy=`#include <common>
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
}`,Fy=`uniform vec3 color;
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
}`,Oy=`uniform float rotation;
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
}`,By=`uniform vec3 diffuse;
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
}`,me={alphahash_fragment:og,alphahash_pars_fragment:ag,alphamap_fragment:lg,alphamap_pars_fragment:cg,alphatest_fragment:hg,alphatest_pars_fragment:ug,aomap_fragment:fg,aomap_pars_fragment:dg,batching_pars_vertex:pg,batching_vertex:mg,begin_vertex:gg,beginnormal_vertex:yg,bsdfs:vg,iridescence_fragment:_g,bumpmap_pars_fragment:xg,clipping_planes_fragment:Mg,clipping_planes_pars_fragment:Sg,clipping_planes_pars_vertex:bg,clipping_planes_vertex:wg,color_fragment:Eg,color_pars_fragment:Tg,color_pars_vertex:Ag,color_vertex:Rg,common:Cg,cube_uv_reflection_fragment:Ig,defaultnormal_vertex:Pg,displacementmap_pars_vertex:Lg,displacementmap_vertex:Dg,emissivemap_fragment:Ng,emissivemap_pars_fragment:Ug,colorspace_fragment:Fg,colorspace_pars_fragment:Og,envmap_fragment:Bg,envmap_common_pars_fragment:kg,envmap_pars_fragment:Hg,envmap_pars_vertex:zg,envmap_physical_pars_fragment:Jg,envmap_vertex:Vg,fog_vertex:Qg,fog_pars_vertex:Gg,fog_fragment:Wg,fog_pars_fragment:Xg,gradientmap_pars_fragment:qg,lightmap_pars_fragment:Yg,lights_lambert_fragment:Zg,lights_lambert_pars_fragment:$g,lights_pars_begin:Kg,lights_toon_fragment:jg,lights_toon_pars_fragment:t2,lights_phong_fragment:e2,lights_phong_pars_fragment:n2,lights_physical_fragment:i2,lights_physical_pars_fragment:s2,lights_fragment_begin:r2,lights_fragment_maps:o2,lights_fragment_end:a2,logdepthbuf_fragment:l2,logdepthbuf_pars_fragment:c2,logdepthbuf_pars_vertex:h2,logdepthbuf_vertex:u2,map_fragment:f2,map_pars_fragment:d2,map_particle_fragment:p2,map_particle_pars_fragment:m2,metalnessmap_fragment:g2,metalnessmap_pars_fragment:y2,morphinstance_vertex:v2,morphcolor_vertex:_2,morphnormal_vertex:x2,morphtarget_pars_vertex:M2,morphtarget_vertex:S2,normal_fragment_begin:b2,normal_fragment_maps:w2,normal_pars_fragment:E2,normal_pars_vertex:T2,normal_vertex:A2,normalmap_pars_fragment:R2,clearcoat_normal_fragment_begin:C2,clearcoat_normal_fragment_maps:I2,clearcoat_pars_fragment:P2,iridescence_pars_fragment:L2,opaque_fragment:D2,packing:N2,premultiplied_alpha_fragment:U2,project_vertex:F2,dithering_fragment:O2,dithering_pars_fragment:B2,roughnessmap_fragment:k2,roughnessmap_pars_fragment:H2,shadowmap_pars_fragment:z2,shadowmap_pars_vertex:V2,shadowmap_vertex:Q2,shadowmask_pars_fragment:G2,skinbase_vertex:W2,skinning_pars_vertex:X2,skinning_vertex:q2,skinnormal_vertex:Y2,specularmap_fragment:Z2,specularmap_pars_fragment:$2,tonemapping_fragment:K2,tonemapping_pars_fragment:J2,transmission_fragment:j2,transmission_pars_fragment:ty,uv_pars_fragment:ey,uv_pars_vertex:ny,uv_vertex:iy,worldpos_vertex:sy,background_vert:ry,background_frag:oy,backgroundCube_vert:ay,backgroundCube_frag:ly,cube_vert:cy,cube_frag:hy,depth_vert:uy,depth_frag:fy,distanceRGBA_vert:dy,distanceRGBA_frag:py,equirect_vert:my,equirect_frag:gy,linedashed_vert:yy,linedashed_frag:vy,meshbasic_vert:_y,meshbasic_frag:xy,meshlambert_vert:My,meshlambert_frag:Sy,meshmatcap_vert:by,meshmatcap_frag:wy,meshnormal_vert:Ey,meshnormal_frag:Ty,meshphong_vert:Ay,meshphong_frag:Ry,meshphysical_vert:Cy,meshphysical_frag:Iy,meshtoon_vert:Py,meshtoon_frag:Ly,points_vert:Dy,points_frag:Ny,shadow_vert:Uy,shadow_frag:Fy,sprite_vert:Oy,sprite_frag:By},kt={common:{diffuse:{value:new re(16777215)},opacity:{value:1},map:{value:null},mapTransform:{value:new ie},alphaMap:{value:null},alphaMapTransform:{value:new ie},alphaTest:{value:0}},specularmap:{specularMap:{value:null},specularMapTransform:{value:new ie}},envmap:{envMap:{value:null},envMapRotation:{value:new ie},flipEnvMap:{value:-1},reflectivity:{value:1},ior:{value:1.5},refractionRatio:{value:.98}},aomap:{aoMap:{value:null},aoMapIntensity:{value:1},aoMapTransform:{value:new ie}},lightmap:{lightMap:{value:null},lightMapIntensity:{value:1},lightMapTransform:{value:new ie}},bumpmap:{bumpMap:{value:null},bumpMapTransform:{value:new ie},bumpScale:{value:1}},normalmap:{normalMap:{value:null},normalMapTransform:{value:new ie},normalScale:{value:new _t(1,1)}},displacementmap:{displacementMap:{value:null},displacementMapTransform:{value:new ie},displacementScale:{value:1},displacementBias:{value:0}},emissivemap:{emissiveMap:{value:null},emissiveMapTransform:{value:new ie}},metalnessmap:{metalnessMap:{value:null},metalnessMapTransform:{value:new ie}},roughnessmap:{roughnessMap:{value:null},roughnessMapTransform:{value:new ie}},gradientmap:{gradientMap:{value:null}},fog:{fogDensity:{value:25e-5},fogNear:{value:1},fogFar:{value:2e3},fogColor:{value:new re(16777215)}},lights:{ambientLightColor:{value:[]},lightProbe:{value:[]},directionalLights:{value:[],properties:{direction:{},color:{}}},directionalLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{}}},directionalShadowMap:{value:[]},directionalShadowMatrix:{value:[]},spotLights:{value:[],properties:{color:{},position:{},direction:{},distance:{},coneCos:{},penumbraCos:{},decay:{}}},spotLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{}}},spotLightMap:{value:[]},spotShadowMap:{value:[]},spotLightMatrix:{value:[]},pointLights:{value:[],properties:{color:{},position:{},decay:{},distance:{}}},pointLightShadows:{value:[],properties:{shadowIntensity:1,shadowBias:{},shadowNormalBias:{},shadowRadius:{},shadowMapSize:{},shadowCameraNear:{},shadowCameraFar:{}}},pointShadowMap:{value:[]},pointShadowMatrix:{value:[]},hemisphereLights:{value:[],properties:{direction:{},skyColor:{},groundColor:{}}},rectAreaLights:{value:[],properties:{color:{},position:{},width:{},height:{}}},ltc_1:{value:null},ltc_2:{value:null}},points:{diffuse:{value:new re(16777215)},opacity:{value:1},size:{value:1},scale:{value:1},map:{value:null},alphaMap:{value:null},alphaMapTransform:{value:new ie},alphaTest:{value:0},uvTransform:{value:new ie}},sprite:{diffuse:{value:new re(16777215)},opacity:{value:1},center:{value:new _t(.5,.5)},rotation:{value:0},map:{value:null},mapTransform:{value:new ie},alphaMap:{value:null},alphaMapTransform:{value:new ie},alphaTest:{value:0}}},rs={basic:{uniforms:Bn([kt.common,kt.specularmap,kt.envmap,kt.aomap,kt.lightmap,kt.fog]),vertexShader:me.meshbasic_vert,fragmentShader:me.meshbasic_frag},lambert:{uniforms:Bn([kt.common,kt.specularmap,kt.envmap,kt.aomap,kt.lightmap,kt.emissivemap,kt.bumpmap,kt.normalmap,kt.displacementmap,kt.fog,kt.lights,{emissive:{value:new re(0)}}]),vertexShader:me.meshlambert_vert,fragmentShader:me.meshlambert_frag},phong:{uniforms:Bn([kt.common,kt.specularmap,kt.envmap,kt.aomap,kt.lightmap,kt.emissivemap,kt.bumpmap,kt.normalmap,kt.displacementmap,kt.fog,kt.lights,{emissive:{value:new re(0)},specular:{value:new re(1118481)},shininess:{value:30}}]),vertexShader:me.meshphong_vert,fragmentShader:me.meshphong_frag},standard:{uniforms:Bn([kt.common,kt.envmap,kt.aomap,kt.lightmap,kt.emissivemap,kt.bumpmap,kt.normalmap,kt.displacementmap,kt.roughnessmap,kt.metalnessmap,kt.fog,kt.lights,{emissive:{value:new re(0)},roughness:{value:1},metalness:{value:0},envMapIntensity:{value:1}}]),vertexShader:me.meshphysical_vert,fragmentShader:me.meshphysical_frag},toon:{uniforms:Bn([kt.common,kt.aomap,kt.lightmap,kt.emissivemap,kt.bumpmap,kt.normalmap,kt.displacementmap,kt.gradientmap,kt.fog,kt.lights,{emissive:{value:new re(0)}}]),vertexShader:me.meshtoon_vert,fragmentShader:me.meshtoon_frag},matcap:{uniforms:Bn([kt.common,kt.bumpmap,kt.normalmap,kt.displacementmap,kt.fog,{matcap:{value:null}}]),vertexShader:me.meshmatcap_vert,fragmentShader:me.meshmatcap_frag},points:{uniforms:Bn([kt.points,kt.fog]),vertexShader:me.points_vert,fragmentShader:me.points_frag},dashed:{uniforms:Bn([kt.common,kt.fog,{scale:{value:1},dashSize:{value:1},totalSize:{value:2}}]),vertexShader:me.linedashed_vert,fragmentShader:me.linedashed_frag},depth:{uniforms:Bn([kt.common,kt.displacementmap]),vertexShader:me.depth_vert,fragmentShader:me.depth_frag},normal:{uniforms:Bn([kt.common,kt.bumpmap,kt.normalmap,kt.displacementmap,{opacity:{value:1}}]),vertexShader:me.meshnormal_vert,fragmentShader:me.meshnormal_frag},sprite:{uniforms:Bn([kt.sprite,kt.fog]),vertexShader:me.sprite_vert,fragmentShader:me.sprite_frag},background:{uniforms:{uvTransform:{value:new ie},t2D:{value:null},backgroundIntensity:{value:1}},vertexShader:me.background_vert,fragmentShader:me.background_frag},backgroundCube:{uniforms:{envMap:{value:null},flipEnvMap:{value:-1},backgroundBlurriness:{value:0},backgroundIntensity:{value:1},backgroundRotation:{value:new ie}},vertexShader:me.backgroundCube_vert,fragmentShader:me.backgroundCube_frag},cube:{uniforms:{tCube:{value:null},tFlip:{value:-1},opacity:{value:1}},vertexShader:me.cube_vert,fragmentShader:me.cube_frag},equirect:{uniforms:{tEquirect:{value:null}},vertexShader:me.equirect_vert,fragmentShader:me.equirect_frag},distanceRGBA:{uniforms:Bn([kt.common,kt.displacementmap,{referencePosition:{value:new Q},nearDistance:{value:1},farDistance:{value:1e3}}]),vertexShader:me.distanceRGBA_vert,fragmentShader:me.distanceRGBA_frag},shadow:{uniforms:Bn([kt.lights,kt.fog,{color:{value:new re(0)},opacity:{value:1}}]),vertexShader:me.shadow_vert,fragmentShader:me.shadow_frag}};rs.physical={uniforms:Bn([rs.standard.uniforms,{clearcoat:{value:0},clearcoatMap:{value:null},clearcoatMapTransform:{value:new ie},clearcoatNormalMap:{value:null},clearcoatNormalMapTransform:{value:new ie},clearcoatNormalScale:{value:new _t(1,1)},clearcoatRoughness:{value:0},clearcoatRoughnessMap:{value:null},clearcoatRoughnessMapTransform:{value:new ie},dispersion:{value:0},iridescence:{value:0},iridescenceMap:{value:null},iridescenceMapTransform:{value:new ie},iridescenceIOR:{value:1.3},iridescenceThicknessMinimum:{value:100},iridescenceThicknessMaximum:{value:400},iridescenceThicknessMap:{value:null},iridescenceThicknessMapTransform:{value:new ie},sheen:{value:0},sheenColor:{value:new re(0)},sheenColorMap:{value:null},sheenColorMapTransform:{value:new ie},sheenRoughness:{value:1},sheenRoughnessMap:{value:null},sheenRoughnessMapTransform:{value:new ie},transmission:{value:0},transmissionMap:{value:null},transmissionMapTransform:{value:new ie},transmissionSamplerSize:{value:new _t},transmissionSamplerMap:{value:null},thickness:{value:0},thicknessMap:{value:null},thicknessMapTransform:{value:new ie},attenuationDistance:{value:0},attenuationColor:{value:new re(0)},specularColor:{value:new re(1,1,1)},specularColorMap:{value:null},specularColorMapTransform:{value:new ie},specularIntensity:{value:1},specularIntensityMap:{value:null},specularIntensityMapTransform:{value:new ie},anisotropyVector:{value:new _t},anisotropyMap:{value:null},anisotropyMapTransform:{value:new ie}}]),vertexShader:me.meshphysical_vert,fragmentShader:me.meshphysical_frag};var S0={r:0,b:0,g:0},Qr=new Kn,ky=new Oe;function Hy(i,t,e,n,s,r,o){let a=new re(0),l=r===!0?0:1,c,h,u=null,f=0,p=null;function g(v){let M=v.isScene===!0?v.background:null;return M&&M.isTexture&&(M=(v.backgroundBlurriness>0?e:t).get(M)),M}function _(v){let M=!1,R=g(v);R===null?d(a,l):R&&R.isColor&&(d(R,1),M=!0);let T=i.xr.getEnvironmentBlendMode();T==="additive"?n.buffers.color.setClear(0,0,0,1,o):T==="alpha-blend"&&n.buffers.color.setClear(0,0,0,0,o),(i.autoClear||M)&&(n.buffers.depth.setTest(!0),n.buffers.depth.setMask(!0),n.buffers.color.setMask(!0),i.clear(i.autoClearColor,i.autoClearDepth,i.autoClearStencil))}function m(v,M){let R=g(M);R&&(R.isCubeTexture||R.mapping===Ka)?(h===void 0&&(h=new Yt(new es(1,1,1),new wn({name:"BackgroundCubeMaterial",uniforms:Vr(rs.backgroundCube.uniforms),vertexShader:rs.backgroundCube.vertexShader,fragmentShader:rs.backgroundCube.fragmentShader,side:Pn,depthTest:!1,depthWrite:!1,fog:!1})),h.geometry.deleteAttribute("normal"),h.geometry.deleteAttribute("uv"),h.onBeforeRender=function(T,w,P){this.matrixWorld.copyPosition(P.matrixWorld)},Object.defineProperty(h.material,"envMap",{get:function(){return this.uniforms.envMap.value}}),s.update(h)),Qr.copy(M.backgroundRotation),Qr.x*=-1,Qr.y*=-1,Qr.z*=-1,R.isCubeTexture&&R.isRenderTargetTexture===!1&&(Qr.y*=-1,Qr.z*=-1),h.material.uniforms.envMap.value=R,h.material.uniforms.flipEnvMap.value=R.isCubeTexture&&R.isRenderTargetTexture===!1?-1:1,h.material.uniforms.backgroundBlurriness.value=M.backgroundBlurriness,h.material.uniforms.backgroundIntensity.value=M.backgroundIntensity,h.material.uniforms.backgroundRotation.value.setFromMatrix4(ky.makeRotationFromEuler(Qr)),h.material.toneMapped=Ae.getTransfer(R.colorSpace)!==De,(u!==R||f!==R.version||p!==i.toneMapping)&&(h.material.needsUpdate=!0,u=R,f=R.version,p=i.toneMapping),h.layers.enableAll(),v.unshift(h,h.geometry,h.material,0,0,null)):R&&R.isTexture&&(c===void 0&&(c=new Yt(new Jn(2,2),new wn({name:"BackgroundMaterial",uniforms:Vr(rs.background.uniforms),vertexShader:rs.background.vertexShader,fragmentShader:rs.background.fragmentShader,side:bs,depthTest:!1,depthWrite:!1,fog:!1})),c.geometry.deleteAttribute("normal"),Object.defineProperty(c.material,"map",{get:function(){return this.uniforms.t2D.value}}),s.update(c)),c.material.uniforms.t2D.value=R,c.material.uniforms.backgroundIntensity.value=M.backgroundIntensity,c.material.toneMapped=Ae.getTransfer(R.colorSpace)!==De,R.matrixAutoUpdate===!0&&R.updateMatrix(),c.material.uniforms.uvTransform.value.copy(R.matrix),(u!==R||f!==R.version||p!==i.toneMapping)&&(c.material.needsUpdate=!0,u=R,f=R.version,p=i.toneMapping),c.layers.enableAll(),v.unshift(c,c.geometry,c.material,0,0,null))}function d(v,M){v.getRGB(S0,wu(i)),n.buffers.color.setClear(S0.r,S0.g,S0.b,M,o)}function A(){h!==void 0&&(h.geometry.dispose(),h.material.dispose(),h=void 0),c!==void 0&&(c.geometry.dispose(),c.material.dispose(),c=void 0)}return{getClearColor:function(){return a},setClearColor:function(v,M=1){a.set(v),l=M,d(a,l)},getClearAlpha:function(){return l},setClearAlpha:function(v){l=v,d(a,l)},render:_,addToRenderList:m,dispose:A}}function zy(i,t){let e=i.getParameter(i.MAX_VERTEX_ATTRIBS),n={},s=f(null),r=s,o=!1;function a(x,N,z,Z,$){let ot=!1,j=u(Z,z,N);r!==j&&(r=j,c(r.object)),ot=p(x,Z,z,$),ot&&g(x,Z,z,$),$!==null&&t.update($,i.ELEMENT_ARRAY_BUFFER),(ot||o)&&(o=!1,M(x,N,z,Z),$!==null&&i.bindBuffer(i.ELEMENT_ARRAY_BUFFER,t.get($).buffer))}function l(){return i.createVertexArray()}function c(x){return i.bindVertexArray(x)}function h(x){return i.deleteVertexArray(x)}function u(x,N,z){let Z=z.wireframe===!0,$=n[x.id];$===void 0&&($={},n[x.id]=$);let ot=$[N.id];ot===void 0&&(ot={},$[N.id]=ot);let j=ot[Z];return j===void 0&&(j=f(l()),ot[Z]=j),j}function f(x){let N=[],z=[],Z=[];for(let $=0;$<e;$++)N[$]=0,z[$]=0,Z[$]=0;return{geometry:null,program:null,wireframe:!1,newAttributes:N,enabledAttributes:z,attributeDivisors:Z,object:x,attributes:{},index:null}}function p(x,N,z,Z){let $=r.attributes,ot=N.attributes,j=0,ut=z.getAttributes();for(let G in ut)if(ut[G].location>=0){let At=$[G],Ct=ot[G];if(Ct===void 0&&(G==="instanceMatrix"&&x.instanceMatrix&&(Ct=x.instanceMatrix),G==="instanceColor"&&x.instanceColor&&(Ct=x.instanceColor)),At===void 0||At.attribute!==Ct||Ct&&At.data!==Ct.data)return!0;j++}return r.attributesNum!==j||r.index!==Z}function g(x,N,z,Z){let $={},ot=N.attributes,j=0,ut=z.getAttributes();for(let G in ut)if(ut[G].location>=0){let At=ot[G];At===void 0&&(G==="instanceMatrix"&&x.instanceMatrix&&(At=x.instanceMatrix),G==="instanceColor"&&x.instanceColor&&(At=x.instanceColor));let Ct={};Ct.attribute=At,At&&At.data&&(Ct.data=At.data),$[G]=Ct,j++}r.attributes=$,r.attributesNum=j,r.index=Z}function _(){let x=r.newAttributes;for(let N=0,z=x.length;N<z;N++)x[N]=0}function m(x){d(x,0)}function d(x,N){let z=r.newAttributes,Z=r.enabledAttributes,$=r.attributeDivisors;z[x]=1,Z[x]===0&&(i.enableVertexAttribArray(x),Z[x]=1),$[x]!==N&&(i.vertexAttribDivisor(x,N),$[x]=N)}function A(){let x=r.newAttributes,N=r.enabledAttributes;for(let z=0,Z=N.length;z<Z;z++)N[z]!==x[z]&&(i.disableVertexAttribArray(z),N[z]=0)}function v(x,N,z,Z,$,ot,j){j===!0?i.vertexAttribIPointer(x,N,z,$,ot):i.vertexAttribPointer(x,N,z,Z,$,ot)}function M(x,N,z,Z){_();let $=Z.attributes,ot=z.getAttributes(),j=N.defaultAttributeValues;for(let ut in ot){let G=ot[ut];if(G.location>=0){let Mt=$[ut];if(Mt===void 0&&(ut==="instanceMatrix"&&x.instanceMatrix&&(Mt=x.instanceMatrix),ut==="instanceColor"&&x.instanceColor&&(Mt=x.instanceColor)),Mt!==void 0){let At=Mt.normalized,Ct=Mt.itemSize,Zt=t.get(Mt);if(Zt===void 0)continue;let ee=Zt.buffer,k=Zt.type,B=Zt.bytesPerElement,D=k===i.INT||k===i.UNSIGNED_INT||Mt.gpuType===Vc;if(Mt.isInterleavedBufferAttribute){let E=Mt.data,at=E.stride,tt=Mt.offset;if(E.isInstancedInterleavedBuffer){for(let H=0;H<G.locationSize;H++)d(G.location+H,E.meshPerAttribute);x.isInstancedMesh!==!0&&Z._maxInstanceCount===void 0&&(Z._maxInstanceCount=E.meshPerAttribute*E.count)}else for(let H=0;H<G.locationSize;H++)m(G.location+H);i.bindBuffer(i.ARRAY_BUFFER,ee);for(let H=0;H<G.locationSize;H++)v(G.location+H,Ct/G.locationSize,k,At,at*B,(tt+Ct/G.locationSize*H)*B,D)}else{if(Mt.isInstancedBufferAttribute){for(let E=0;E<G.locationSize;E++)d(G.location+E,Mt.meshPerAttribute);x.isInstancedMesh!==!0&&Z._maxInstanceCount===void 0&&(Z._maxInstanceCount=Mt.meshPerAttribute*Mt.count)}else for(let E=0;E<G.locationSize;E++)m(G.location+E);i.bindBuffer(i.ARRAY_BUFFER,ee);for(let E=0;E<G.locationSize;E++)v(G.location+E,Ct/G.locationSize,k,At,Ct*B,Ct/G.locationSize*E*B,D)}}else if(j!==void 0){let At=j[ut];if(At!==void 0)switch(At.length){case 2:i.vertexAttrib2fv(G.location,At);break;case 3:i.vertexAttrib3fv(G.location,At);break;case 4:i.vertexAttrib4fv(G.location,At);break;default:i.vertexAttrib1fv(G.location,At)}}}}A()}function R(){P();for(let x in n){let N=n[x];for(let z in N){let Z=N[z];for(let $ in Z)h(Z[$].object),delete Z[$];delete N[z]}delete n[x]}}function T(x){if(n[x.id]===void 0)return;let N=n[x.id];for(let z in N){let Z=N[z];for(let $ in Z)h(Z[$].object),delete Z[$];delete N[z]}delete n[x.id]}function w(x){for(let N in n){let z=n[N];if(z[x.id]===void 0)continue;let Z=z[x.id];for(let $ in Z)h(Z[$].object),delete Z[$];delete z[x.id]}}function P(){y(),o=!0,r!==s&&(r=s,c(r.object))}function y(){s.geometry=null,s.program=null,s.wireframe=!1}return{setup:a,reset:P,resetDefaultState:y,dispose:R,releaseStatesOfGeometry:T,releaseStatesOfProgram:w,initAttributes:_,enableAttribute:m,disableUnusedAttributes:A}}function Vy(i,t,e){let n;function s(c){n=c}function r(c,h){i.drawArrays(n,c,h),e.update(h,n,1)}function o(c,h,u){u!==0&&(i.drawArraysInstanced(n,c,h,u),e.update(h,n,u))}function a(c,h,u){if(u===0)return;t.get("WEBGL_multi_draw").multiDrawArraysWEBGL(n,c,0,h,0,u);let p=0;for(let g=0;g<u;g++)p+=h[g];e.update(p,n,1)}function l(c,h,u,f){if(u===0)return;let p=t.get("WEBGL_multi_draw");if(p===null)for(let g=0;g<c.length;g++)o(c[g],h[g],f[g]);else{p.multiDrawArraysInstancedWEBGL(n,c,0,h,0,f,0,u);let g=0;for(let _=0;_<u;_++)g+=h[_]*f[_];e.update(g,n,1)}}this.setMode=s,this.render=r,this.renderInstances=o,this.renderMultiDraw=a,this.renderMultiDrawInstances=l}function Qy(i,t,e,n){let s;function r(){if(s!==void 0)return s;if(t.has("EXT_texture_filter_anisotropic")===!0){let w=t.get("EXT_texture_filter_anisotropic");s=i.getParameter(w.MAX_TEXTURE_MAX_ANISOTROPY_EXT)}else s=0;return s}function o(w){return!(w!==bi&&n.convert(w)!==i.getParameter(i.IMPLEMENTATION_COLOR_READ_FORMAT))}function a(w){let P=w===ir&&(t.has("EXT_color_buffer_half_float")||t.has("EXT_color_buffer_float"));return!(w!==ss&&n.convert(w)!==i.getParameter(i.IMPLEMENTATION_COLOR_READ_TYPE)&&w!==Hi&&!P)}function l(w){if(w==="highp"){if(i.getShaderPrecisionFormat(i.VERTEX_SHADER,i.HIGH_FLOAT).precision>0&&i.getShaderPrecisionFormat(i.FRAGMENT_SHADER,i.HIGH_FLOAT).precision>0)return"highp";w="mediump"}return w==="mediump"&&i.getShaderPrecisionFormat(i.VERTEX_SHADER,i.MEDIUM_FLOAT).precision>0&&i.getShaderPrecisionFormat(i.FRAGMENT_SHADER,i.MEDIUM_FLOAT).precision>0?"mediump":"lowp"}let c=e.precision!==void 0?e.precision:"highp",h=l(c);h!==c&&(console.warn("THREE.WebGLRenderer:",c,"not supported, using",h,"instead."),c=h);let u=e.logarithmicDepthBuffer===!0,f=e.reverseDepthBuffer===!0&&t.has("EXT_clip_control"),p=i.getParameter(i.MAX_TEXTURE_IMAGE_UNITS),g=i.getParameter(i.MAX_VERTEX_TEXTURE_IMAGE_UNITS),_=i.getParameter(i.MAX_TEXTURE_SIZE),m=i.getParameter(i.MAX_CUBE_MAP_TEXTURE_SIZE),d=i.getParameter(i.MAX_VERTEX_ATTRIBS),A=i.getParameter(i.MAX_VERTEX_UNIFORM_VECTORS),v=i.getParameter(i.MAX_VARYING_VECTORS),M=i.getParameter(i.MAX_FRAGMENT_UNIFORM_VECTORS),R=g>0,T=i.getParameter(i.MAX_SAMPLES);return{isWebGL2:!0,getMaxAnisotropy:r,getMaxPrecision:l,textureFormatReadable:o,textureTypeReadable:a,precision:c,logarithmicDepthBuffer:u,reverseDepthBuffer:f,maxTextures:p,maxVertexTextures:g,maxTextureSize:_,maxCubemapSize:m,maxAttributes:d,maxVertexUniforms:A,maxVaryings:v,maxFragmentUniforms:M,vertexTextures:R,maxSamples:T}}function Gy(i){let t=this,e=null,n=0,s=!1,r=!1,o=new Ji,a=new ie,l={value:null,needsUpdate:!1};this.uniform=l,this.numPlanes=0,this.numIntersection=0,this.init=function(u,f){let p=u.length!==0||f||n!==0||s;return s=f,n=u.length,p},this.beginShadows=function(){r=!0,h(null)},this.endShadows=function(){r=!1},this.setGlobalState=function(u,f){e=h(u,f,0)},this.setState=function(u,f,p){let g=u.clippingPlanes,_=u.clipIntersection,m=u.clipShadows,d=i.get(u);if(!s||g===null||g.length===0||r&&!m)r?h(null):c();else{let A=r?0:n,v=A*4,M=d.clippingState||null;l.value=M,M=h(g,f,v,p);for(let R=0;R!==v;++R)M[R]=e[R];d.clippingState=M,this.numIntersection=_?this.numPlanes:0,this.numPlanes+=A}};function c(){l.value!==e&&(l.value=e,l.needsUpdate=n>0),t.numPlanes=n,t.numIntersection=0}function h(u,f,p,g){let _=u!==null?u.length:0,m=null;if(_!==0){if(m=l.value,g!==!0||m===null){let d=p+_*4,A=f.matrixWorldInverse;a.getNormalMatrix(A),(m===null||m.length<d)&&(m=new Float32Array(d));for(let v=0,M=p;v!==_;++v,M+=4)o.copy(u[v]).applyMatrix4(A,a),o.normal.toArray(m,M),m[M+3]=o.constant}l.value=m,l.needsUpdate=!0}return t.numPlanes=_,t.numIntersection=0,m}}function Wy(i){let t=new WeakMap;function e(o,a){return a===kc?o.mapping=Br:a===Hc&&(o.mapping=kr),o}function n(o){if(o&&o.isTexture){let a=o.mapping;if(a===kc||a===Hc)if(t.has(o)){let l=t.get(o).texture;return e(l,o.mapping)}else{let l=o.image;if(l&&l.height>0){let c=new dc(l.height);return c.fromEquirectangularTexture(i,o),t.set(o,c),o.addEventListener("dispose",s),e(c.texture,o.mapping)}else return null}}return o}function s(o){let a=o.target;a.removeEventListener("dispose",s);let l=t.get(a);l!==void 0&&(t.delete(a),l.dispose())}function r(){t=new WeakMap}return{get:n,dispose:r}}var Ho=4,ep=[.125,.215,.35,.446,.526,.582],Xr=20,Cu=new Ya,np=new re,Iu=null,Pu=0,Lu=0,Du=!1,Wr=(1+Math.sqrt(5))/2,ko=1/Wr,ip=[new Q(-Wr,ko,0),new Q(Wr,ko,0),new Q(-ko,0,Wr),new Q(ko,0,Wr),new Q(0,Wr,-ko),new Q(0,Wr,ko),new Q(-1,1,-1),new Q(1,1,-1),new Q(-1,1,1),new Q(1,1,1)],Xy=new Q,Vo=class{constructor(t){this._renderer=t,this._pingPongRenderTarget=null,this._lodMax=0,this._cubeSize=0,this._lodPlanes=[],this._sizeLods=[],this._sigmas=[],this._blurMaterial=null,this._cubemapMaterial=null,this._equirectMaterial=null,this._compileMaterial(this._blurMaterial)}fromScene(t,e=0,n=.1,s=100,r={}){let{size:o=256,position:a=Xy}=r;Iu=this._renderer.getRenderTarget(),Pu=this._renderer.getActiveCubeFace(),Lu=this._renderer.getActiveMipmapLevel(),Du=this._renderer.xr.enabled,this._renderer.xr.enabled=!1,this._setSize(o);let l=this._allocateTargets();return l.depthBuffer=!0,this._sceneToCubeUV(t,n,s,l,a),e>0&&this._blur(l,0,0,e),this._applyPMREM(l),this._cleanup(l),l}fromEquirectangular(t,e=null){return this._fromTexture(t,e)}fromCubemap(t,e=null){return this._fromTexture(t,e)}compileCubemapShader(){this._cubemapMaterial===null&&(this._cubemapMaterial=op(),this._compileMaterial(this._cubemapMaterial))}compileEquirectangularShader(){this._equirectMaterial===null&&(this._equirectMaterial=rp(),this._compileMaterial(this._equirectMaterial))}dispose(){this._dispose(),this._cubemapMaterial!==null&&this._cubemapMaterial.dispose(),this._equirectMaterial!==null&&this._equirectMaterial.dispose()}_setSize(t){this._lodMax=Math.floor(Math.log2(t)),this._cubeSize=Math.pow(2,this._lodMax)}_dispose(){this._blurMaterial!==null&&this._blurMaterial.dispose(),this._pingPongRenderTarget!==null&&this._pingPongRenderTarget.dispose();for(let t=0;t<this._lodPlanes.length;t++)this._lodPlanes[t].dispose()}_cleanup(t){this._renderer.setRenderTarget(Iu,Pu,Lu),this._renderer.xr.enabled=Du,t.scissorTest=!1,b0(t,0,0,t.width,t.height)}_fromTexture(t,e){t.mapping===Br||t.mapping===kr?this._setSize(t.image.length===0?16:t.image[0].width||t.image[0].image.width):this._setSize(t.image.width/4),Iu=this._renderer.getRenderTarget(),Pu=this._renderer.getActiveCubeFace(),Lu=this._renderer.getActiveMipmapLevel(),Du=this._renderer.xr.enabled,this._renderer.xr.enabled=!1;let n=e||this._allocateTargets();return this._textureToCubeUV(t,n),this._applyPMREM(n),this._cleanup(n),n}_allocateTargets(){let t=3*Math.max(this._cubeSize,112),e=4*this._cubeSize,n={magFilter:Oi,minFilter:Oi,generateMipmaps:!1,type:ir,format:bi,colorSpace:Ir,depthBuffer:!1},s=sp(t,e,n);if(this._pingPongRenderTarget===null||this._pingPongRenderTarget.width!==t||this._pingPongRenderTarget.height!==e){this._pingPongRenderTarget!==null&&this._dispose(),this._pingPongRenderTarget=sp(t,e,n);let{_lodMax:r}=this;({sizeLods:this._sizeLods,lodPlanes:this._lodPlanes,sigmas:this._sigmas}=qy(r)),this._blurMaterial=Yy(r,t,e)}return s}_compileMaterial(t){let e=new Yt(this._lodPlanes[0],t);this._renderer.compile(e,Cu)}_sceneToCubeUV(t,e,n,s,r){let l=new In(90,1,e,n),c=[1,-1,1,1,1,1],h=[1,1,1,-1,-1,-1],u=this._renderer,f=u.autoClear,p=u.toneMapping;u.getClearColor(np),u.toneMapping=ki,u.autoClear=!1;let g=new on({name:"PMREM.Background",side:Pn,depthWrite:!1,depthTest:!1}),_=new Yt(new es,g),m=!1,d=t.background;d?d.isColor&&(g.color.copy(d),t.background=null,m=!0):(g.color.copy(np),m=!0);for(let A=0;A<6;A++){let v=A%3;v===0?(l.up.set(0,c[A],0),l.position.set(r.x,r.y,r.z),l.lookAt(r.x+h[A],r.y,r.z)):v===1?(l.up.set(0,0,c[A]),l.position.set(r.x,r.y,r.z),l.lookAt(r.x,r.y+h[A],r.z)):(l.up.set(0,c[A],0),l.position.set(r.x,r.y,r.z),l.lookAt(r.x,r.y,r.z+h[A]));let M=this._cubeSize;b0(s,v*M,A>2?M:0,M,M),u.setRenderTarget(s),m&&u.render(_,l),u.render(t,l)}_.geometry.dispose(),_.material.dispose(),u.toneMapping=p,u.autoClear=f,t.background=d}_textureToCubeUV(t,e){let n=this._renderer,s=t.mapping===Br||t.mapping===kr;s?(this._cubemapMaterial===null&&(this._cubemapMaterial=op()),this._cubemapMaterial.uniforms.flipEnvMap.value=t.isRenderTargetTexture===!1?-1:1):this._equirectMaterial===null&&(this._equirectMaterial=rp());let r=s?this._cubemapMaterial:this._equirectMaterial,o=new Yt(this._lodPlanes[0],r),a=r.uniforms;a.envMap.value=t;let l=this._cubeSize;b0(e,0,0,3*l,2*l),n.setRenderTarget(e),n.render(o,Cu)}_applyPMREM(t){let e=this._renderer,n=e.autoClear;e.autoClear=!1;let s=this._lodPlanes.length;for(let r=1;r<s;r++){let o=Math.sqrt(this._sigmas[r]*this._sigmas[r]-this._sigmas[r-1]*this._sigmas[r-1]),a=ip[(s-r-1)%ip.length];this._blur(t,r-1,r,o,a)}e.autoClear=n}_blur(t,e,n,s,r){let o=this._pingPongRenderTarget;this._halfBlur(t,o,e,n,s,"latitudinal",r),this._halfBlur(o,t,n,n,s,"longitudinal",r)}_halfBlur(t,e,n,s,r,o,a){let l=this._renderer,c=this._blurMaterial;o!=="latitudinal"&&o!=="longitudinal"&&console.error("blur direction must be either latitudinal or longitudinal!");let h=3,u=new Yt(this._lodPlanes[s],c),f=c.uniforms,p=this._sizeLods[n]-1,g=isFinite(r)?Math.PI/(2*p):2*Math.PI/(2*Xr-1),_=r/g,m=isFinite(r)?1+Math.floor(h*_):Xr;m>Xr&&console.warn(`sigmaRadians, ${r}, is too large and will clip, as it requested ${m} samples when the maximum is set to ${Xr}`);let d=[],A=0;for(let w=0;w<Xr;++w){let P=w/_,y=Math.exp(-P*P/2);d.push(y),w===0?A+=y:w<m&&(A+=2*y)}for(let w=0;w<d.length;w++)d[w]=d[w]/A;f.envMap.value=t.texture,f.samples.value=m,f.weights.value=d,f.latitudinal.value=o==="latitudinal",a&&(f.poleAxis.value=a);let{_lodMax:v}=this;f.dTheta.value=g,f.mipInt.value=v-n;let M=this._sizeLods[s],R=3*M*(s>v-Ho?s-v+Ho:0),T=4*(this._cubeSize-M);b0(e,R,T,3*M,2*M),l.setRenderTarget(e),l.render(u,Cu)}};function qy(i){let t=[],e=[],n=[],s=i,r=i-Ho+1+ep.length;for(let o=0;o<r;o++){let a=Math.pow(2,s);e.push(a);let l=1/a;o>i-Ho?l=ep[o-i+Ho-1]:o===0&&(l=0),n.push(l);let c=1/(a-2),h=-c,u=1+c,f=[h,h,u,h,u,u,h,h,u,u,h,u],p=6,g=6,_=3,m=2,d=1,A=new Float32Array(_*g*p),v=new Float32Array(m*g*p),M=new Float32Array(d*g*p);for(let T=0;T<p;T++){let w=T%3*2/3-1,P=T>2?0:-1,y=[w,P,0,w+2/3,P,0,w+2/3,P+1,0,w,P,0,w+2/3,P+1,0,w,P+1,0];A.set(y,_*g*T),v.set(f,m*g*T);let x=[T,T,T,T,T,T];M.set(x,d*g*T)}let R=new tn;R.setAttribute("position",new rn(A,_)),R.setAttribute("uv",new rn(v,m)),R.setAttribute("faceIndex",new rn(M,d)),t.push(R),s>Ho&&s--}return{lodPlanes:t,sizeLods:e,sigmas:n}}function sp(i,t,e){let n=new Mi(i,t,e);return n.texture.mapping=Ka,n.texture.name="PMREM.cubeUv",n.scissorTest=!0,n}function b0(i,t,e,n,s){i.viewport.set(t,e,n,s),i.scissor.set(t,e,n,s)}function Yy(i,t,e){let n=new Float32Array(Xr),s=new Q(0,1,0);return new wn({name:"SphericalGaussianBlur",defines:{n:Xr,CUBEUV_TEXEL_WIDTH:1/t,CUBEUV_TEXEL_HEIGHT:1/e,CUBEUV_MAX_MIP:`${i}.0`},uniforms:{envMap:{value:null},samples:{value:1},weights:{value:n},latitudinal:{value:!1},dTheta:{value:0},mipInt:{value:0},poleAxis:{value:s}},vertexShader:Qu(),fragmentShader:`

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
		`,blending:As,depthTest:!1,depthWrite:!1})}function rp(){return new wn({name:"EquirectangularToCubeUV",uniforms:{envMap:{value:null}},vertexShader:Qu(),fragmentShader:`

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
		`,blending:As,depthTest:!1,depthWrite:!1})}function op(){return new wn({name:"CubemapToCubeUV",uniforms:{envMap:{value:null},flipEnvMap:{value:-1}},vertexShader:Qu(),fragmentShader:`

			precision mediump float;
			precision mediump int;

			uniform float flipEnvMap;

			varying vec3 vOutputDirection;

			uniform samplerCube envMap;

			void main() {

				gl_FragColor = textureCube( envMap, vec3( flipEnvMap * vOutputDirection.x, vOutputDirection.yz ) );

			}
		`,blending:As,depthTest:!1,depthWrite:!1})}function Qu(){return`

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
	`}function Zy(i){let t=new WeakMap,e=null;function n(a){if(a&&a.isTexture){let l=a.mapping,c=l===kc||l===Hc,h=l===Br||l===kr;if(c||h){let u=t.get(a),f=u!==void 0?u.texture.pmremVersion:0;if(a.isRenderTargetTexture&&a.pmremVersion!==f)return e===null&&(e=new Vo(i)),u=c?e.fromEquirectangular(a,u):e.fromCubemap(a,u),u.texture.pmremVersion=a.pmremVersion,t.set(a,u),u.texture;if(u!==void 0)return u.texture;{let p=a.image;return c&&p&&p.height>0||h&&p&&s(p)?(e===null&&(e=new Vo(i)),u=c?e.fromEquirectangular(a):e.fromCubemap(a),u.texture.pmremVersion=a.pmremVersion,t.set(a,u),a.addEventListener("dispose",r),u.texture):null}}}return a}function s(a){let l=0,c=6;for(let h=0;h<c;h++)a[h]!==void 0&&l++;return l===c}function r(a){let l=a.target;l.removeEventListener("dispose",r);let c=t.get(l);c!==void 0&&(t.delete(l),c.dispose())}function o(){t=new WeakMap,e!==null&&(e.dispose(),e=null)}return{get:n,dispose:o}}function $y(i){let t={};function e(n){if(t[n]!==void 0)return t[n];let s;switch(n){case"WEBGL_depth_texture":s=i.getExtension("WEBGL_depth_texture")||i.getExtension("MOZ_WEBGL_depth_texture")||i.getExtension("WEBKIT_WEBGL_depth_texture");break;case"EXT_texture_filter_anisotropic":s=i.getExtension("EXT_texture_filter_anisotropic")||i.getExtension("MOZ_EXT_texture_filter_anisotropic")||i.getExtension("WEBKIT_EXT_texture_filter_anisotropic");break;case"WEBGL_compressed_texture_s3tc":s=i.getExtension("WEBGL_compressed_texture_s3tc")||i.getExtension("MOZ_WEBGL_compressed_texture_s3tc")||i.getExtension("WEBKIT_WEBGL_compressed_texture_s3tc");break;case"WEBGL_compressed_texture_pvrtc":s=i.getExtension("WEBGL_compressed_texture_pvrtc")||i.getExtension("WEBKIT_WEBGL_compressed_texture_pvrtc");break;default:s=i.getExtension(n)}return t[n]=s,s}return{has:function(n){return e(n)!==null},init:function(){e("EXT_color_buffer_float"),e("WEBGL_clip_cull_distance"),e("OES_texture_float_linear"),e("EXT_color_buffer_half_float"),e("WEBGL_multisampled_render_to_texture"),e("WEBGL_render_shared_exponent")},get:function(n){let s=e(n);return s===null&&sr("THREE.WebGLRenderer: "+n+" extension not supported."),s}}}function Ky(i,t,e,n){let s={},r=new WeakMap;function o(u){let f=u.target;f.index!==null&&t.remove(f.index);for(let g in f.attributes)t.remove(f.attributes[g]);f.removeEventListener("dispose",o),delete s[f.id];let p=r.get(f);p&&(t.remove(p),r.delete(f)),n.releaseStatesOfGeometry(f),f.isInstancedBufferGeometry===!0&&delete f._maxInstanceCount,e.memory.geometries--}function a(u,f){return s[f.id]===!0||(f.addEventListener("dispose",o),s[f.id]=!0,e.memory.geometries++),f}function l(u){let f=u.attributes;for(let p in f)t.update(f[p],i.ARRAY_BUFFER)}function c(u){let f=[],p=u.index,g=u.attributes.position,_=0;if(p!==null){let A=p.array;_=p.version;for(let v=0,M=A.length;v<M;v+=3){let R=A[v+0],T=A[v+1],w=A[v+2];f.push(R,T,T,w,w,R)}}else if(g!==void 0){let A=g.array;_=g.version;for(let v=0,M=A.length/3-1;v<M;v+=3){let R=v+0,T=v+1,w=v+2;f.push(R,T,T,w,w,R)}}else return;let m=new(bu(f)?Pa:Ia)(f,1);m.version=_;let d=r.get(u);d&&t.remove(d),r.set(u,m)}function h(u){let f=r.get(u);if(f){let p=u.index;p!==null&&f.version<p.version&&c(u)}else c(u);return r.get(u)}return{get:a,update:l,getWireframeAttribute:h}}function Jy(i,t,e){let n;function s(f){n=f}let r,o;function a(f){r=f.type,o=f.bytesPerElement}function l(f,p){i.drawElements(n,p,r,f*o),e.update(p,n,1)}function c(f,p,g){g!==0&&(i.drawElementsInstanced(n,p,r,f*o,g),e.update(p,n,g))}function h(f,p,g){if(g===0)return;t.get("WEBGL_multi_draw").multiDrawElementsWEBGL(n,p,0,r,f,0,g);let m=0;for(let d=0;d<g;d++)m+=p[d];e.update(m,n,1)}function u(f,p,g,_){if(g===0)return;let m=t.get("WEBGL_multi_draw");if(m===null)for(let d=0;d<f.length;d++)c(f[d]/o,p[d],_[d]);else{m.multiDrawElementsInstancedWEBGL(n,p,0,r,f,0,_,0,g);let d=0;for(let A=0;A<g;A++)d+=p[A]*_[A];e.update(d,n,1)}}this.setMode=s,this.setIndex=a,this.render=l,this.renderInstances=c,this.renderMultiDraw=h,this.renderMultiDrawInstances=u}function jy(i){let t={geometries:0,textures:0},e={frame:0,calls:0,triangles:0,points:0,lines:0};function n(r,o,a){switch(e.calls++,o){case i.TRIANGLES:e.triangles+=a*(r/3);break;case i.LINES:e.lines+=a*(r/2);break;case i.LINE_STRIP:e.lines+=a*(r-1);break;case i.LINE_LOOP:e.lines+=a*r;break;case i.POINTS:e.points+=a*r;break;default:console.error("THREE.WebGLInfo: Unknown draw mode:",o);break}}function s(){e.calls=0,e.triangles=0,e.points=0,e.lines=0}return{memory:t,render:e,programs:null,autoReset:!0,reset:s,update:n}}function tv(i,t,e){let n=new WeakMap,s=new Re;function r(o,a,l){let c=o.morphTargetInfluences,h=a.morphAttributes.position||a.morphAttributes.normal||a.morphAttributes.color,u=h!==void 0?h.length:0,f=n.get(a);if(f===void 0||f.count!==u){let y=function(){w.dispose(),n.delete(a),a.removeEventListener("dispose",y)};f!==void 0&&f.texture.dispose();let p=a.morphAttributes.position!==void 0,g=a.morphAttributes.normal!==void 0,_=a.morphAttributes.color!==void 0,m=a.morphAttributes.position||[],d=a.morphAttributes.normal||[],A=a.morphAttributes.color||[],v=0;p===!0&&(v=1),g===!0&&(v=2),_===!0&&(v=3);let M=a.attributes.position.count*v,R=1;M>t.maxTextureSize&&(R=Math.ceil(M/t.maxTextureSize),M=t.maxTextureSize);let T=new Float32Array(M*R*4*u),w=new Ra(T,M,R,u);w.type=Hi,w.needsUpdate=!0;let P=v*4;for(let x=0;x<u;x++){let N=m[x],z=d[x],Z=A[x],$=M*R*4*x;for(let ot=0;ot<N.count;ot++){let j=ot*P;p===!0&&(s.fromBufferAttribute(N,ot),T[$+j+0]=s.x,T[$+j+1]=s.y,T[$+j+2]=s.z,T[$+j+3]=0),g===!0&&(s.fromBufferAttribute(z,ot),T[$+j+4]=s.x,T[$+j+5]=s.y,T[$+j+6]=s.z,T[$+j+7]=0),_===!0&&(s.fromBufferAttribute(Z,ot),T[$+j+8]=s.x,T[$+j+9]=s.y,T[$+j+10]=s.z,T[$+j+11]=Z.itemSize===4?s.w:1)}}f={count:u,texture:w,size:new _t(M,R)},n.set(a,f),a.addEventListener("dispose",y)}if(o.isInstancedMesh===!0&&o.morphTexture!==null)l.getUniforms().setValue(i,"morphTexture",o.morphTexture,e);else{let p=0;for(let _=0;_<c.length;_++)p+=c[_];let g=a.morphTargetsRelative?1:1-p;l.getUniforms().setValue(i,"morphTargetBaseInfluence",g),l.getUniforms().setValue(i,"morphTargetInfluences",c)}l.getUniforms().setValue(i,"morphTargetsTexture",f.texture,e),l.getUniforms().setValue(i,"morphTargetsTextureSize",f.size)}return{update:r}}function ev(i,t,e,n){let s=new WeakMap;function r(l){let c=n.render.frame,h=l.geometry,u=t.get(l,h);if(s.get(u)!==c&&(t.update(u),s.set(u,c)),l.isInstancedMesh&&(l.hasEventListener("dispose",a)===!1&&l.addEventListener("dispose",a),s.get(l)!==c&&(e.update(l.instanceMatrix,i.ARRAY_BUFFER),l.instanceColor!==null&&e.update(l.instanceColor,i.ARRAY_BUFFER),s.set(l,c))),l.isSkinnedMesh){let f=l.skeleton;s.get(f)!==c&&(f.update(),s.set(f,c))}return u}function o(){s=new WeakMap}function a(l){let c=l.target;c.removeEventListener("dispose",a),e.remove(c.instanceMatrix),c.instanceColor!==null&&e.remove(c.instanceColor)}return{update:r,dispose:o}}var Ep=new Qn,ap=new Na(1,1),Tp=new Ra,Ap=new uc,Rp=new La,lp=[],cp=[],hp=new Float32Array(16),up=new Float32Array(9),fp=new Float32Array(4);function Qo(i,t,e){let n=i[0];if(n<=0||n>0)return i;let s=t*e,r=lp[s];if(r===void 0&&(r=new Float32Array(s),lp[s]=r),t!==0){n.toArray(r,0);for(let o=1,a=0;o!==t;++o)a+=e,i[o].toArray(r,a)}return r}function mn(i,t){if(i.length!==t.length)return!1;for(let e=0,n=i.length;e<n;e++)if(i[e]!==t[e])return!1;return!0}function gn(i,t){for(let e=0,n=t.length;e<n;e++)i[e]=t[e]}function T0(i,t){let e=cp[t];e===void 0&&(e=new Int32Array(t),cp[t]=e);for(let n=0;n!==t;++n)e[n]=i.allocateTextureUnit();return e}function nv(i,t){let e=this.cache;e[0]!==t&&(i.uniform1f(this.addr,t),e[0]=t)}function iv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2f(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(mn(e,t))return;i.uniform2fv(this.addr,t),gn(e,t)}}function sv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3f(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else if(t.r!==void 0)(e[0]!==t.r||e[1]!==t.g||e[2]!==t.b)&&(i.uniform3f(this.addr,t.r,t.g,t.b),e[0]=t.r,e[1]=t.g,e[2]=t.b);else{if(mn(e,t))return;i.uniform3fv(this.addr,t),gn(e,t)}}function rv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4f(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(mn(e,t))return;i.uniform4fv(this.addr,t),gn(e,t)}}function ov(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(mn(e,t))return;i.uniformMatrix2fv(this.addr,!1,t),gn(e,t)}else{if(mn(e,n))return;fp.set(n),i.uniformMatrix2fv(this.addr,!1,fp),gn(e,n)}}function av(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(mn(e,t))return;i.uniformMatrix3fv(this.addr,!1,t),gn(e,t)}else{if(mn(e,n))return;up.set(n),i.uniformMatrix3fv(this.addr,!1,up),gn(e,n)}}function lv(i,t){let e=this.cache,n=t.elements;if(n===void 0){if(mn(e,t))return;i.uniformMatrix4fv(this.addr,!1,t),gn(e,t)}else{if(mn(e,n))return;hp.set(n),i.uniformMatrix4fv(this.addr,!1,hp),gn(e,n)}}function cv(i,t){let e=this.cache;e[0]!==t&&(i.uniform1i(this.addr,t),e[0]=t)}function hv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2i(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(mn(e,t))return;i.uniform2iv(this.addr,t),gn(e,t)}}function uv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3i(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else{if(mn(e,t))return;i.uniform3iv(this.addr,t),gn(e,t)}}function fv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4i(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(mn(e,t))return;i.uniform4iv(this.addr,t),gn(e,t)}}function dv(i,t){let e=this.cache;e[0]!==t&&(i.uniform1ui(this.addr,t),e[0]=t)}function pv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y)&&(i.uniform2ui(this.addr,t.x,t.y),e[0]=t.x,e[1]=t.y);else{if(mn(e,t))return;i.uniform2uiv(this.addr,t),gn(e,t)}}function mv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z)&&(i.uniform3ui(this.addr,t.x,t.y,t.z),e[0]=t.x,e[1]=t.y,e[2]=t.z);else{if(mn(e,t))return;i.uniform3uiv(this.addr,t),gn(e,t)}}function gv(i,t){let e=this.cache;if(t.x!==void 0)(e[0]!==t.x||e[1]!==t.y||e[2]!==t.z||e[3]!==t.w)&&(i.uniform4ui(this.addr,t.x,t.y,t.z,t.w),e[0]=t.x,e[1]=t.y,e[2]=t.z,e[3]=t.w);else{if(mn(e,t))return;i.uniform4uiv(this.addr,t),gn(e,t)}}function yv(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s);let r;this.type===i.SAMPLER_2D_SHADOW?(ap.compareFunction=_u,r=ap):r=Ep,e.setTexture2D(t||r,s)}function vv(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTexture3D(t||Ap,s)}function _v(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTextureCube(t||Rp,s)}function xv(i,t,e){let n=this.cache,s=e.allocateTextureUnit();n[0]!==s&&(i.uniform1i(this.addr,s),n[0]=s),e.setTexture2DArray(t||Tp,s)}function Mv(i){switch(i){case 5126:return nv;case 35664:return iv;case 35665:return sv;case 35666:return rv;case 35674:return ov;case 35675:return av;case 35676:return lv;case 5124:case 35670:return cv;case 35667:case 35671:return hv;case 35668:case 35672:return uv;case 35669:case 35673:return fv;case 5125:return dv;case 36294:return pv;case 36295:return mv;case 36296:return gv;case 35678:case 36198:case 36298:case 36306:case 35682:return yv;case 35679:case 36299:case 36307:return vv;case 35680:case 36300:case 36308:case 36293:return _v;case 36289:case 36303:case 36311:case 36292:return xv}}function Sv(i,t){i.uniform1fv(this.addr,t)}function bv(i,t){let e=Qo(t,this.size,2);i.uniform2fv(this.addr,e)}function wv(i,t){let e=Qo(t,this.size,3);i.uniform3fv(this.addr,e)}function Ev(i,t){let e=Qo(t,this.size,4);i.uniform4fv(this.addr,e)}function Tv(i,t){let e=Qo(t,this.size,4);i.uniformMatrix2fv(this.addr,!1,e)}function Av(i,t){let e=Qo(t,this.size,9);i.uniformMatrix3fv(this.addr,!1,e)}function Rv(i,t){let e=Qo(t,this.size,16);i.uniformMatrix4fv(this.addr,!1,e)}function Cv(i,t){i.uniform1iv(this.addr,t)}function Iv(i,t){i.uniform2iv(this.addr,t)}function Pv(i,t){i.uniform3iv(this.addr,t)}function Lv(i,t){i.uniform4iv(this.addr,t)}function Dv(i,t){i.uniform1uiv(this.addr,t)}function Nv(i,t){i.uniform2uiv(this.addr,t)}function Uv(i,t){i.uniform3uiv(this.addr,t)}function Fv(i,t){i.uniform4uiv(this.addr,t)}function Ov(i,t,e){let n=this.cache,s=t.length,r=T0(e,s);mn(n,r)||(i.uniform1iv(this.addr,r),gn(n,r));for(let o=0;o!==s;++o)e.setTexture2D(t[o]||Ep,r[o])}function Bv(i,t,e){let n=this.cache,s=t.length,r=T0(e,s);mn(n,r)||(i.uniform1iv(this.addr,r),gn(n,r));for(let o=0;o!==s;++o)e.setTexture3D(t[o]||Ap,r[o])}function kv(i,t,e){let n=this.cache,s=t.length,r=T0(e,s);mn(n,r)||(i.uniform1iv(this.addr,r),gn(n,r));for(let o=0;o!==s;++o)e.setTextureCube(t[o]||Rp,r[o])}function Hv(i,t,e){let n=this.cache,s=t.length,r=T0(e,s);mn(n,r)||(i.uniform1iv(this.addr,r),gn(n,r));for(let o=0;o!==s;++o)e.setTexture2DArray(t[o]||Tp,r[o])}function zv(i){switch(i){case 5126:return Sv;case 35664:return bv;case 35665:return wv;case 35666:return Ev;case 35674:return Tv;case 35675:return Av;case 35676:return Rv;case 5124:case 35670:return Cv;case 35667:case 35671:return Iv;case 35668:case 35672:return Pv;case 35669:case 35673:return Lv;case 5125:return Dv;case 36294:return Nv;case 36295:return Uv;case 36296:return Fv;case 35678:case 36198:case 36298:case 36306:case 35682:return Ov;case 35679:case 36299:case 36307:return Bv;case 35680:case 36300:case 36308:case 36293:return kv;case 36289:case 36303:case 36311:case 36292:return Hv}}var Uu=class{constructor(t,e,n){this.id=t,this.addr=n,this.cache=[],this.type=e.type,this.setValue=Mv(e.type)}},Fu=class{constructor(t,e,n){this.id=t,this.addr=n,this.cache=[],this.type=e.type,this.size=e.size,this.setValue=zv(e.type)}},Ou=class{constructor(t){this.id=t,this.seq=[],this.map={}}setValue(t,e,n){let s=this.seq;for(let r=0,o=s.length;r!==o;++r){let a=s[r];a.setValue(t,e[a.id],n)}}},Nu=/(\w+)(\])?(\[|\.)?/g;function dp(i,t){i.seq.push(t),i.map[t.id]=t}function Vv(i,t,e){let n=i.name,s=n.length;for(Nu.lastIndex=0;;){let r=Nu.exec(n),o=Nu.lastIndex,a=r[1],l=r[2]==="]",c=r[3];if(l&&(a=a|0),c===void 0||c==="["&&o+2===s){dp(e,c===void 0?new Uu(a,i,t):new Fu(a,i,t));break}else{let u=e.map[a];u===void 0&&(u=new Ou(a),dp(e,u)),e=u}}}var zo=class{constructor(t,e){this.seq=[],this.map={};let n=t.getProgramParameter(e,t.ACTIVE_UNIFORMS);for(let s=0;s<n;++s){let r=t.getActiveUniform(e,s),o=t.getUniformLocation(e,r.name);Vv(r,o,this)}}setValue(t,e,n,s){let r=this.map[e];r!==void 0&&r.setValue(t,n,s)}setOptional(t,e,n){let s=e[n];s!==void 0&&this.setValue(t,n,s)}static upload(t,e,n,s){for(let r=0,o=e.length;r!==o;++r){let a=e[r],l=n[a.id];l.needsUpdate!==!1&&a.setValue(t,l.value,s)}}static seqWithValue(t,e){let n=[];for(let s=0,r=t.length;s!==r;++s){let o=t[s];o.id in e&&n.push(o)}return n}};function pp(i,t,e){let n=i.createShader(t);return i.shaderSource(n,e),i.compileShader(n),n}var Qv=37297,Gv=0;function Wv(i,t){let e=i.split(`
`),n=[],s=Math.max(t-6,0),r=Math.min(t+6,e.length);for(let o=s;o<r;o++){let a=o+1;n.push(`${a===t?">":" "} ${a}: ${e[o]}`)}return n.join(`
`)}var mp=new ie;function Xv(i){Ae._getMatrix(mp,Ae.workingColorSpace,i);let t=`mat3( ${mp.elements.map(e=>e.toFixed(4))} )`;switch(Ae.getTransfer(i)){case Ea:return[t,"LinearTransferOETF"];case De:return[t,"sRGBTransferOETF"];default:return console.warn("THREE.WebGLProgram: Unsupported color space: ",i),[t,"LinearTransferOETF"]}}function gp(i,t,e){let n=i.getShaderParameter(t,i.COMPILE_STATUS),s=i.getShaderInfoLog(t).trim();if(n&&s==="")return"";let r=/ERROR: 0:(\d+)/.exec(s);if(r){let o=parseInt(r[1]);return e.toUpperCase()+`

`+s+`

`+Wv(i.getShaderSource(t),o)}else return s}function qv(i,t){let e=Xv(t);return[`vec4 ${i}( vec4 value ) {`,`	return ${e[1]}( vec4( value.rgb * ${e[0]}, value.a ) );`,"}"].join(`
`)}function Yv(i,t){let e;switch(t){case Ad:e="Linear";break;case Rd:e="Reinhard";break;case Cd:e="Cineon";break;case Id:e="ACESFilmic";break;case Ld:e="AgX";break;case Dd:e="Neutral";break;case Pd:e="Custom";break;default:console.warn("THREE.WebGLProgram: Unsupported toneMapping:",t),e="Linear"}return"vec3 "+i+"( vec3 color ) { return "+e+"ToneMapping( color ); }"}var w0=new Q;function Zv(){Ae.getLuminanceCoefficients(w0);let i=w0.x.toFixed(4),t=w0.y.toFixed(4),e=w0.z.toFixed(4);return["float luminance( const in vec3 rgb ) {",`	const vec3 weights = vec3( ${i}, ${t}, ${e} );`,"	return dot( weights, rgb );","}"].join(`
`)}function $v(i){return[i.extensionClipCullDistance?"#extension GL_ANGLE_clip_cull_distance : require":"",i.extensionMultiDraw?"#extension GL_ANGLE_multi_draw : require":""].filter(sl).join(`
`)}function Kv(i){let t=[];for(let e in i){let n=i[e];n!==!1&&t.push("#define "+e+" "+n)}return t.join(`
`)}function Jv(i,t){let e={},n=i.getProgramParameter(t,i.ACTIVE_ATTRIBUTES);for(let s=0;s<n;s++){let r=i.getActiveAttrib(t,s),o=r.name,a=1;r.type===i.FLOAT_MAT2&&(a=2),r.type===i.FLOAT_MAT3&&(a=3),r.type===i.FLOAT_MAT4&&(a=4),e[o]={type:r.type,location:i.getAttribLocation(t,o),locationSize:a}}return e}function sl(i){return i!==""}function yp(i,t){let e=t.numSpotLightShadows+t.numSpotLightMaps-t.numSpotLightShadowsWithMaps;return i.replace(/NUM_DIR_LIGHTS/g,t.numDirLights).replace(/NUM_SPOT_LIGHTS/g,t.numSpotLights).replace(/NUM_SPOT_LIGHT_MAPS/g,t.numSpotLightMaps).replace(/NUM_SPOT_LIGHT_COORDS/g,e).replace(/NUM_RECT_AREA_LIGHTS/g,t.numRectAreaLights).replace(/NUM_POINT_LIGHTS/g,t.numPointLights).replace(/NUM_HEMI_LIGHTS/g,t.numHemiLights).replace(/NUM_DIR_LIGHT_SHADOWS/g,t.numDirLightShadows).replace(/NUM_SPOT_LIGHT_SHADOWS_WITH_MAPS/g,t.numSpotLightShadowsWithMaps).replace(/NUM_SPOT_LIGHT_SHADOWS/g,t.numSpotLightShadows).replace(/NUM_POINT_LIGHT_SHADOWS/g,t.numPointLightShadows)}function vp(i,t){return i.replace(/NUM_CLIPPING_PLANES/g,t.numClippingPlanes).replace(/UNION_CLIPPING_PLANES/g,t.numClippingPlanes-t.numClipIntersection)}var jv=/^[ \t]*#include +<([\w\d./]+)>/gm;function Bu(i){return i.replace(jv,e_)}var t_=new Map;function e_(i,t){let e=me[t];if(e===void 0){let n=t_.get(t);if(n!==void 0)e=me[n],console.warn('THREE.WebGLRenderer: Shader chunk "%s" has been deprecated. Use "%s" instead.',t,n);else throw new Error("Can not resolve #include <"+t+">")}return Bu(e)}var n_=/#pragma unroll_loop_start\s+for\s*\(\s*int\s+i\s*=\s*(\d+)\s*;\s*i\s*<\s*(\d+)\s*;\s*i\s*\+\+\s*\)\s*{([\s\S]+?)}\s+#pragma unroll_loop_end/g;function _p(i){return i.replace(n_,i_)}function i_(i,t,e,n){let s="";for(let r=parseInt(t);r<parseInt(e);r++)s+=n.replace(/\[\s*i\s*\]/g,"[ "+r+" ]").replace(/UNROLLED_LOOP_INDEX/g,r);return s}function xp(i){let t=`precision ${i.precision} float;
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
#define LOW_PRECISION`),t}function s_(i){let t="SHADOWMAP_TYPE_BASIC";return i.shadowMapType===su?t="SHADOWMAP_TYPE_PCF":i.shadowMapType===od?t="SHADOWMAP_TYPE_PCF_SOFT":i.shadowMapType===ns&&(t="SHADOWMAP_TYPE_VSM"),t}function r_(i){let t="ENVMAP_TYPE_CUBE";if(i.envMap)switch(i.envMapMode){case Br:case kr:t="ENVMAP_TYPE_CUBE";break;case Ka:t="ENVMAP_TYPE_CUBE_UV";break}return t}function o_(i){let t="ENVMAP_MODE_REFLECTION";return i.envMap&&i.envMapMode===kr&&(t="ENVMAP_MODE_REFRACTION"),t}function a_(i){let t="ENVMAP_BLENDING_NONE";if(i.envMap)switch(i.combine){case au:t="ENVMAP_BLENDING_MULTIPLY";break;case Ed:t="ENVMAP_BLENDING_MIX";break;case Td:t="ENVMAP_BLENDING_ADD";break}return t}function l_(i){let t=i.envMapCubeUVHeight;if(t===null)return null;let e=Math.log2(t)-2,n=1/t;return{texelWidth:1/(3*Math.max(Math.pow(2,e),112)),texelHeight:n,maxMip:e}}function c_(i,t,e,n){let s=i.getContext(),r=e.defines,o=e.vertexShader,a=e.fragmentShader,l=s_(e),c=r_(e),h=o_(e),u=a_(e),f=l_(e),p=$v(e),g=Kv(r),_=s.createProgram(),m,d,A=e.glslVersion?"#version "+e.glslVersion+`
`:"";e.isRawShaderMaterial?(m=["#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g].filter(sl).join(`
`),m.length>0&&(m+=`
`),d=["#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g].filter(sl).join(`
`),d.length>0&&(d+=`
`)):(m=[xp(e),"#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g,e.extensionClipCullDistance?"#define USE_CLIP_DISTANCE":"",e.batching?"#define USE_BATCHING":"",e.batchingColor?"#define USE_BATCHING_COLOR":"",e.instancing?"#define USE_INSTANCING":"",e.instancingColor?"#define USE_INSTANCING_COLOR":"",e.instancingMorph?"#define USE_INSTANCING_MORPH":"",e.useFog&&e.fog?"#define USE_FOG":"",e.useFog&&e.fogExp2?"#define FOG_EXP2":"",e.map?"#define USE_MAP":"",e.envMap?"#define USE_ENVMAP":"",e.envMap?"#define "+h:"",e.lightMap?"#define USE_LIGHTMAP":"",e.aoMap?"#define USE_AOMAP":"",e.bumpMap?"#define USE_BUMPMAP":"",e.normalMap?"#define USE_NORMALMAP":"",e.normalMapObjectSpace?"#define USE_NORMALMAP_OBJECTSPACE":"",e.normalMapTangentSpace?"#define USE_NORMALMAP_TANGENTSPACE":"",e.displacementMap?"#define USE_DISPLACEMENTMAP":"",e.emissiveMap?"#define USE_EMISSIVEMAP":"",e.anisotropy?"#define USE_ANISOTROPY":"",e.anisotropyMap?"#define USE_ANISOTROPYMAP":"",e.clearcoatMap?"#define USE_CLEARCOATMAP":"",e.clearcoatRoughnessMap?"#define USE_CLEARCOAT_ROUGHNESSMAP":"",e.clearcoatNormalMap?"#define USE_CLEARCOAT_NORMALMAP":"",e.iridescenceMap?"#define USE_IRIDESCENCEMAP":"",e.iridescenceThicknessMap?"#define USE_IRIDESCENCE_THICKNESSMAP":"",e.specularMap?"#define USE_SPECULARMAP":"",e.specularColorMap?"#define USE_SPECULAR_COLORMAP":"",e.specularIntensityMap?"#define USE_SPECULAR_INTENSITYMAP":"",e.roughnessMap?"#define USE_ROUGHNESSMAP":"",e.metalnessMap?"#define USE_METALNESSMAP":"",e.alphaMap?"#define USE_ALPHAMAP":"",e.alphaHash?"#define USE_ALPHAHASH":"",e.transmission?"#define USE_TRANSMISSION":"",e.transmissionMap?"#define USE_TRANSMISSIONMAP":"",e.thicknessMap?"#define USE_THICKNESSMAP":"",e.sheenColorMap?"#define USE_SHEEN_COLORMAP":"",e.sheenRoughnessMap?"#define USE_SHEEN_ROUGHNESSMAP":"",e.mapUv?"#define MAP_UV "+e.mapUv:"",e.alphaMapUv?"#define ALPHAMAP_UV "+e.alphaMapUv:"",e.lightMapUv?"#define LIGHTMAP_UV "+e.lightMapUv:"",e.aoMapUv?"#define AOMAP_UV "+e.aoMapUv:"",e.emissiveMapUv?"#define EMISSIVEMAP_UV "+e.emissiveMapUv:"",e.bumpMapUv?"#define BUMPMAP_UV "+e.bumpMapUv:"",e.normalMapUv?"#define NORMALMAP_UV "+e.normalMapUv:"",e.displacementMapUv?"#define DISPLACEMENTMAP_UV "+e.displacementMapUv:"",e.metalnessMapUv?"#define METALNESSMAP_UV "+e.metalnessMapUv:"",e.roughnessMapUv?"#define ROUGHNESSMAP_UV "+e.roughnessMapUv:"",e.anisotropyMapUv?"#define ANISOTROPYMAP_UV "+e.anisotropyMapUv:"",e.clearcoatMapUv?"#define CLEARCOATMAP_UV "+e.clearcoatMapUv:"",e.clearcoatNormalMapUv?"#define CLEARCOAT_NORMALMAP_UV "+e.clearcoatNormalMapUv:"",e.clearcoatRoughnessMapUv?"#define CLEARCOAT_ROUGHNESSMAP_UV "+e.clearcoatRoughnessMapUv:"",e.iridescenceMapUv?"#define IRIDESCENCEMAP_UV "+e.iridescenceMapUv:"",e.iridescenceThicknessMapUv?"#define IRIDESCENCE_THICKNESSMAP_UV "+e.iridescenceThicknessMapUv:"",e.sheenColorMapUv?"#define SHEEN_COLORMAP_UV "+e.sheenColorMapUv:"",e.sheenRoughnessMapUv?"#define SHEEN_ROUGHNESSMAP_UV "+e.sheenRoughnessMapUv:"",e.specularMapUv?"#define SPECULARMAP_UV "+e.specularMapUv:"",e.specularColorMapUv?"#define SPECULAR_COLORMAP_UV "+e.specularColorMapUv:"",e.specularIntensityMapUv?"#define SPECULAR_INTENSITYMAP_UV "+e.specularIntensityMapUv:"",e.transmissionMapUv?"#define TRANSMISSIONMAP_UV "+e.transmissionMapUv:"",e.thicknessMapUv?"#define THICKNESSMAP_UV "+e.thicknessMapUv:"",e.vertexTangents&&e.flatShading===!1?"#define USE_TANGENT":"",e.vertexColors?"#define USE_COLOR":"",e.vertexAlphas?"#define USE_COLOR_ALPHA":"",e.vertexUv1s?"#define USE_UV1":"",e.vertexUv2s?"#define USE_UV2":"",e.vertexUv3s?"#define USE_UV3":"",e.pointsUvs?"#define USE_POINTS_UV":"",e.flatShading?"#define FLAT_SHADED":"",e.skinning?"#define USE_SKINNING":"",e.morphTargets?"#define USE_MORPHTARGETS":"",e.morphNormals&&e.flatShading===!1?"#define USE_MORPHNORMALS":"",e.morphColors?"#define USE_MORPHCOLORS":"",e.morphTargetsCount>0?"#define MORPHTARGETS_TEXTURE_STRIDE "+e.morphTextureStride:"",e.morphTargetsCount>0?"#define MORPHTARGETS_COUNT "+e.morphTargetsCount:"",e.doubleSided?"#define DOUBLE_SIDED":"",e.flipSided?"#define FLIP_SIDED":"",e.shadowMapEnabled?"#define USE_SHADOWMAP":"",e.shadowMapEnabled?"#define "+l:"",e.sizeAttenuation?"#define USE_SIZEATTENUATION":"",e.numLightProbes>0?"#define USE_LIGHT_PROBES":"",e.logarithmicDepthBuffer?"#define USE_LOGDEPTHBUF":"",e.reverseDepthBuffer?"#define USE_REVERSEDEPTHBUF":"","uniform mat4 modelMatrix;","uniform mat4 modelViewMatrix;","uniform mat4 projectionMatrix;","uniform mat4 viewMatrix;","uniform mat3 normalMatrix;","uniform vec3 cameraPosition;","uniform bool isOrthographic;","#ifdef USE_INSTANCING","	attribute mat4 instanceMatrix;","#endif","#ifdef USE_INSTANCING_COLOR","	attribute vec3 instanceColor;","#endif","#ifdef USE_INSTANCING_MORPH","	uniform sampler2D morphTexture;","#endif","attribute vec3 position;","attribute vec3 normal;","attribute vec2 uv;","#ifdef USE_UV1","	attribute vec2 uv1;","#endif","#ifdef USE_UV2","	attribute vec2 uv2;","#endif","#ifdef USE_UV3","	attribute vec2 uv3;","#endif","#ifdef USE_TANGENT","	attribute vec4 tangent;","#endif","#if defined( USE_COLOR_ALPHA )","	attribute vec4 color;","#elif defined( USE_COLOR )","	attribute vec3 color;","#endif","#ifdef USE_SKINNING","	attribute vec4 skinIndex;","	attribute vec4 skinWeight;","#endif",`
`].filter(sl).join(`
`),d=[xp(e),"#define SHADER_TYPE "+e.shaderType,"#define SHADER_NAME "+e.shaderName,g,e.useFog&&e.fog?"#define USE_FOG":"",e.useFog&&e.fogExp2?"#define FOG_EXP2":"",e.alphaToCoverage?"#define ALPHA_TO_COVERAGE":"",e.map?"#define USE_MAP":"",e.matcap?"#define USE_MATCAP":"",e.envMap?"#define USE_ENVMAP":"",e.envMap?"#define "+c:"",e.envMap?"#define "+h:"",e.envMap?"#define "+u:"",f?"#define CUBEUV_TEXEL_WIDTH "+f.texelWidth:"",f?"#define CUBEUV_TEXEL_HEIGHT "+f.texelHeight:"",f?"#define CUBEUV_MAX_MIP "+f.maxMip+".0":"",e.lightMap?"#define USE_LIGHTMAP":"",e.aoMap?"#define USE_AOMAP":"",e.bumpMap?"#define USE_BUMPMAP":"",e.normalMap?"#define USE_NORMALMAP":"",e.normalMapObjectSpace?"#define USE_NORMALMAP_OBJECTSPACE":"",e.normalMapTangentSpace?"#define USE_NORMALMAP_TANGENTSPACE":"",e.emissiveMap?"#define USE_EMISSIVEMAP":"",e.anisotropy?"#define USE_ANISOTROPY":"",e.anisotropyMap?"#define USE_ANISOTROPYMAP":"",e.clearcoat?"#define USE_CLEARCOAT":"",e.clearcoatMap?"#define USE_CLEARCOATMAP":"",e.clearcoatRoughnessMap?"#define USE_CLEARCOAT_ROUGHNESSMAP":"",e.clearcoatNormalMap?"#define USE_CLEARCOAT_NORMALMAP":"",e.dispersion?"#define USE_DISPERSION":"",e.iridescence?"#define USE_IRIDESCENCE":"",e.iridescenceMap?"#define USE_IRIDESCENCEMAP":"",e.iridescenceThicknessMap?"#define USE_IRIDESCENCE_THICKNESSMAP":"",e.specularMap?"#define USE_SPECULARMAP":"",e.specularColorMap?"#define USE_SPECULAR_COLORMAP":"",e.specularIntensityMap?"#define USE_SPECULAR_INTENSITYMAP":"",e.roughnessMap?"#define USE_ROUGHNESSMAP":"",e.metalnessMap?"#define USE_METALNESSMAP":"",e.alphaMap?"#define USE_ALPHAMAP":"",e.alphaTest?"#define USE_ALPHATEST":"",e.alphaHash?"#define USE_ALPHAHASH":"",e.sheen?"#define USE_SHEEN":"",e.sheenColorMap?"#define USE_SHEEN_COLORMAP":"",e.sheenRoughnessMap?"#define USE_SHEEN_ROUGHNESSMAP":"",e.transmission?"#define USE_TRANSMISSION":"",e.transmissionMap?"#define USE_TRANSMISSIONMAP":"",e.thicknessMap?"#define USE_THICKNESSMAP":"",e.vertexTangents&&e.flatShading===!1?"#define USE_TANGENT":"",e.vertexColors||e.instancingColor||e.batchingColor?"#define USE_COLOR":"",e.vertexAlphas?"#define USE_COLOR_ALPHA":"",e.vertexUv1s?"#define USE_UV1":"",e.vertexUv2s?"#define USE_UV2":"",e.vertexUv3s?"#define USE_UV3":"",e.pointsUvs?"#define USE_POINTS_UV":"",e.gradientMap?"#define USE_GRADIENTMAP":"",e.flatShading?"#define FLAT_SHADED":"",e.doubleSided?"#define DOUBLE_SIDED":"",e.flipSided?"#define FLIP_SIDED":"",e.shadowMapEnabled?"#define USE_SHADOWMAP":"",e.shadowMapEnabled?"#define "+l:"",e.premultipliedAlpha?"#define PREMULTIPLIED_ALPHA":"",e.numLightProbes>0?"#define USE_LIGHT_PROBES":"",e.decodeVideoTexture?"#define DECODE_VIDEO_TEXTURE":"",e.decodeVideoTextureEmissive?"#define DECODE_VIDEO_TEXTURE_EMISSIVE":"",e.logarithmicDepthBuffer?"#define USE_LOGDEPTHBUF":"",e.reverseDepthBuffer?"#define USE_REVERSEDEPTHBUF":"","uniform mat4 viewMatrix;","uniform vec3 cameraPosition;","uniform bool isOrthographic;",e.toneMapping!==ki?"#define TONE_MAPPING":"",e.toneMapping!==ki?me.tonemapping_pars_fragment:"",e.toneMapping!==ki?Yv("toneMapping",e.toneMapping):"",e.dithering?"#define DITHERING":"",e.opaque?"#define OPAQUE":"",me.colorspace_pars_fragment,qv("linearToOutputTexel",e.outputColorSpace),Zv(),e.useDepthPacking?"#define DEPTH_PACKING "+e.depthPacking:"",`
`].filter(sl).join(`
`)),o=Bu(o),o=yp(o,e),o=vp(o,e),a=Bu(a),a=yp(a,e),a=vp(a,e),o=_p(o),a=_p(a),e.isRawShaderMaterial!==!0&&(A=`#version 300 es
`,m=[p,"#define attribute in","#define varying out","#define texture2D texture"].join(`
`)+`
`+m,d=["#define varying in",e.glslVersion===xu?"":"layout(location = 0) out highp vec4 pc_fragColor;",e.glslVersion===xu?"":"#define gl_FragColor pc_fragColor","#define gl_FragDepthEXT gl_FragDepth","#define texture2D texture","#define textureCube texture","#define texture2DProj textureProj","#define texture2DLodEXT textureLod","#define texture2DProjLodEXT textureProjLod","#define textureCubeLodEXT textureLod","#define texture2DGradEXT textureGrad","#define texture2DProjGradEXT textureProjGrad","#define textureCubeGradEXT textureGrad"].join(`
`)+`
`+d);let v=A+m+o,M=A+d+a,R=pp(s,s.VERTEX_SHADER,v),T=pp(s,s.FRAGMENT_SHADER,M);s.attachShader(_,R),s.attachShader(_,T),e.index0AttributeName!==void 0?s.bindAttribLocation(_,0,e.index0AttributeName):e.morphTargets===!0&&s.bindAttribLocation(_,0,"position"),s.linkProgram(_);function w(N){if(i.debug.checkShaderErrors){let z=s.getProgramInfoLog(_).trim(),Z=s.getShaderInfoLog(R).trim(),$=s.getShaderInfoLog(T).trim(),ot=!0,j=!0;if(s.getProgramParameter(_,s.LINK_STATUS)===!1)if(ot=!1,typeof i.debug.onShaderError=="function")i.debug.onShaderError(s,_,R,T);else{let ut=gp(s,R,"vertex"),G=gp(s,T,"fragment");console.error("THREE.WebGLProgram: Shader Error "+s.getError()+" - VALIDATE_STATUS "+s.getProgramParameter(_,s.VALIDATE_STATUS)+`

Material Name: `+N.name+`
Material Type: `+N.type+`

Program Info Log: `+z+`
`+ut+`
`+G)}else z!==""?console.warn("THREE.WebGLProgram: Program Info Log:",z):(Z===""||$==="")&&(j=!1);j&&(N.diagnostics={runnable:ot,programLog:z,vertexShader:{log:Z,prefix:m},fragmentShader:{log:$,prefix:d}})}s.deleteShader(R),s.deleteShader(T),P=new zo(s,_),y=Jv(s,_)}let P;this.getUniforms=function(){return P===void 0&&w(this),P};let y;this.getAttributes=function(){return y===void 0&&w(this),y};let x=e.rendererExtensionParallelShaderCompile===!1;return this.isReady=function(){return x===!1&&(x=s.getProgramParameter(_,Qv)),x},this.destroy=function(){n.releaseStatesOfProgram(this),s.deleteProgram(_),this.program=void 0},this.type=e.shaderType,this.name=e.shaderName,this.id=Gv++,this.cacheKey=t,this.usedTimes=1,this.program=_,this.vertexShader=R,this.fragmentShader=T,this}var h_=0,ku=class{constructor(){this.shaderCache=new Map,this.materialCache=new Map}update(t){let e=t.vertexShader,n=t.fragmentShader,s=this._getShaderStage(e),r=this._getShaderStage(n),o=this._getShaderCacheForMaterial(t);return o.has(s)===!1&&(o.add(s),s.usedTimes++),o.has(r)===!1&&(o.add(r),r.usedTimes++),this}remove(t){let e=this.materialCache.get(t);for(let n of e)n.usedTimes--,n.usedTimes===0&&this.shaderCache.delete(n.code);return this.materialCache.delete(t),this}getVertexShaderID(t){return this._getShaderStage(t.vertexShader).id}getFragmentShaderID(t){return this._getShaderStage(t.fragmentShader).id}dispose(){this.shaderCache.clear(),this.materialCache.clear()}_getShaderCacheForMaterial(t){let e=this.materialCache,n=e.get(t);return n===void 0&&(n=new Set,e.set(t,n)),n}_getShaderStage(t){let e=this.shaderCache,n=e.get(t);return n===void 0&&(n=new Hu(t),e.set(t,n)),n}},Hu=class{constructor(t){this.id=h_++,this.code=t,this.usedTimes=0}};function u_(i,t,e,n,s,r,o){let a=new Io,l=new ku,c=new Set,h=[],u=s.logarithmicDepthBuffer,f=s.vertexTextures,p=s.precision,g={MeshDepthMaterial:"depth",MeshDistanceMaterial:"distanceRGBA",MeshNormalMaterial:"normal",MeshBasicMaterial:"basic",MeshLambertMaterial:"lambert",MeshPhongMaterial:"phong",MeshToonMaterial:"toon",MeshStandardMaterial:"physical",MeshPhysicalMaterial:"physical",MeshMatcapMaterial:"matcap",LineBasicMaterial:"basic",LineDashedMaterial:"dashed",PointsMaterial:"points",ShadowMaterial:"shadow",SpriteMaterial:"sprite"};function _(y){return c.add(y),y===0?"uv":`uv${y}`}function m(y,x,N,z,Z){let $=z.fog,ot=Z.geometry,j=y.isMeshStandardMaterial?z.environment:null,ut=(y.isMeshStandardMaterial?e:t).get(y.envMap||j),G=ut&&ut.mapping===Ka?ut.image.height:null,Mt=g[y.type];y.precision!==null&&(p=s.getMaxPrecision(y.precision),p!==y.precision&&console.warn("THREE.WebGLProgram.getParameters:",y.precision,"not supported, using",p,"instead."));let At=ot.morphAttributes.position||ot.morphAttributes.normal||ot.morphAttributes.color,Ct=At!==void 0?At.length:0,Zt=0;ot.morphAttributes.position!==void 0&&(Zt=1),ot.morphAttributes.normal!==void 0&&(Zt=2),ot.morphAttributes.color!==void 0&&(Zt=3);let ee,k,B,D;if(Mt){let Ee=rs[Mt];ee=Ee.vertexShader,k=Ee.fragmentShader}else ee=y.vertexShader,k=y.fragmentShader,l.update(y),B=l.getVertexShaderID(y),D=l.getFragmentShaderID(y);let E=i.getRenderTarget(),at=i.state.buffers.depth.getReversed(),tt=Z.isInstancedMesh===!0,H=Z.isBatchedMesh===!0,it=!!y.map,W=!!y.matcap,V=!!ut,S=!!y.aoMap,et=!!y.lightMap,q=!!y.bumpMap,nt=!!y.normalMap,O=!!y.displacementMap,F=!!y.emissiveMap,ct=!!y.metalnessMap,C=!!y.roughnessMap,b=y.anisotropy>0,rt=y.clearcoat>0,pt=y.dispersion>0,St=y.iridescence>0,mt=y.sheen>0,Vt=y.transmission>0,Nt=b&&!!y.anisotropyMap,Bt=rt&&!!y.clearcoatMap,ue=rt&&!!y.clearcoatNormalMap,Tt=rt&&!!y.clearcoatRoughnessMap,Qt=St&&!!y.iridescenceMap,Ft=St&&!!y.iridescenceThicknessMap,qt=mt&&!!y.sheenColorMap,It=mt&&!!y.sheenRoughnessMap,Se=!!y.specularMap,fe=!!y.specularColorMap,Ue=!!y.specularIntensityMap,K=Vt&&!!y.transmissionMap,dt=Vt&&!!y.thicknessMap,gt=!!y.gradientMap,vt=!!y.alphaMap,Dt=y.alphaTest>0,zt=!!y.alphaHash,ae=!!y.extensions,ze=ki;y.toneMapped&&(E===null||E.isXRRenderTarget===!0)&&(ze=i.toneMapping);let ln={shaderID:Mt,shaderType:y.type,shaderName:y.name,vertexShader:ee,fragmentShader:k,defines:y.defines,customVertexShaderID:B,customFragmentShaderID:D,isRawShaderMaterial:y.isRawShaderMaterial===!0,glslVersion:y.glslVersion,precision:p,batching:H,batchingColor:H&&Z._colorsTexture!==null,instancing:tt,instancingColor:tt&&Z.instanceColor!==null,instancingMorph:tt&&Z.morphTexture!==null,supportsVertexTextures:f,outputColorSpace:E===null?i.outputColorSpace:E.isXRRenderTarget===!0?E.texture.colorSpace:Ir,alphaToCoverage:!!y.alphaToCoverage,map:it,matcap:W,envMap:V,envMapMode:V&&ut.mapping,envMapCubeUVHeight:G,aoMap:S,lightMap:et,bumpMap:q,normalMap:nt,displacementMap:f&&O,emissiveMap:F,normalMapObjectSpace:nt&&y.normalMapType===Od,normalMapTangentSpace:nt&&y.normalMapType===vu,metalnessMap:ct,roughnessMap:C,anisotropy:b,anisotropyMap:Nt,clearcoat:rt,clearcoatMap:Bt,clearcoatNormalMap:ue,clearcoatRoughnessMap:Tt,dispersion:pt,iridescence:St,iridescenceMap:Qt,iridescenceThicknessMap:Ft,sheen:mt,sheenColorMap:qt,sheenRoughnessMap:It,specularMap:Se,specularColorMap:fe,specularIntensityMap:Ue,transmission:Vt,transmissionMap:K,thicknessMap:dt,gradientMap:gt,opaque:y.transparent===!1&&y.blending===ws&&y.alphaToCoverage===!1,alphaMap:vt,alphaTest:Dt,alphaHash:zt,combine:y.combine,mapUv:it&&_(y.map.channel),aoMapUv:S&&_(y.aoMap.channel),lightMapUv:et&&_(y.lightMap.channel),bumpMapUv:q&&_(y.bumpMap.channel),normalMapUv:nt&&_(y.normalMap.channel),displacementMapUv:O&&_(y.displacementMap.channel),emissiveMapUv:F&&_(y.emissiveMap.channel),metalnessMapUv:ct&&_(y.metalnessMap.channel),roughnessMapUv:C&&_(y.roughnessMap.channel),anisotropyMapUv:Nt&&_(y.anisotropyMap.channel),clearcoatMapUv:Bt&&_(y.clearcoatMap.channel),clearcoatNormalMapUv:ue&&_(y.clearcoatNormalMap.channel),clearcoatRoughnessMapUv:Tt&&_(y.clearcoatRoughnessMap.channel),iridescenceMapUv:Qt&&_(y.iridescenceMap.channel),iridescenceThicknessMapUv:Ft&&_(y.iridescenceThicknessMap.channel),sheenColorMapUv:qt&&_(y.sheenColorMap.channel),sheenRoughnessMapUv:It&&_(y.sheenRoughnessMap.channel),specularMapUv:Se&&_(y.specularMap.channel),specularColorMapUv:fe&&_(y.specularColorMap.channel),specularIntensityMapUv:Ue&&_(y.specularIntensityMap.channel),transmissionMapUv:K&&_(y.transmissionMap.channel),thicknessMapUv:dt&&_(y.thicknessMap.channel),alphaMapUv:vt&&_(y.alphaMap.channel),vertexTangents:!!ot.attributes.tangent&&(nt||b),vertexColors:y.vertexColors,vertexAlphas:y.vertexColors===!0&&!!ot.attributes.color&&ot.attributes.color.itemSize===4,pointsUvs:Z.isPoints===!0&&!!ot.attributes.uv&&(it||vt),fog:!!$,useFog:y.fog===!0,fogExp2:!!$&&$.isFogExp2,flatShading:y.flatShading===!0,sizeAttenuation:y.sizeAttenuation===!0,logarithmicDepthBuffer:u,reverseDepthBuffer:at,skinning:Z.isSkinnedMesh===!0,morphTargets:ot.morphAttributes.position!==void 0,morphNormals:ot.morphAttributes.normal!==void 0,morphColors:ot.morphAttributes.color!==void 0,morphTargetsCount:Ct,morphTextureStride:Zt,numDirLights:x.directional.length,numPointLights:x.point.length,numSpotLights:x.spot.length,numSpotLightMaps:x.spotLightMap.length,numRectAreaLights:x.rectArea.length,numHemiLights:x.hemi.length,numDirLightShadows:x.directionalShadowMap.length,numPointLightShadows:x.pointShadowMap.length,numSpotLightShadows:x.spotShadowMap.length,numSpotLightShadowsWithMaps:x.numSpotLightShadowsWithMaps,numLightProbes:x.numLightProbes,numClippingPlanes:o.numPlanes,numClipIntersection:o.numIntersection,dithering:y.dithering,shadowMapEnabled:i.shadowMap.enabled&&N.length>0,shadowMapType:i.shadowMap.type,toneMapping:ze,decodeVideoTexture:it&&y.map.isVideoTexture===!0&&Ae.getTransfer(y.map.colorSpace)===De,decodeVideoTextureEmissive:F&&y.emissiveMap.isVideoTexture===!0&&Ae.getTransfer(y.emissiveMap.colorSpace)===De,premultipliedAlpha:y.premultipliedAlpha,doubleSided:y.side===jn,flipSided:y.side===Pn,useDepthPacking:y.depthPacking>=0,depthPacking:y.depthPacking||0,index0AttributeName:y.index0AttributeName,extensionClipCullDistance:ae&&y.extensions.clipCullDistance===!0&&n.has("WEBGL_clip_cull_distance"),extensionMultiDraw:(ae&&y.extensions.multiDraw===!0||H)&&n.has("WEBGL_multi_draw"),rendererExtensionParallelShaderCompile:n.has("KHR_parallel_shader_compile"),customProgramCacheKey:y.customProgramCacheKey()};return ln.vertexUv1s=c.has(1),ln.vertexUv2s=c.has(2),ln.vertexUv3s=c.has(3),c.clear(),ln}function d(y){let x=[];if(y.shaderID?x.push(y.shaderID):(x.push(y.customVertexShaderID),x.push(y.customFragmentShaderID)),y.defines!==void 0)for(let N in y.defines)x.push(N),x.push(y.defines[N]);return y.isRawShaderMaterial===!1&&(A(x,y),v(x,y),x.push(i.outputColorSpace)),x.push(y.customProgramCacheKey),x.join()}function A(y,x){y.push(x.precision),y.push(x.outputColorSpace),y.push(x.envMapMode),y.push(x.envMapCubeUVHeight),y.push(x.mapUv),y.push(x.alphaMapUv),y.push(x.lightMapUv),y.push(x.aoMapUv),y.push(x.bumpMapUv),y.push(x.normalMapUv),y.push(x.displacementMapUv),y.push(x.emissiveMapUv),y.push(x.metalnessMapUv),y.push(x.roughnessMapUv),y.push(x.anisotropyMapUv),y.push(x.clearcoatMapUv),y.push(x.clearcoatNormalMapUv),y.push(x.clearcoatRoughnessMapUv),y.push(x.iridescenceMapUv),y.push(x.iridescenceThicknessMapUv),y.push(x.sheenColorMapUv),y.push(x.sheenRoughnessMapUv),y.push(x.specularMapUv),y.push(x.specularColorMapUv),y.push(x.specularIntensityMapUv),y.push(x.transmissionMapUv),y.push(x.thicknessMapUv),y.push(x.combine),y.push(x.fogExp2),y.push(x.sizeAttenuation),y.push(x.morphTargetsCount),y.push(x.morphAttributeCount),y.push(x.numDirLights),y.push(x.numPointLights),y.push(x.numSpotLights),y.push(x.numSpotLightMaps),y.push(x.numHemiLights),y.push(x.numRectAreaLights),y.push(x.numDirLightShadows),y.push(x.numPointLightShadows),y.push(x.numSpotLightShadows),y.push(x.numSpotLightShadowsWithMaps),y.push(x.numLightProbes),y.push(x.shadowMapType),y.push(x.toneMapping),y.push(x.numClippingPlanes),y.push(x.numClipIntersection),y.push(x.depthPacking)}function v(y,x){a.disableAll(),x.supportsVertexTextures&&a.enable(0),x.instancing&&a.enable(1),x.instancingColor&&a.enable(2),x.instancingMorph&&a.enable(3),x.matcap&&a.enable(4),x.envMap&&a.enable(5),x.normalMapObjectSpace&&a.enable(6),x.normalMapTangentSpace&&a.enable(7),x.clearcoat&&a.enable(8),x.iridescence&&a.enable(9),x.alphaTest&&a.enable(10),x.vertexColors&&a.enable(11),x.vertexAlphas&&a.enable(12),x.vertexUv1s&&a.enable(13),x.vertexUv2s&&a.enable(14),x.vertexUv3s&&a.enable(15),x.vertexTangents&&a.enable(16),x.anisotropy&&a.enable(17),x.alphaHash&&a.enable(18),x.batching&&a.enable(19),x.dispersion&&a.enable(20),x.batchingColor&&a.enable(21),y.push(a.mask),a.disableAll(),x.fog&&a.enable(0),x.useFog&&a.enable(1),x.flatShading&&a.enable(2),x.logarithmicDepthBuffer&&a.enable(3),x.reverseDepthBuffer&&a.enable(4),x.skinning&&a.enable(5),x.morphTargets&&a.enable(6),x.morphNormals&&a.enable(7),x.morphColors&&a.enable(8),x.premultipliedAlpha&&a.enable(9),x.shadowMapEnabled&&a.enable(10),x.doubleSided&&a.enable(11),x.flipSided&&a.enable(12),x.useDepthPacking&&a.enable(13),x.dithering&&a.enable(14),x.transmission&&a.enable(15),x.sheen&&a.enable(16),x.opaque&&a.enable(17),x.pointsUvs&&a.enable(18),x.decodeVideoTexture&&a.enable(19),x.decodeVideoTextureEmissive&&a.enable(20),x.alphaToCoverage&&a.enable(21),y.push(a.mask)}function M(y){let x=g[y.type],N;if(x){let z=rs[x];N=$d.clone(z.uniforms)}else N=y.uniforms;return N}function R(y,x){let N;for(let z=0,Z=h.length;z<Z;z++){let $=h[z];if($.cacheKey===x){N=$,++N.usedTimes;break}}return N===void 0&&(N=new c_(i,x,y,r),h.push(N)),N}function T(y){if(--y.usedTimes===0){let x=h.indexOf(y);h[x]=h[h.length-1],h.pop(),y.destroy()}}function w(y){l.remove(y)}function P(){l.dispose()}return{getParameters:m,getProgramCacheKey:d,getUniforms:M,acquireProgram:R,releaseProgram:T,releaseShaderCache:w,programs:h,dispose:P}}function f_(){let i=new WeakMap;function t(o){return i.has(o)}function e(o){let a=i.get(o);return a===void 0&&(a={},i.set(o,a)),a}function n(o){i.delete(o)}function s(o,a,l){i.get(o)[a]=l}function r(){i=new WeakMap}return{has:t,get:e,remove:n,update:s,dispose:r}}function d_(i,t){return i.groupOrder!==t.groupOrder?i.groupOrder-t.groupOrder:i.renderOrder!==t.renderOrder?i.renderOrder-t.renderOrder:i.material.id!==t.material.id?i.material.id-t.material.id:i.z!==t.z?i.z-t.z:i.id-t.id}function Mp(i,t){return i.groupOrder!==t.groupOrder?i.groupOrder-t.groupOrder:i.renderOrder!==t.renderOrder?i.renderOrder-t.renderOrder:i.z!==t.z?t.z-i.z:i.id-t.id}function Sp(){let i=[],t=0,e=[],n=[],s=[];function r(){t=0,e.length=0,n.length=0,s.length=0}function o(u,f,p,g,_,m){let d=i[t];return d===void 0?(d={id:u.id,object:u,geometry:f,material:p,groupOrder:g,renderOrder:u.renderOrder,z:_,group:m},i[t]=d):(d.id=u.id,d.object=u,d.geometry=f,d.material=p,d.groupOrder=g,d.renderOrder=u.renderOrder,d.z=_,d.group=m),t++,d}function a(u,f,p,g,_,m){let d=o(u,f,p,g,_,m);p.transmission>0?n.push(d):p.transparent===!0?s.push(d):e.push(d)}function l(u,f,p,g,_,m){let d=o(u,f,p,g,_,m);p.transmission>0?n.unshift(d):p.transparent===!0?s.unshift(d):e.unshift(d)}function c(u,f){e.length>1&&e.sort(u||d_),n.length>1&&n.sort(f||Mp),s.length>1&&s.sort(f||Mp)}function h(){for(let u=t,f=i.length;u<f;u++){let p=i[u];if(p.id===null)break;p.id=null,p.object=null,p.geometry=null,p.material=null,p.group=null}}return{opaque:e,transmissive:n,transparent:s,init:r,push:a,unshift:l,finish:h,sort:c}}function p_(){let i=new WeakMap;function t(n,s){let r=i.get(n),o;return r===void 0?(o=new Sp,i.set(n,[o])):s>=r.length?(o=new Sp,r.push(o)):o=r[s],o}function e(){i=new WeakMap}return{get:t,dispose:e}}function m_(){let i={};return{get:function(t){if(i[t.id]!==void 0)return i[t.id];let e;switch(t.type){case"DirectionalLight":e={direction:new Q,color:new re};break;case"SpotLight":e={position:new Q,direction:new Q,color:new re,distance:0,coneCos:0,penumbraCos:0,decay:0};break;case"PointLight":e={position:new Q,color:new re,distance:0,decay:0};break;case"HemisphereLight":e={direction:new Q,skyColor:new re,groundColor:new re};break;case"RectAreaLight":e={color:new re,position:new Q,halfWidth:new Q,halfHeight:new Q};break}return i[t.id]=e,e}}}function g_(){let i={};return{get:function(t){if(i[t.id]!==void 0)return i[t.id];let e;switch(t.type){case"DirectionalLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new _t};break;case"SpotLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new _t};break;case"PointLight":e={shadowIntensity:1,shadowBias:0,shadowNormalBias:0,shadowRadius:1,shadowMapSize:new _t,shadowCameraNear:1,shadowCameraFar:1e3};break}return i[t.id]=e,e}}}var y_=0;function v_(i,t){return(t.castShadow?2:0)-(i.castShadow?2:0)+(t.map?1:0)-(i.map?1:0)}function __(i){let t=new m_,e=g_(),n={version:0,hash:{directionalLength:-1,pointLength:-1,spotLength:-1,rectAreaLength:-1,hemiLength:-1,numDirectionalShadows:-1,numPointShadows:-1,numSpotShadows:-1,numSpotMaps:-1,numLightProbes:-1},ambient:[0,0,0],probe:[],directional:[],directionalShadow:[],directionalShadowMap:[],directionalShadowMatrix:[],spot:[],spotLightMap:[],spotShadow:[],spotShadowMap:[],spotLightMatrix:[],rectArea:[],rectAreaLTC1:null,rectAreaLTC2:null,point:[],pointShadow:[],pointShadowMap:[],pointShadowMatrix:[],hemi:[],numSpotLightShadowsWithMaps:0,numLightProbes:0};for(let c=0;c<9;c++)n.probe.push(new Q);let s=new Q,r=new Oe,o=new Oe;function a(c){let h=0,u=0,f=0;for(let y=0;y<9;y++)n.probe[y].set(0,0,0);let p=0,g=0,_=0,m=0,d=0,A=0,v=0,M=0,R=0,T=0,w=0;c.sort(v_);for(let y=0,x=c.length;y<x;y++){let N=c[y],z=N.color,Z=N.intensity,$=N.distance,ot=N.shadow&&N.shadow.map?N.shadow.map.texture:null;if(N.isAmbientLight)h+=z.r*Z,u+=z.g*Z,f+=z.b*Z;else if(N.isLightProbe){for(let j=0;j<9;j++)n.probe[j].addScaledVector(N.sh.coefficients[j],Z);w++}else if(N.isDirectionalLight){let j=t.get(N);if(j.color.copy(N.color).multiplyScalar(N.intensity),N.castShadow){let ut=N.shadow,G=e.get(N);G.shadowIntensity=ut.intensity,G.shadowBias=ut.bias,G.shadowNormalBias=ut.normalBias,G.shadowRadius=ut.radius,G.shadowMapSize=ut.mapSize,n.directionalShadow[p]=G,n.directionalShadowMap[p]=ot,n.directionalShadowMatrix[p]=N.shadow.matrix,A++}n.directional[p]=j,p++}else if(N.isSpotLight){let j=t.get(N);j.position.setFromMatrixPosition(N.matrixWorld),j.color.copy(z).multiplyScalar(Z),j.distance=$,j.coneCos=Math.cos(N.angle),j.penumbraCos=Math.cos(N.angle*(1-N.penumbra)),j.decay=N.decay,n.spot[_]=j;let ut=N.shadow;if(N.map&&(n.spotLightMap[R]=N.map,R++,ut.updateMatrices(N),N.castShadow&&T++),n.spotLightMatrix[_]=ut.matrix,N.castShadow){let G=e.get(N);G.shadowIntensity=ut.intensity,G.shadowBias=ut.bias,G.shadowNormalBias=ut.normalBias,G.shadowRadius=ut.radius,G.shadowMapSize=ut.mapSize,n.spotShadow[_]=G,n.spotShadowMap[_]=ot,M++}_++}else if(N.isRectAreaLight){let j=t.get(N);j.color.copy(z).multiplyScalar(Z),j.halfWidth.set(N.width*.5,0,0),j.halfHeight.set(0,N.height*.5,0),n.rectArea[m]=j,m++}else if(N.isPointLight){let j=t.get(N);if(j.color.copy(N.color).multiplyScalar(N.intensity),j.distance=N.distance,j.decay=N.decay,N.castShadow){let ut=N.shadow,G=e.get(N);G.shadowIntensity=ut.intensity,G.shadowBias=ut.bias,G.shadowNormalBias=ut.normalBias,G.shadowRadius=ut.radius,G.shadowMapSize=ut.mapSize,G.shadowCameraNear=ut.camera.near,G.shadowCameraFar=ut.camera.far,n.pointShadow[g]=G,n.pointShadowMap[g]=ot,n.pointShadowMatrix[g]=N.shadow.matrix,v++}n.point[g]=j,g++}else if(N.isHemisphereLight){let j=t.get(N);j.skyColor.copy(N.color).multiplyScalar(Z),j.groundColor.copy(N.groundColor).multiplyScalar(Z),n.hemi[d]=j,d++}}m>0&&(i.has("OES_texture_float_linear")===!0?(n.rectAreaLTC1=kt.LTC_FLOAT_1,n.rectAreaLTC2=kt.LTC_FLOAT_2):(n.rectAreaLTC1=kt.LTC_HALF_1,n.rectAreaLTC2=kt.LTC_HALF_2)),n.ambient[0]=h,n.ambient[1]=u,n.ambient[2]=f;let P=n.hash;(P.directionalLength!==p||P.pointLength!==g||P.spotLength!==_||P.rectAreaLength!==m||P.hemiLength!==d||P.numDirectionalShadows!==A||P.numPointShadows!==v||P.numSpotShadows!==M||P.numSpotMaps!==R||P.numLightProbes!==w)&&(n.directional.length=p,n.spot.length=_,n.rectArea.length=m,n.point.length=g,n.hemi.length=d,n.directionalShadow.length=A,n.directionalShadowMap.length=A,n.pointShadow.length=v,n.pointShadowMap.length=v,n.spotShadow.length=M,n.spotShadowMap.length=M,n.directionalShadowMatrix.length=A,n.pointShadowMatrix.length=v,n.spotLightMatrix.length=M+R-T,n.spotLightMap.length=R,n.numSpotLightShadowsWithMaps=T,n.numLightProbes=w,P.directionalLength=p,P.pointLength=g,P.spotLength=_,P.rectAreaLength=m,P.hemiLength=d,P.numDirectionalShadows=A,P.numPointShadows=v,P.numSpotShadows=M,P.numSpotMaps=R,P.numLightProbes=w,n.version=y_++)}function l(c,h){let u=0,f=0,p=0,g=0,_=0,m=h.matrixWorldInverse;for(let d=0,A=c.length;d<A;d++){let v=c[d];if(v.isDirectionalLight){let M=n.directional[u];M.direction.setFromMatrixPosition(v.matrixWorld),s.setFromMatrixPosition(v.target.matrixWorld),M.direction.sub(s),M.direction.transformDirection(m),u++}else if(v.isSpotLight){let M=n.spot[p];M.position.setFromMatrixPosition(v.matrixWorld),M.position.applyMatrix4(m),M.direction.setFromMatrixPosition(v.matrixWorld),s.setFromMatrixPosition(v.target.matrixWorld),M.direction.sub(s),M.direction.transformDirection(m),p++}else if(v.isRectAreaLight){let M=n.rectArea[g];M.position.setFromMatrixPosition(v.matrixWorld),M.position.applyMatrix4(m),o.identity(),r.copy(v.matrixWorld),r.premultiply(m),o.extractRotation(r),M.halfWidth.set(v.width*.5,0,0),M.halfHeight.set(0,v.height*.5,0),M.halfWidth.applyMatrix4(o),M.halfHeight.applyMatrix4(o),g++}else if(v.isPointLight){let M=n.point[f];M.position.setFromMatrixPosition(v.matrixWorld),M.position.applyMatrix4(m),f++}else if(v.isHemisphereLight){let M=n.hemi[_];M.direction.setFromMatrixPosition(v.matrixWorld),M.direction.transformDirection(m),_++}}}return{setup:a,setupView:l,state:n}}function bp(i){let t=new __(i),e=[],n=[];function s(h){c.camera=h,e.length=0,n.length=0}function r(h){e.push(h)}function o(h){n.push(h)}function a(){t.setup(e)}function l(h){t.setupView(e,h)}let c={lightsArray:e,shadowsArray:n,camera:null,lights:t,transmissionRenderTarget:{}};return{init:s,state:c,setupLights:a,setupLightsView:l,pushLight:r,pushShadow:o}}function x_(i){let t=new WeakMap;function e(s,r=0){let o=t.get(s),a;return o===void 0?(a=new bp(i),t.set(s,[a])):r>=o.length?(a=new bp(i),o.push(a)):a=o[r],a}function n(){t=new WeakMap}return{get:e,dispose:n}}var M_=`void main() {
	gl_Position = vec4( position, 1.0 );
}`,S_=`uniform sampler2D shadow_pass;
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
}`;function b_(i,t,e){let n=new Do,s=new _t,r=new _t,o=new Re,a=new xc({depthPacking:Fd}),l=new Mc,c={},h=e.maxTextureSize,u={[bs]:Pn,[Pn]:bs,[jn]:jn},f=new wn({defines:{VSM_SAMPLES:8},uniforms:{shadow_pass:{value:null},resolution:{value:new _t},radius:{value:4}},vertexShader:M_,fragmentShader:S_}),p=f.clone();p.defines.HORIZONTAL_PASS=1;let g=new tn;g.setAttribute("position",new rn(new Float32Array([-1,-1,.5,3,-1,.5,-1,3,.5]),3));let _=new Yt(g,f),m=this;this.enabled=!1,this.autoUpdate=!0,this.needsUpdate=!1,this.type=su;let d=this.type;this.render=function(T,w,P){if(m.enabled===!1||m.autoUpdate===!1&&m.needsUpdate===!1||T.length===0)return;let y=i.getRenderTarget(),x=i.getActiveCubeFace(),N=i.getActiveMipmapLevel(),z=i.state;z.setBlending(As),z.buffers.color.setClear(1,1,1,1),z.buffers.depth.setTest(!0),z.setScissorTest(!1);let Z=d!==ns&&this.type===ns,$=d===ns&&this.type!==ns;for(let ot=0,j=T.length;ot<j;ot++){let ut=T[ot],G=ut.shadow;if(G===void 0){console.warn("THREE.WebGLShadowMap:",ut,"has no shadow.");continue}if(G.autoUpdate===!1&&G.needsUpdate===!1)continue;s.copy(G.mapSize);let Mt=G.getFrameExtents();if(s.multiply(Mt),r.copy(G.mapSize),(s.x>h||s.y>h)&&(s.x>h&&(r.x=Math.floor(h/Mt.x),s.x=r.x*Mt.x,G.mapSize.x=r.x),s.y>h&&(r.y=Math.floor(h/Mt.y),s.y=r.y*Mt.y,G.mapSize.y=r.y)),G.map===null||Z===!0||$===!0){let Ct=this.type!==ns?{minFilter:Zn,magFilter:Zn}:{};G.map!==null&&G.map.dispose(),G.map=new Mi(s.x,s.y,Ct),G.map.texture.name=ut.name+".shadowMap",G.camera.updateProjectionMatrix()}i.setRenderTarget(G.map),i.clear();let At=G.getViewportCount();for(let Ct=0;Ct<At;Ct++){let Zt=G.getViewport(Ct);o.set(r.x*Zt.x,r.y*Zt.y,r.x*Zt.z,r.y*Zt.w),z.viewport(o),G.updateMatrices(ut,Ct),n=G.getFrustum(),M(w,P,G.camera,ut,this.type)}G.isPointLightShadow!==!0&&this.type===ns&&A(G,P),G.needsUpdate=!1}d=this.type,m.needsUpdate=!1,i.setRenderTarget(y,x,N)};function A(T,w){let P=t.update(_);f.defines.VSM_SAMPLES!==T.blurSamples&&(f.defines.VSM_SAMPLES=T.blurSamples,p.defines.VSM_SAMPLES=T.blurSamples,f.needsUpdate=!0,p.needsUpdate=!0),T.mapPass===null&&(T.mapPass=new Mi(s.x,s.y)),f.uniforms.shadow_pass.value=T.map.texture,f.uniforms.resolution.value=T.mapSize,f.uniforms.radius.value=T.radius,i.setRenderTarget(T.mapPass),i.clear(),i.renderBufferDirect(w,null,P,f,_,null),p.uniforms.shadow_pass.value=T.mapPass.texture,p.uniforms.resolution.value=T.mapSize,p.uniforms.radius.value=T.radius,i.setRenderTarget(T.map),i.clear(),i.renderBufferDirect(w,null,P,p,_,null)}function v(T,w,P,y){let x=null,N=P.isPointLight===!0?T.customDistanceMaterial:T.customDepthMaterial;if(N!==void 0)x=N;else if(x=P.isPointLight===!0?l:a,i.localClippingEnabled&&w.clipShadows===!0&&Array.isArray(w.clippingPlanes)&&w.clippingPlanes.length!==0||w.displacementMap&&w.displacementScale!==0||w.alphaMap&&w.alphaTest>0||w.map&&w.alphaTest>0){let z=x.uuid,Z=w.uuid,$=c[z];$===void 0&&($={},c[z]=$);let ot=$[Z];ot===void 0&&(ot=x.clone(),$[Z]=ot,w.addEventListener("dispose",R)),x=ot}if(x.visible=w.visible,x.wireframe=w.wireframe,y===ns?x.side=w.shadowSide!==null?w.shadowSide:w.side:x.side=w.shadowSide!==null?w.shadowSide:u[w.side],x.alphaMap=w.alphaMap,x.alphaTest=w.alphaTest,x.map=w.map,x.clipShadows=w.clipShadows,x.clippingPlanes=w.clippingPlanes,x.clipIntersection=w.clipIntersection,x.displacementMap=w.displacementMap,x.displacementScale=w.displacementScale,x.displacementBias=w.displacementBias,x.wireframeLinewidth=w.wireframeLinewidth,x.linewidth=w.linewidth,P.isPointLight===!0&&x.isMeshDistanceMaterial===!0){let z=i.properties.get(x);z.light=P}return x}function M(T,w,P,y,x){if(T.visible===!1)return;if(T.layers.test(w.layers)&&(T.isMesh||T.isLine||T.isPoints)&&(T.castShadow||T.receiveShadow&&x===ns)&&(!T.frustumCulled||n.intersectsObject(T))){T.modelViewMatrix.multiplyMatrices(P.matrixWorldInverse,T.matrixWorld);let Z=t.update(T),$=T.material;if(Array.isArray($)){let ot=Z.groups;for(let j=0,ut=ot.length;j<ut;j++){let G=ot[j],Mt=$[G.materialIndex];if(Mt&&Mt.visible){let At=v(T,Mt,y,x);T.onBeforeShadow(i,T,w,P,Z,At,G),i.renderBufferDirect(P,null,Z,At,T,G),T.onAfterShadow(i,T,w,P,Z,At,G)}}}else if($.visible){let ot=v(T,$,y,x);T.onBeforeShadow(i,T,w,P,Z,ot,null),i.renderBufferDirect(P,null,Z,ot,T,null),T.onAfterShadow(i,T,w,P,Z,ot,null)}}let z=T.children;for(let Z=0,$=z.length;Z<$;Z++)M(z[Z],w,P,y,x)}function R(T){T.target.removeEventListener("dispose",R);for(let P in c){let y=c[P],x=T.target.uuid;x in y&&(y[x].dispose(),delete y[x])}}}var w_={[Lc]:Dc,[Nc]:Oc,[Uc]:Bc,[Rr]:Fc,[Dc]:Lc,[Oc]:Nc,[Bc]:Uc,[Fc]:Rr};function E_(i,t){function e(){let K=!1,dt=new Re,gt=null,vt=new Re(0,0,0,0);return{setMask:function(Dt){gt!==Dt&&!K&&(i.colorMask(Dt,Dt,Dt,Dt),gt=Dt)},setLocked:function(Dt){K=Dt},setClear:function(Dt,zt,ae,ze,ln){ln===!0&&(Dt*=ze,zt*=ze,ae*=ze),dt.set(Dt,zt,ae,ze),vt.equals(dt)===!1&&(i.clearColor(Dt,zt,ae,ze),vt.copy(dt))},reset:function(){K=!1,gt=null,vt.set(-1,0,0,0)}}}function n(){let K=!1,dt=!1,gt=null,vt=null,Dt=null;return{setReversed:function(zt){if(dt!==zt){let ae=t.get("EXT_clip_control");dt?ae.clipControlEXT(ae.LOWER_LEFT_EXT,ae.ZERO_TO_ONE_EXT):ae.clipControlEXT(ae.LOWER_LEFT_EXT,ae.NEGATIVE_ONE_TO_ONE_EXT);let ze=Dt;Dt=null,this.setClear(ze)}dt=zt},getReversed:function(){return dt},setTest:function(zt){zt?E(i.DEPTH_TEST):at(i.DEPTH_TEST)},setMask:function(zt){gt!==zt&&!K&&(i.depthMask(zt),gt=zt)},setFunc:function(zt){if(dt&&(zt=w_[zt]),vt!==zt){switch(zt){case Lc:i.depthFunc(i.NEVER);break;case Dc:i.depthFunc(i.ALWAYS);break;case Nc:i.depthFunc(i.LESS);break;case Rr:i.depthFunc(i.LEQUAL);break;case Uc:i.depthFunc(i.EQUAL);break;case Fc:i.depthFunc(i.GEQUAL);break;case Oc:i.depthFunc(i.GREATER);break;case Bc:i.depthFunc(i.NOTEQUAL);break;default:i.depthFunc(i.LEQUAL)}vt=zt}},setLocked:function(zt){K=zt},setClear:function(zt){Dt!==zt&&(dt&&(zt=1-zt),i.clearDepth(zt),Dt=zt)},reset:function(){K=!1,gt=null,vt=null,Dt=null,dt=!1}}}function s(){let K=!1,dt=null,gt=null,vt=null,Dt=null,zt=null,ae=null,ze=null,ln=null;return{setTest:function(Ee){K||(Ee?E(i.STENCIL_TEST):at(i.STENCIL_TEST))},setMask:function(Ee){dt!==Ee&&!K&&(i.stencilMask(Ee),dt=Ee)},setFunc:function(Ee,Dn,ii){(gt!==Ee||vt!==Dn||Dt!==ii)&&(i.stencilFunc(Ee,Dn,ii),gt=Ee,vt=Dn,Dt=ii)},setOp:function(Ee,Dn,ii){(zt!==Ee||ae!==Dn||ze!==ii)&&(i.stencilOp(Ee,Dn,ii),zt=Ee,ae=Dn,ze=ii)},setLocked:function(Ee){K=Ee},setClear:function(Ee){ln!==Ee&&(i.clearStencil(Ee),ln=Ee)},reset:function(){K=!1,dt=null,gt=null,vt=null,Dt=null,zt=null,ae=null,ze=null,ln=null}}}let r=new e,o=new n,a=new s,l=new WeakMap,c=new WeakMap,h={},u={},f=new WeakMap,p=[],g=null,_=!1,m=null,d=null,A=null,v=null,M=null,R=null,T=null,w=new re(0,0,0),P=0,y=!1,x=null,N=null,z=null,Z=null,$=null,ot=i.getParameter(i.MAX_COMBINED_TEXTURE_IMAGE_UNITS),j=!1,ut=0,G=i.getParameter(i.VERSION);G.indexOf("WebGL")!==-1?(ut=parseFloat(/^WebGL (\d)/.exec(G)[1]),j=ut>=1):G.indexOf("OpenGL ES")!==-1&&(ut=parseFloat(/^OpenGL ES (\d)/.exec(G)[1]),j=ut>=2);let Mt=null,At={},Ct=i.getParameter(i.SCISSOR_BOX),Zt=i.getParameter(i.VIEWPORT),ee=new Re().fromArray(Ct),k=new Re().fromArray(Zt);function B(K,dt,gt,vt){let Dt=new Uint8Array(4),zt=i.createTexture();i.bindTexture(K,zt),i.texParameteri(K,i.TEXTURE_MIN_FILTER,i.NEAREST),i.texParameteri(K,i.TEXTURE_MAG_FILTER,i.NEAREST);for(let ae=0;ae<gt;ae++)K===i.TEXTURE_3D||K===i.TEXTURE_2D_ARRAY?i.texImage3D(dt,0,i.RGBA,1,1,vt,0,i.RGBA,i.UNSIGNED_BYTE,Dt):i.texImage2D(dt+ae,0,i.RGBA,1,1,0,i.RGBA,i.UNSIGNED_BYTE,Dt);return zt}let D={};D[i.TEXTURE_2D]=B(i.TEXTURE_2D,i.TEXTURE_2D,1),D[i.TEXTURE_CUBE_MAP]=B(i.TEXTURE_CUBE_MAP,i.TEXTURE_CUBE_MAP_POSITIVE_X,6),D[i.TEXTURE_2D_ARRAY]=B(i.TEXTURE_2D_ARRAY,i.TEXTURE_2D_ARRAY,1,1),D[i.TEXTURE_3D]=B(i.TEXTURE_3D,i.TEXTURE_3D,1,1),r.setClear(0,0,0,1),o.setClear(1),a.setClear(0),E(i.DEPTH_TEST),o.setFunc(Rr),q(!1),nt(iu),E(i.CULL_FACE),S(As);function E(K){h[K]!==!0&&(i.enable(K),h[K]=!0)}function at(K){h[K]!==!1&&(i.disable(K),h[K]=!1)}function tt(K,dt){return u[K]!==dt?(i.bindFramebuffer(K,dt),u[K]=dt,K===i.DRAW_FRAMEBUFFER&&(u[i.FRAMEBUFFER]=dt),K===i.FRAMEBUFFER&&(u[i.DRAW_FRAMEBUFFER]=dt),!0):!1}function H(K,dt){let gt=p,vt=!1;if(K){gt=f.get(dt),gt===void 0&&(gt=[],f.set(dt,gt));let Dt=K.textures;if(gt.length!==Dt.length||gt[0]!==i.COLOR_ATTACHMENT0){for(let zt=0,ae=Dt.length;zt<ae;zt++)gt[zt]=i.COLOR_ATTACHMENT0+zt;gt.length=Dt.length,vt=!0}}else gt[0]!==i.BACK&&(gt[0]=i.BACK,vt=!0);vt&&i.drawBuffers(gt)}function it(K){return g!==K?(i.useProgram(K),g=K,!0):!1}let W={[$s]:i.FUNC_ADD,[ld]:i.FUNC_SUBTRACT,[cd]:i.FUNC_REVERSE_SUBTRACT};W[hd]=i.MIN,W[ud]=i.MAX;let V={[fd]:i.ZERO,[dd]:i.ONE,[pd]:i.SRC_COLOR,[rc]:i.SRC_ALPHA,[xd]:i.SRC_ALPHA_SATURATE,[vd]:i.DST_COLOR,[gd]:i.DST_ALPHA,[md]:i.ONE_MINUS_SRC_COLOR,[oc]:i.ONE_MINUS_SRC_ALPHA,[_d]:i.ONE_MINUS_DST_COLOR,[yd]:i.ONE_MINUS_DST_ALPHA,[Md]:i.CONSTANT_COLOR,[Sd]:i.ONE_MINUS_CONSTANT_COLOR,[bd]:i.CONSTANT_ALPHA,[wd]:i.ONE_MINUS_CONSTANT_ALPHA};function S(K,dt,gt,vt,Dt,zt,ae,ze,ln,Ee){if(K===As){_===!0&&(at(i.BLEND),_=!1);return}if(_===!1&&(E(i.BLEND),_=!0),K!==ad){if(K!==m||Ee!==y){if((d!==$s||M!==$s)&&(i.blendEquation(i.FUNC_ADD),d=$s,M=$s),Ee)switch(K){case ws:i.blendFuncSeparate(i.ONE,i.ONE_MINUS_SRC_ALPHA,i.ONE,i.ONE_MINUS_SRC_ALPHA);break;case Or:i.blendFunc(i.ONE,i.ONE);break;case ru:i.blendFuncSeparate(i.ZERO,i.ONE_MINUS_SRC_COLOR,i.ZERO,i.ONE);break;case ou:i.blendFuncSeparate(i.ZERO,i.SRC_COLOR,i.ZERO,i.SRC_ALPHA);break;default:console.error("THREE.WebGLState: Invalid blending: ",K);break}else switch(K){case ws:i.blendFuncSeparate(i.SRC_ALPHA,i.ONE_MINUS_SRC_ALPHA,i.ONE,i.ONE_MINUS_SRC_ALPHA);break;case Or:i.blendFunc(i.SRC_ALPHA,i.ONE);break;case ru:i.blendFuncSeparate(i.ZERO,i.ONE_MINUS_SRC_COLOR,i.ZERO,i.ONE);break;case ou:i.blendFunc(i.ZERO,i.SRC_COLOR);break;default:console.error("THREE.WebGLState: Invalid blending: ",K);break}A=null,v=null,R=null,T=null,w.set(0,0,0),P=0,m=K,y=Ee}return}Dt=Dt||dt,zt=zt||gt,ae=ae||vt,(dt!==d||Dt!==M)&&(i.blendEquationSeparate(W[dt],W[Dt]),d=dt,M=Dt),(gt!==A||vt!==v||zt!==R||ae!==T)&&(i.blendFuncSeparate(V[gt],V[vt],V[zt],V[ae]),A=gt,v=vt,R=zt,T=ae),(ze.equals(w)===!1||ln!==P)&&(i.blendColor(ze.r,ze.g,ze.b,ln),w.copy(ze),P=ln),m=K,y=!1}function et(K,dt){K.side===jn?at(i.CULL_FACE):E(i.CULL_FACE);let gt=K.side===Pn;dt&&(gt=!gt),q(gt),K.blending===ws&&K.transparent===!1?S(As):S(K.blending,K.blendEquation,K.blendSrc,K.blendDst,K.blendEquationAlpha,K.blendSrcAlpha,K.blendDstAlpha,K.blendColor,K.blendAlpha,K.premultipliedAlpha),o.setFunc(K.depthFunc),o.setTest(K.depthTest),o.setMask(K.depthWrite),r.setMask(K.colorWrite);let vt=K.stencilWrite;a.setTest(vt),vt&&(a.setMask(K.stencilWriteMask),a.setFunc(K.stencilFunc,K.stencilRef,K.stencilFuncMask),a.setOp(K.stencilFail,K.stencilZFail,K.stencilZPass)),F(K.polygonOffset,K.polygonOffsetFactor,K.polygonOffsetUnits),K.alphaToCoverage===!0?E(i.SAMPLE_ALPHA_TO_COVERAGE):at(i.SAMPLE_ALPHA_TO_COVERAGE)}function q(K){x!==K&&(K?i.frontFace(i.CW):i.frontFace(i.CCW),x=K)}function nt(K){K!==sd?(E(i.CULL_FACE),K!==N&&(K===iu?i.cullFace(i.BACK):K===rd?i.cullFace(i.FRONT):i.cullFace(i.FRONT_AND_BACK))):at(i.CULL_FACE),N=K}function O(K){K!==z&&(j&&i.lineWidth(K),z=K)}function F(K,dt,gt){K?(E(i.POLYGON_OFFSET_FILL),(Z!==dt||$!==gt)&&(i.polygonOffset(dt,gt),Z=dt,$=gt)):at(i.POLYGON_OFFSET_FILL)}function ct(K){K?E(i.SCISSOR_TEST):at(i.SCISSOR_TEST)}function C(K){K===void 0&&(K=i.TEXTURE0+ot-1),Mt!==K&&(i.activeTexture(K),Mt=K)}function b(K,dt,gt){gt===void 0&&(Mt===null?gt=i.TEXTURE0+ot-1:gt=Mt);let vt=At[gt];vt===void 0&&(vt={type:void 0,texture:void 0},At[gt]=vt),(vt.type!==K||vt.texture!==dt)&&(Mt!==gt&&(i.activeTexture(gt),Mt=gt),i.bindTexture(K,dt||D[K]),vt.type=K,vt.texture=dt)}function rt(){let K=At[Mt];K!==void 0&&K.type!==void 0&&(i.bindTexture(K.type,null),K.type=void 0,K.texture=void 0)}function pt(){try{i.compressedTexImage2D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function St(){try{i.compressedTexImage3D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function mt(){try{i.texSubImage2D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function Vt(){try{i.texSubImage3D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function Nt(){try{i.compressedTexSubImage2D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function Bt(){try{i.compressedTexSubImage3D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function ue(){try{i.texStorage2D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function Tt(){try{i.texStorage3D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function Qt(){try{i.texImage2D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function Ft(){try{i.texImage3D(...arguments)}catch(K){console.error("THREE.WebGLState:",K)}}function qt(K){ee.equals(K)===!1&&(i.scissor(K.x,K.y,K.z,K.w),ee.copy(K))}function It(K){k.equals(K)===!1&&(i.viewport(K.x,K.y,K.z,K.w),k.copy(K))}function Se(K,dt){let gt=c.get(dt);gt===void 0&&(gt=new WeakMap,c.set(dt,gt));let vt=gt.get(K);vt===void 0&&(vt=i.getUniformBlockIndex(dt,K.name),gt.set(K,vt))}function fe(K,dt){let vt=c.get(dt).get(K);l.get(dt)!==vt&&(i.uniformBlockBinding(dt,vt,K.__bindingPointIndex),l.set(dt,vt))}function Ue(){i.disable(i.BLEND),i.disable(i.CULL_FACE),i.disable(i.DEPTH_TEST),i.disable(i.POLYGON_OFFSET_FILL),i.disable(i.SCISSOR_TEST),i.disable(i.STENCIL_TEST),i.disable(i.SAMPLE_ALPHA_TO_COVERAGE),i.blendEquation(i.FUNC_ADD),i.blendFunc(i.ONE,i.ZERO),i.blendFuncSeparate(i.ONE,i.ZERO,i.ONE,i.ZERO),i.blendColor(0,0,0,0),i.colorMask(!0,!0,!0,!0),i.clearColor(0,0,0,0),i.depthMask(!0),i.depthFunc(i.LESS),o.setReversed(!1),i.clearDepth(1),i.stencilMask(4294967295),i.stencilFunc(i.ALWAYS,0,4294967295),i.stencilOp(i.KEEP,i.KEEP,i.KEEP),i.clearStencil(0),i.cullFace(i.BACK),i.frontFace(i.CCW),i.polygonOffset(0,0),i.activeTexture(i.TEXTURE0),i.bindFramebuffer(i.FRAMEBUFFER,null),i.bindFramebuffer(i.DRAW_FRAMEBUFFER,null),i.bindFramebuffer(i.READ_FRAMEBUFFER,null),i.useProgram(null),i.lineWidth(1),i.scissor(0,0,i.canvas.width,i.canvas.height),i.viewport(0,0,i.canvas.width,i.canvas.height),h={},Mt=null,At={},u={},f=new WeakMap,p=[],g=null,_=!1,m=null,d=null,A=null,v=null,M=null,R=null,T=null,w=new re(0,0,0),P=0,y=!1,x=null,N=null,z=null,Z=null,$=null,ee.set(0,0,i.canvas.width,i.canvas.height),k.set(0,0,i.canvas.width,i.canvas.height),r.reset(),o.reset(),a.reset()}return{buffers:{color:r,depth:o,stencil:a},enable:E,disable:at,bindFramebuffer:tt,drawBuffers:H,useProgram:it,setBlending:S,setMaterial:et,setFlipSided:q,setCullFace:nt,setLineWidth:O,setPolygonOffset:F,setScissorTest:ct,activeTexture:C,bindTexture:b,unbindTexture:rt,compressedTexImage2D:pt,compressedTexImage3D:St,texImage2D:Qt,texImage3D:Ft,updateUBOMapping:Se,uniformBlockBinding:fe,texStorage2D:ue,texStorage3D:Tt,texSubImage2D:mt,texSubImage3D:Vt,compressedTexSubImage2D:Nt,compressedTexSubImage3D:Bt,scissor:qt,viewport:It,reset:Ue}}function T_(i,t,e,n,s,r,o){let a=t.has("WEBGL_multisampled_render_to_texture")?t.get("WEBGL_multisampled_render_to_texture"):null,l=typeof navigator>"u"?!1:/OculusBrowser/g.test(navigator.userAgent),c=new _t,h=new WeakMap,u,f=new WeakMap,p=!1;try{p=typeof OffscreenCanvas<"u"&&new OffscreenCanvas(1,1).getContext("2d")!==null}catch{}function g(C,b){return p?new OffscreenCanvas(C,b):Aa("canvas")}function _(C,b,rt){let pt=1,St=ct(C);if((St.width>rt||St.height>rt)&&(pt=rt/Math.max(St.width,St.height)),pt<1)if(typeof HTMLImageElement<"u"&&C instanceof HTMLImageElement||typeof HTMLCanvasElement<"u"&&C instanceof HTMLCanvasElement||typeof ImageBitmap<"u"&&C instanceof ImageBitmap||typeof VideoFrame<"u"&&C instanceof VideoFrame){let mt=Math.floor(pt*St.width),Vt=Math.floor(pt*St.height);u===void 0&&(u=g(mt,Vt));let Nt=b?g(mt,Vt):u;return Nt.width=mt,Nt.height=Vt,Nt.getContext("2d").drawImage(C,0,0,mt,Vt),console.warn("THREE.WebGLRenderer: Texture has been resized from ("+St.width+"x"+St.height+") to ("+mt+"x"+Vt+")."),Nt}else return"data"in C&&console.warn("THREE.WebGLRenderer: Image in DataTexture is too big ("+St.width+"x"+St.height+")."),C;return C}function m(C){return C.generateMipmaps}function d(C){i.generateMipmap(C)}function A(C){return C.isWebGLCubeRenderTarget?i.TEXTURE_CUBE_MAP:C.isWebGL3DRenderTarget?i.TEXTURE_3D:C.isWebGLArrayRenderTarget||C.isCompressedArrayTexture?i.TEXTURE_2D_ARRAY:i.TEXTURE_2D}function v(C,b,rt,pt,St=!1){if(C!==null){if(i[C]!==void 0)return i[C];console.warn("THREE.WebGLRenderer: Attempt to use non-existing WebGL internal format '"+C+"'")}let mt=b;if(b===i.RED&&(rt===i.FLOAT&&(mt=i.R32F),rt===i.HALF_FLOAT&&(mt=i.R16F),rt===i.UNSIGNED_BYTE&&(mt=i.R8)),b===i.RED_INTEGER&&(rt===i.UNSIGNED_BYTE&&(mt=i.R8UI),rt===i.UNSIGNED_SHORT&&(mt=i.R16UI),rt===i.UNSIGNED_INT&&(mt=i.R32UI),rt===i.BYTE&&(mt=i.R8I),rt===i.SHORT&&(mt=i.R16I),rt===i.INT&&(mt=i.R32I)),b===i.RG&&(rt===i.FLOAT&&(mt=i.RG32F),rt===i.HALF_FLOAT&&(mt=i.RG16F),rt===i.UNSIGNED_BYTE&&(mt=i.RG8)),b===i.RG_INTEGER&&(rt===i.UNSIGNED_BYTE&&(mt=i.RG8UI),rt===i.UNSIGNED_SHORT&&(mt=i.RG16UI),rt===i.UNSIGNED_INT&&(mt=i.RG32UI),rt===i.BYTE&&(mt=i.RG8I),rt===i.SHORT&&(mt=i.RG16I),rt===i.INT&&(mt=i.RG32I)),b===i.RGB_INTEGER&&(rt===i.UNSIGNED_BYTE&&(mt=i.RGB8UI),rt===i.UNSIGNED_SHORT&&(mt=i.RGB16UI),rt===i.UNSIGNED_INT&&(mt=i.RGB32UI),rt===i.BYTE&&(mt=i.RGB8I),rt===i.SHORT&&(mt=i.RGB16I),rt===i.INT&&(mt=i.RGB32I)),b===i.RGBA_INTEGER&&(rt===i.UNSIGNED_BYTE&&(mt=i.RGBA8UI),rt===i.UNSIGNED_SHORT&&(mt=i.RGBA16UI),rt===i.UNSIGNED_INT&&(mt=i.RGBA32UI),rt===i.BYTE&&(mt=i.RGBA8I),rt===i.SHORT&&(mt=i.RGBA16I),rt===i.INT&&(mt=i.RGBA32I)),b===i.RGB&&rt===i.UNSIGNED_INT_5_9_9_9_REV&&(mt=i.RGB9_E5),b===i.RGBA){let Vt=St?Ea:Ae.getTransfer(pt);rt===i.FLOAT&&(mt=i.RGBA32F),rt===i.HALF_FLOAT&&(mt=i.RGBA16F),rt===i.UNSIGNED_BYTE&&(mt=Vt===De?i.SRGB8_ALPHA8:i.RGBA8),rt===i.UNSIGNED_SHORT_4_4_4_4&&(mt=i.RGBA4),rt===i.UNSIGNED_SHORT_5_5_5_1&&(mt=i.RGB5_A1)}return(mt===i.R16F||mt===i.R32F||mt===i.RG16F||mt===i.RG32F||mt===i.RGBA16F||mt===i.RGBA32F)&&t.get("EXT_color_buffer_float"),mt}function M(C,b){let rt;return C?b===null||b===nr||b===Hr?rt=i.DEPTH24_STENCIL8:b===Hi?rt=i.DEPTH32F_STENCIL8:b===Bo&&(rt=i.DEPTH24_STENCIL8,console.warn("DepthTexture: 16 bit depth attachment is not supported with stencil. Using 24-bit attachment.")):b===null||b===nr||b===Hr?rt=i.DEPTH_COMPONENT24:b===Hi?rt=i.DEPTH_COMPONENT32F:b===Bo&&(rt=i.DEPTH_COMPONENT16),rt}function R(C,b){return m(C)===!0||C.isFramebufferTexture&&C.minFilter!==Zn&&C.minFilter!==Oi?Math.log2(Math.max(b.width,b.height))+1:C.mipmaps!==void 0&&C.mipmaps.length>0?C.mipmaps.length:C.isCompressedTexture&&Array.isArray(C.image)?b.mipmaps.length:1}function T(C){let b=C.target;b.removeEventListener("dispose",T),P(b),b.isVideoTexture&&h.delete(b)}function w(C){let b=C.target;b.removeEventListener("dispose",w),x(b)}function P(C){let b=n.get(C);if(b.__webglInit===void 0)return;let rt=C.source,pt=f.get(rt);if(pt){let St=pt[b.__cacheKey];St.usedTimes--,St.usedTimes===0&&y(C),Object.keys(pt).length===0&&f.delete(rt)}n.remove(C)}function y(C){let b=n.get(C);i.deleteTexture(b.__webglTexture);let rt=C.source,pt=f.get(rt);delete pt[b.__cacheKey],o.memory.textures--}function x(C){let b=n.get(C);if(C.depthTexture&&(C.depthTexture.dispose(),n.remove(C.depthTexture)),C.isWebGLCubeRenderTarget)for(let pt=0;pt<6;pt++){if(Array.isArray(b.__webglFramebuffer[pt]))for(let St=0;St<b.__webglFramebuffer[pt].length;St++)i.deleteFramebuffer(b.__webglFramebuffer[pt][St]);else i.deleteFramebuffer(b.__webglFramebuffer[pt]);b.__webglDepthbuffer&&i.deleteRenderbuffer(b.__webglDepthbuffer[pt])}else{if(Array.isArray(b.__webglFramebuffer))for(let pt=0;pt<b.__webglFramebuffer.length;pt++)i.deleteFramebuffer(b.__webglFramebuffer[pt]);else i.deleteFramebuffer(b.__webglFramebuffer);if(b.__webglDepthbuffer&&i.deleteRenderbuffer(b.__webglDepthbuffer),b.__webglMultisampledFramebuffer&&i.deleteFramebuffer(b.__webglMultisampledFramebuffer),b.__webglColorRenderbuffer)for(let pt=0;pt<b.__webglColorRenderbuffer.length;pt++)b.__webglColorRenderbuffer[pt]&&i.deleteRenderbuffer(b.__webglColorRenderbuffer[pt]);b.__webglDepthRenderbuffer&&i.deleteRenderbuffer(b.__webglDepthRenderbuffer)}let rt=C.textures;for(let pt=0,St=rt.length;pt<St;pt++){let mt=n.get(rt[pt]);mt.__webglTexture&&(i.deleteTexture(mt.__webglTexture),o.memory.textures--),n.remove(rt[pt])}n.remove(C)}let N=0;function z(){N=0}function Z(){let C=N;return C>=s.maxTextures&&console.warn("THREE.WebGLTextures: Trying to use "+C+" texture units while this GPU supports only "+s.maxTextures),N+=1,C}function $(C){let b=[];return b.push(C.wrapS),b.push(C.wrapT),b.push(C.wrapR||0),b.push(C.magFilter),b.push(C.minFilter),b.push(C.anisotropy),b.push(C.internalFormat),b.push(C.format),b.push(C.type),b.push(C.generateMipmaps),b.push(C.premultiplyAlpha),b.push(C.flipY),b.push(C.unpackAlignment),b.push(C.colorSpace),b.join()}function ot(C,b){let rt=n.get(C);if(C.isVideoTexture&&O(C),C.isRenderTargetTexture===!1&&C.version>0&&rt.__version!==C.version){let pt=C.image;if(pt===null)console.warn("THREE.WebGLRenderer: Texture marked for update but no image data found.");else if(pt.complete===!1)console.warn("THREE.WebGLRenderer: Texture marked for update but image is incomplete");else{k(rt,C,b);return}}e.bindTexture(i.TEXTURE_2D,rt.__webglTexture,i.TEXTURE0+b)}function j(C,b){let rt=n.get(C);if(C.version>0&&rt.__version!==C.version){k(rt,C,b);return}e.bindTexture(i.TEXTURE_2D_ARRAY,rt.__webglTexture,i.TEXTURE0+b)}function ut(C,b){let rt=n.get(C);if(C.version>0&&rt.__version!==C.version){k(rt,C,b);return}e.bindTexture(i.TEXTURE_3D,rt.__webglTexture,i.TEXTURE0+b)}function G(C,b){let rt=n.get(C);if(C.version>0&&rt.__version!==C.version){B(rt,C,b);return}e.bindTexture(i.TEXTURE_CUBE_MAP,rt.__webglTexture,i.TEXTURE0+b)}let Mt={[Ao]:i.REPEAT,[Zs]:i.CLAMP_TO_EDGE,[ac]:i.MIRRORED_REPEAT},At={[Zn]:i.NEAREST,[Nd]:i.NEAREST_MIPMAP_NEAREST,[Ja]:i.NEAREST_MIPMAP_LINEAR,[Oi]:i.LINEAR,[zc]:i.LINEAR_MIPMAP_NEAREST,[is]:i.LINEAR_MIPMAP_LINEAR},Ct={[Bd]:i.NEVER,[Gd]:i.ALWAYS,[kd]:i.LESS,[_u]:i.LEQUAL,[Hd]:i.EQUAL,[Qd]:i.GEQUAL,[zd]:i.GREATER,[Vd]:i.NOTEQUAL};function Zt(C,b){if(b.type===Hi&&t.has("OES_texture_float_linear")===!1&&(b.magFilter===Oi||b.magFilter===zc||b.magFilter===Ja||b.magFilter===is||b.minFilter===Oi||b.minFilter===zc||b.minFilter===Ja||b.minFilter===is)&&console.warn("THREE.WebGLRenderer: Unable to use linear filtering with floating point textures. OES_texture_float_linear not supported on this device."),i.texParameteri(C,i.TEXTURE_WRAP_S,Mt[b.wrapS]),i.texParameteri(C,i.TEXTURE_WRAP_T,Mt[b.wrapT]),(C===i.TEXTURE_3D||C===i.TEXTURE_2D_ARRAY)&&i.texParameteri(C,i.TEXTURE_WRAP_R,Mt[b.wrapR]),i.texParameteri(C,i.TEXTURE_MAG_FILTER,At[b.magFilter]),i.texParameteri(C,i.TEXTURE_MIN_FILTER,At[b.minFilter]),b.compareFunction&&(i.texParameteri(C,i.TEXTURE_COMPARE_MODE,i.COMPARE_REF_TO_TEXTURE),i.texParameteri(C,i.TEXTURE_COMPARE_FUNC,Ct[b.compareFunction])),t.has("EXT_texture_filter_anisotropic")===!0){if(b.magFilter===Zn||b.minFilter!==Ja&&b.minFilter!==is||b.type===Hi&&t.has("OES_texture_float_linear")===!1)return;if(b.anisotropy>1||n.get(b).__currentAnisotropy){let rt=t.get("EXT_texture_filter_anisotropic");i.texParameterf(C,rt.TEXTURE_MAX_ANISOTROPY_EXT,Math.min(b.anisotropy,s.getMaxAnisotropy())),n.get(b).__currentAnisotropy=b.anisotropy}}}function ee(C,b){let rt=!1;C.__webglInit===void 0&&(C.__webglInit=!0,b.addEventListener("dispose",T));let pt=b.source,St=f.get(pt);St===void 0&&(St={},f.set(pt,St));let mt=$(b);if(mt!==C.__cacheKey){St[mt]===void 0&&(St[mt]={texture:i.createTexture(),usedTimes:0},o.memory.textures++,rt=!0),St[mt].usedTimes++;let Vt=St[C.__cacheKey];Vt!==void 0&&(St[C.__cacheKey].usedTimes--,Vt.usedTimes===0&&y(b)),C.__cacheKey=mt,C.__webglTexture=St[mt].texture}return rt}function k(C,b,rt){let pt=i.TEXTURE_2D;(b.isDataArrayTexture||b.isCompressedArrayTexture)&&(pt=i.TEXTURE_2D_ARRAY),b.isData3DTexture&&(pt=i.TEXTURE_3D);let St=ee(C,b),mt=b.source;e.bindTexture(pt,C.__webglTexture,i.TEXTURE0+rt);let Vt=n.get(mt);if(mt.version!==Vt.__version||St===!0){e.activeTexture(i.TEXTURE0+rt);let Nt=Ae.getPrimaries(Ae.workingColorSpace),Bt=b.colorSpace===Rs?null:Ae.getPrimaries(b.colorSpace),ue=b.colorSpace===Rs||Nt===Bt?i.NONE:i.BROWSER_DEFAULT_WEBGL;i.pixelStorei(i.UNPACK_FLIP_Y_WEBGL,b.flipY),i.pixelStorei(i.UNPACK_PREMULTIPLY_ALPHA_WEBGL,b.premultiplyAlpha),i.pixelStorei(i.UNPACK_ALIGNMENT,b.unpackAlignment),i.pixelStorei(i.UNPACK_COLORSPACE_CONVERSION_WEBGL,ue);let Tt=_(b.image,!1,s.maxTextureSize);Tt=F(b,Tt);let Qt=r.convert(b.format,b.colorSpace),Ft=r.convert(b.type),qt=v(b.internalFormat,Qt,Ft,b.colorSpace,b.isVideoTexture);Zt(pt,b);let It,Se=b.mipmaps,fe=b.isVideoTexture!==!0,Ue=Vt.__version===void 0||St===!0,K=mt.dataReady,dt=R(b,Tt);if(b.isDepthTexture)qt=M(b.format===Cr,b.type),Ue&&(fe?e.texStorage2D(i.TEXTURE_2D,1,qt,Tt.width,Tt.height):e.texImage2D(i.TEXTURE_2D,0,qt,Tt.width,Tt.height,0,Qt,Ft,null));else if(b.isDataTexture)if(Se.length>0){fe&&Ue&&e.texStorage2D(i.TEXTURE_2D,dt,qt,Se[0].width,Se[0].height);for(let gt=0,vt=Se.length;gt<vt;gt++)It=Se[gt],fe?K&&e.texSubImage2D(i.TEXTURE_2D,gt,0,0,It.width,It.height,Qt,Ft,It.data):e.texImage2D(i.TEXTURE_2D,gt,qt,It.width,It.height,0,Qt,Ft,It.data);b.generateMipmaps=!1}else fe?(Ue&&e.texStorage2D(i.TEXTURE_2D,dt,qt,Tt.width,Tt.height),K&&e.texSubImage2D(i.TEXTURE_2D,0,0,0,Tt.width,Tt.height,Qt,Ft,Tt.data)):e.texImage2D(i.TEXTURE_2D,0,qt,Tt.width,Tt.height,0,Qt,Ft,Tt.data);else if(b.isCompressedTexture)if(b.isCompressedArrayTexture){fe&&Ue&&e.texStorage3D(i.TEXTURE_2D_ARRAY,dt,qt,Se[0].width,Se[0].height,Tt.depth);for(let gt=0,vt=Se.length;gt<vt;gt++)if(It=Se[gt],b.format!==bi)if(Qt!==null)if(fe){if(K)if(b.layerUpdates.size>0){let Dt=Ru(It.width,It.height,b.format,b.type);for(let zt of b.layerUpdates){let ae=It.data.subarray(zt*Dt/It.data.BYTES_PER_ELEMENT,(zt+1)*Dt/It.data.BYTES_PER_ELEMENT);e.compressedTexSubImage3D(i.TEXTURE_2D_ARRAY,gt,0,0,zt,It.width,It.height,1,Qt,ae)}b.clearLayerUpdates()}else e.compressedTexSubImage3D(i.TEXTURE_2D_ARRAY,gt,0,0,0,It.width,It.height,Tt.depth,Qt,It.data)}else e.compressedTexImage3D(i.TEXTURE_2D_ARRAY,gt,qt,It.width,It.height,Tt.depth,0,It.data,0,0);else console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .uploadTexture()");else fe?K&&e.texSubImage3D(i.TEXTURE_2D_ARRAY,gt,0,0,0,It.width,It.height,Tt.depth,Qt,Ft,It.data):e.texImage3D(i.TEXTURE_2D_ARRAY,gt,qt,It.width,It.height,Tt.depth,0,Qt,Ft,It.data)}else{fe&&Ue&&e.texStorage2D(i.TEXTURE_2D,dt,qt,Se[0].width,Se[0].height);for(let gt=0,vt=Se.length;gt<vt;gt++)It=Se[gt],b.format!==bi?Qt!==null?fe?K&&e.compressedTexSubImage2D(i.TEXTURE_2D,gt,0,0,It.width,It.height,Qt,It.data):e.compressedTexImage2D(i.TEXTURE_2D,gt,qt,It.width,It.height,0,It.data):console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .uploadTexture()"):fe?K&&e.texSubImage2D(i.TEXTURE_2D,gt,0,0,It.width,It.height,Qt,Ft,It.data):e.texImage2D(i.TEXTURE_2D,gt,qt,It.width,It.height,0,Qt,Ft,It.data)}else if(b.isDataArrayTexture)if(fe){if(Ue&&e.texStorage3D(i.TEXTURE_2D_ARRAY,dt,qt,Tt.width,Tt.height,Tt.depth),K)if(b.layerUpdates.size>0){let gt=Ru(Tt.width,Tt.height,b.format,b.type);for(let vt of b.layerUpdates){let Dt=Tt.data.subarray(vt*gt/Tt.data.BYTES_PER_ELEMENT,(vt+1)*gt/Tt.data.BYTES_PER_ELEMENT);e.texSubImage3D(i.TEXTURE_2D_ARRAY,0,0,0,vt,Tt.width,Tt.height,1,Qt,Ft,Dt)}b.clearLayerUpdates()}else e.texSubImage3D(i.TEXTURE_2D_ARRAY,0,0,0,0,Tt.width,Tt.height,Tt.depth,Qt,Ft,Tt.data)}else e.texImage3D(i.TEXTURE_2D_ARRAY,0,qt,Tt.width,Tt.height,Tt.depth,0,Qt,Ft,Tt.data);else if(b.isData3DTexture)fe?(Ue&&e.texStorage3D(i.TEXTURE_3D,dt,qt,Tt.width,Tt.height,Tt.depth),K&&e.texSubImage3D(i.TEXTURE_3D,0,0,0,0,Tt.width,Tt.height,Tt.depth,Qt,Ft,Tt.data)):e.texImage3D(i.TEXTURE_3D,0,qt,Tt.width,Tt.height,Tt.depth,0,Qt,Ft,Tt.data);else if(b.isFramebufferTexture){if(Ue)if(fe)e.texStorage2D(i.TEXTURE_2D,dt,qt,Tt.width,Tt.height);else{let gt=Tt.width,vt=Tt.height;for(let Dt=0;Dt<dt;Dt++)e.texImage2D(i.TEXTURE_2D,Dt,qt,gt,vt,0,Qt,Ft,null),gt>>=1,vt>>=1}}else if(Se.length>0){if(fe&&Ue){let gt=ct(Se[0]);e.texStorage2D(i.TEXTURE_2D,dt,qt,gt.width,gt.height)}for(let gt=0,vt=Se.length;gt<vt;gt++)It=Se[gt],fe?K&&e.texSubImage2D(i.TEXTURE_2D,gt,0,0,Qt,Ft,It):e.texImage2D(i.TEXTURE_2D,gt,qt,Qt,Ft,It);b.generateMipmaps=!1}else if(fe){if(Ue){let gt=ct(Tt);e.texStorage2D(i.TEXTURE_2D,dt,qt,gt.width,gt.height)}K&&e.texSubImage2D(i.TEXTURE_2D,0,0,0,Qt,Ft,Tt)}else e.texImage2D(i.TEXTURE_2D,0,qt,Qt,Ft,Tt);m(b)&&d(pt),Vt.__version=mt.version,b.onUpdate&&b.onUpdate(b)}C.__version=b.version}function B(C,b,rt){if(b.image.length!==6)return;let pt=ee(C,b),St=b.source;e.bindTexture(i.TEXTURE_CUBE_MAP,C.__webglTexture,i.TEXTURE0+rt);let mt=n.get(St);if(St.version!==mt.__version||pt===!0){e.activeTexture(i.TEXTURE0+rt);let Vt=Ae.getPrimaries(Ae.workingColorSpace),Nt=b.colorSpace===Rs?null:Ae.getPrimaries(b.colorSpace),Bt=b.colorSpace===Rs||Vt===Nt?i.NONE:i.BROWSER_DEFAULT_WEBGL;i.pixelStorei(i.UNPACK_FLIP_Y_WEBGL,b.flipY),i.pixelStorei(i.UNPACK_PREMULTIPLY_ALPHA_WEBGL,b.premultiplyAlpha),i.pixelStorei(i.UNPACK_ALIGNMENT,b.unpackAlignment),i.pixelStorei(i.UNPACK_COLORSPACE_CONVERSION_WEBGL,Bt);let ue=b.isCompressedTexture||b.image[0].isCompressedTexture,Tt=b.image[0]&&b.image[0].isDataTexture,Qt=[];for(let vt=0;vt<6;vt++)!ue&&!Tt?Qt[vt]=_(b.image[vt],!0,s.maxCubemapSize):Qt[vt]=Tt?b.image[vt].image:b.image[vt],Qt[vt]=F(b,Qt[vt]);let Ft=Qt[0],qt=r.convert(b.format,b.colorSpace),It=r.convert(b.type),Se=v(b.internalFormat,qt,It,b.colorSpace),fe=b.isVideoTexture!==!0,Ue=mt.__version===void 0||pt===!0,K=St.dataReady,dt=R(b,Ft);Zt(i.TEXTURE_CUBE_MAP,b);let gt;if(ue){fe&&Ue&&e.texStorage2D(i.TEXTURE_CUBE_MAP,dt,Se,Ft.width,Ft.height);for(let vt=0;vt<6;vt++){gt=Qt[vt].mipmaps;for(let Dt=0;Dt<gt.length;Dt++){let zt=gt[Dt];b.format!==bi?qt!==null?fe?K&&e.compressedTexSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt,0,0,zt.width,zt.height,qt,zt.data):e.compressedTexImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt,Se,zt.width,zt.height,0,zt.data):console.warn("THREE.WebGLRenderer: Attempt to load unsupported compressed texture format in .setTextureCube()"):fe?K&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt,0,0,zt.width,zt.height,qt,It,zt.data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt,Se,zt.width,zt.height,0,qt,It,zt.data)}}}else{if(gt=b.mipmaps,fe&&Ue){gt.length>0&&dt++;let vt=ct(Qt[0]);e.texStorage2D(i.TEXTURE_CUBE_MAP,dt,Se,vt.width,vt.height)}for(let vt=0;vt<6;vt++)if(Tt){fe?K&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,0,0,0,Qt[vt].width,Qt[vt].height,qt,It,Qt[vt].data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,0,Se,Qt[vt].width,Qt[vt].height,0,qt,It,Qt[vt].data);for(let Dt=0;Dt<gt.length;Dt++){let ae=gt[Dt].image[vt].image;fe?K&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt+1,0,0,ae.width,ae.height,qt,It,ae.data):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt+1,Se,ae.width,ae.height,0,qt,It,ae.data)}}else{fe?K&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,0,0,0,qt,It,Qt[vt]):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,0,Se,qt,It,Qt[vt]);for(let Dt=0;Dt<gt.length;Dt++){let zt=gt[Dt];fe?K&&e.texSubImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt+1,0,0,qt,It,zt.image[vt]):e.texImage2D(i.TEXTURE_CUBE_MAP_POSITIVE_X+vt,Dt+1,Se,qt,It,zt.image[vt])}}}m(b)&&d(i.TEXTURE_CUBE_MAP),mt.__version=St.version,b.onUpdate&&b.onUpdate(b)}C.__version=b.version}function D(C,b,rt,pt,St,mt){let Vt=r.convert(rt.format,rt.colorSpace),Nt=r.convert(rt.type),Bt=v(rt.internalFormat,Vt,Nt,rt.colorSpace),ue=n.get(b),Tt=n.get(rt);if(Tt.__renderTarget=b,!ue.__hasExternalTextures){let Qt=Math.max(1,b.width>>mt),Ft=Math.max(1,b.height>>mt);St===i.TEXTURE_3D||St===i.TEXTURE_2D_ARRAY?e.texImage3D(St,mt,Bt,Qt,Ft,b.depth,0,Vt,Nt,null):e.texImage2D(St,mt,Bt,Qt,Ft,0,Vt,Nt,null)}e.bindFramebuffer(i.FRAMEBUFFER,C),nt(b)?a.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,pt,St,Tt.__webglTexture,0,q(b)):(St===i.TEXTURE_2D||St>=i.TEXTURE_CUBE_MAP_POSITIVE_X&&St<=i.TEXTURE_CUBE_MAP_NEGATIVE_Z)&&i.framebufferTexture2D(i.FRAMEBUFFER,pt,St,Tt.__webglTexture,mt),e.bindFramebuffer(i.FRAMEBUFFER,null)}function E(C,b,rt){if(i.bindRenderbuffer(i.RENDERBUFFER,C),b.depthBuffer){let pt=b.depthTexture,St=pt&&pt.isDepthTexture?pt.type:null,mt=M(b.stencilBuffer,St),Vt=b.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,Nt=q(b);nt(b)?a.renderbufferStorageMultisampleEXT(i.RENDERBUFFER,Nt,mt,b.width,b.height):rt?i.renderbufferStorageMultisample(i.RENDERBUFFER,Nt,mt,b.width,b.height):i.renderbufferStorage(i.RENDERBUFFER,mt,b.width,b.height),i.framebufferRenderbuffer(i.FRAMEBUFFER,Vt,i.RENDERBUFFER,C)}else{let pt=b.textures;for(let St=0;St<pt.length;St++){let mt=pt[St],Vt=r.convert(mt.format,mt.colorSpace),Nt=r.convert(mt.type),Bt=v(mt.internalFormat,Vt,Nt,mt.colorSpace),ue=q(b);rt&&nt(b)===!1?i.renderbufferStorageMultisample(i.RENDERBUFFER,ue,Bt,b.width,b.height):nt(b)?a.renderbufferStorageMultisampleEXT(i.RENDERBUFFER,ue,Bt,b.width,b.height):i.renderbufferStorage(i.RENDERBUFFER,Bt,b.width,b.height)}}i.bindRenderbuffer(i.RENDERBUFFER,null)}function at(C,b){if(b&&b.isWebGLCubeRenderTarget)throw new Error("Depth Texture with cube render targets is not supported");if(e.bindFramebuffer(i.FRAMEBUFFER,C),!(b.depthTexture&&b.depthTexture.isDepthTexture))throw new Error("renderTarget.depthTexture must be an instance of THREE.DepthTexture");let pt=n.get(b.depthTexture);pt.__renderTarget=b,(!pt.__webglTexture||b.depthTexture.image.width!==b.width||b.depthTexture.image.height!==b.height)&&(b.depthTexture.image.width=b.width,b.depthTexture.image.height=b.height,b.depthTexture.needsUpdate=!0),ot(b.depthTexture,0);let St=pt.__webglTexture,mt=q(b);if(b.depthTexture.format===Ar)nt(b)?a.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,i.DEPTH_ATTACHMENT,i.TEXTURE_2D,St,0,mt):i.framebufferTexture2D(i.FRAMEBUFFER,i.DEPTH_ATTACHMENT,i.TEXTURE_2D,St,0);else if(b.depthTexture.format===Cr)nt(b)?a.framebufferTexture2DMultisampleEXT(i.FRAMEBUFFER,i.DEPTH_STENCIL_ATTACHMENT,i.TEXTURE_2D,St,0,mt):i.framebufferTexture2D(i.FRAMEBUFFER,i.DEPTH_STENCIL_ATTACHMENT,i.TEXTURE_2D,St,0);else throw new Error("Unknown depthTexture format")}function tt(C){let b=n.get(C),rt=C.isWebGLCubeRenderTarget===!0;if(b.__boundDepthTexture!==C.depthTexture){let pt=C.depthTexture;if(b.__depthDisposeCallback&&b.__depthDisposeCallback(),pt){let St=()=>{delete b.__boundDepthTexture,delete b.__depthDisposeCallback,pt.removeEventListener("dispose",St)};pt.addEventListener("dispose",St),b.__depthDisposeCallback=St}b.__boundDepthTexture=pt}if(C.depthTexture&&!b.__autoAllocateDepthBuffer){if(rt)throw new Error("target.depthTexture not supported in Cube render targets");at(b.__webglFramebuffer,C)}else if(rt){b.__webglDepthbuffer=[];for(let pt=0;pt<6;pt++)if(e.bindFramebuffer(i.FRAMEBUFFER,b.__webglFramebuffer[pt]),b.__webglDepthbuffer[pt]===void 0)b.__webglDepthbuffer[pt]=i.createRenderbuffer(),E(b.__webglDepthbuffer[pt],C,!1);else{let St=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,mt=b.__webglDepthbuffer[pt];i.bindRenderbuffer(i.RENDERBUFFER,mt),i.framebufferRenderbuffer(i.FRAMEBUFFER,St,i.RENDERBUFFER,mt)}}else if(e.bindFramebuffer(i.FRAMEBUFFER,b.__webglFramebuffer),b.__webglDepthbuffer===void 0)b.__webglDepthbuffer=i.createRenderbuffer(),E(b.__webglDepthbuffer,C,!1);else{let pt=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,St=b.__webglDepthbuffer;i.bindRenderbuffer(i.RENDERBUFFER,St),i.framebufferRenderbuffer(i.FRAMEBUFFER,pt,i.RENDERBUFFER,St)}e.bindFramebuffer(i.FRAMEBUFFER,null)}function H(C,b,rt){let pt=n.get(C);b!==void 0&&D(pt.__webglFramebuffer,C,C.texture,i.COLOR_ATTACHMENT0,i.TEXTURE_2D,0),rt!==void 0&&tt(C)}function it(C){let b=C.texture,rt=n.get(C),pt=n.get(b);C.addEventListener("dispose",w);let St=C.textures,mt=C.isWebGLCubeRenderTarget===!0,Vt=St.length>1;if(Vt||(pt.__webglTexture===void 0&&(pt.__webglTexture=i.createTexture()),pt.__version=b.version,o.memory.textures++),mt){rt.__webglFramebuffer=[];for(let Nt=0;Nt<6;Nt++)if(b.mipmaps&&b.mipmaps.length>0){rt.__webglFramebuffer[Nt]=[];for(let Bt=0;Bt<b.mipmaps.length;Bt++)rt.__webglFramebuffer[Nt][Bt]=i.createFramebuffer()}else rt.__webglFramebuffer[Nt]=i.createFramebuffer()}else{if(b.mipmaps&&b.mipmaps.length>0){rt.__webglFramebuffer=[];for(let Nt=0;Nt<b.mipmaps.length;Nt++)rt.__webglFramebuffer[Nt]=i.createFramebuffer()}else rt.__webglFramebuffer=i.createFramebuffer();if(Vt)for(let Nt=0,Bt=St.length;Nt<Bt;Nt++){let ue=n.get(St[Nt]);ue.__webglTexture===void 0&&(ue.__webglTexture=i.createTexture(),o.memory.textures++)}if(C.samples>0&&nt(C)===!1){rt.__webglMultisampledFramebuffer=i.createFramebuffer(),rt.__webglColorRenderbuffer=[],e.bindFramebuffer(i.FRAMEBUFFER,rt.__webglMultisampledFramebuffer);for(let Nt=0;Nt<St.length;Nt++){let Bt=St[Nt];rt.__webglColorRenderbuffer[Nt]=i.createRenderbuffer(),i.bindRenderbuffer(i.RENDERBUFFER,rt.__webglColorRenderbuffer[Nt]);let ue=r.convert(Bt.format,Bt.colorSpace),Tt=r.convert(Bt.type),Qt=v(Bt.internalFormat,ue,Tt,Bt.colorSpace,C.isXRRenderTarget===!0),Ft=q(C);i.renderbufferStorageMultisample(i.RENDERBUFFER,Ft,Qt,C.width,C.height),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+Nt,i.RENDERBUFFER,rt.__webglColorRenderbuffer[Nt])}i.bindRenderbuffer(i.RENDERBUFFER,null),C.depthBuffer&&(rt.__webglDepthRenderbuffer=i.createRenderbuffer(),E(rt.__webglDepthRenderbuffer,C,!0)),e.bindFramebuffer(i.FRAMEBUFFER,null)}}if(mt){e.bindTexture(i.TEXTURE_CUBE_MAP,pt.__webglTexture),Zt(i.TEXTURE_CUBE_MAP,b);for(let Nt=0;Nt<6;Nt++)if(b.mipmaps&&b.mipmaps.length>0)for(let Bt=0;Bt<b.mipmaps.length;Bt++)D(rt.__webglFramebuffer[Nt][Bt],C,b,i.COLOR_ATTACHMENT0,i.TEXTURE_CUBE_MAP_POSITIVE_X+Nt,Bt);else D(rt.__webglFramebuffer[Nt],C,b,i.COLOR_ATTACHMENT0,i.TEXTURE_CUBE_MAP_POSITIVE_X+Nt,0);m(b)&&d(i.TEXTURE_CUBE_MAP),e.unbindTexture()}else if(Vt){for(let Nt=0,Bt=St.length;Nt<Bt;Nt++){let ue=St[Nt],Tt=n.get(ue);e.bindTexture(i.TEXTURE_2D,Tt.__webglTexture),Zt(i.TEXTURE_2D,ue),D(rt.__webglFramebuffer,C,ue,i.COLOR_ATTACHMENT0+Nt,i.TEXTURE_2D,0),m(ue)&&d(i.TEXTURE_2D)}e.unbindTexture()}else{let Nt=i.TEXTURE_2D;if((C.isWebGL3DRenderTarget||C.isWebGLArrayRenderTarget)&&(Nt=C.isWebGL3DRenderTarget?i.TEXTURE_3D:i.TEXTURE_2D_ARRAY),e.bindTexture(Nt,pt.__webglTexture),Zt(Nt,b),b.mipmaps&&b.mipmaps.length>0)for(let Bt=0;Bt<b.mipmaps.length;Bt++)D(rt.__webglFramebuffer[Bt],C,b,i.COLOR_ATTACHMENT0,Nt,Bt);else D(rt.__webglFramebuffer,C,b,i.COLOR_ATTACHMENT0,Nt,0);m(b)&&d(Nt),e.unbindTexture()}C.depthBuffer&&tt(C)}function W(C){let b=C.textures;for(let rt=0,pt=b.length;rt<pt;rt++){let St=b[rt];if(m(St)){let mt=A(C),Vt=n.get(St).__webglTexture;e.bindTexture(mt,Vt),d(mt),e.unbindTexture()}}}let V=[],S=[];function et(C){if(C.samples>0){if(nt(C)===!1){let b=C.textures,rt=C.width,pt=C.height,St=i.COLOR_BUFFER_BIT,mt=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT,Vt=n.get(C),Nt=b.length>1;if(Nt)for(let Bt=0;Bt<b.length;Bt++)e.bindFramebuffer(i.FRAMEBUFFER,Vt.__webglMultisampledFramebuffer),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+Bt,i.RENDERBUFFER,null),e.bindFramebuffer(i.FRAMEBUFFER,Vt.__webglFramebuffer),i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0+Bt,i.TEXTURE_2D,null,0);e.bindFramebuffer(i.READ_FRAMEBUFFER,Vt.__webglMultisampledFramebuffer),e.bindFramebuffer(i.DRAW_FRAMEBUFFER,Vt.__webglFramebuffer);for(let Bt=0;Bt<b.length;Bt++){if(C.resolveDepthBuffer&&(C.depthBuffer&&(St|=i.DEPTH_BUFFER_BIT),C.stencilBuffer&&C.resolveStencilBuffer&&(St|=i.STENCIL_BUFFER_BIT)),Nt){i.framebufferRenderbuffer(i.READ_FRAMEBUFFER,i.COLOR_ATTACHMENT0,i.RENDERBUFFER,Vt.__webglColorRenderbuffer[Bt]);let ue=n.get(b[Bt]).__webglTexture;i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0,i.TEXTURE_2D,ue,0)}i.blitFramebuffer(0,0,rt,pt,0,0,rt,pt,St,i.NEAREST),l===!0&&(V.length=0,S.length=0,V.push(i.COLOR_ATTACHMENT0+Bt),C.depthBuffer&&C.resolveDepthBuffer===!1&&(V.push(mt),S.push(mt),i.invalidateFramebuffer(i.DRAW_FRAMEBUFFER,S)),i.invalidateFramebuffer(i.READ_FRAMEBUFFER,V))}if(e.bindFramebuffer(i.READ_FRAMEBUFFER,null),e.bindFramebuffer(i.DRAW_FRAMEBUFFER,null),Nt)for(let Bt=0;Bt<b.length;Bt++){e.bindFramebuffer(i.FRAMEBUFFER,Vt.__webglMultisampledFramebuffer),i.framebufferRenderbuffer(i.FRAMEBUFFER,i.COLOR_ATTACHMENT0+Bt,i.RENDERBUFFER,Vt.__webglColorRenderbuffer[Bt]);let ue=n.get(b[Bt]).__webglTexture;e.bindFramebuffer(i.FRAMEBUFFER,Vt.__webglFramebuffer),i.framebufferTexture2D(i.DRAW_FRAMEBUFFER,i.COLOR_ATTACHMENT0+Bt,i.TEXTURE_2D,ue,0)}e.bindFramebuffer(i.DRAW_FRAMEBUFFER,Vt.__webglMultisampledFramebuffer)}else if(C.depthBuffer&&C.resolveDepthBuffer===!1&&l){let b=C.stencilBuffer?i.DEPTH_STENCIL_ATTACHMENT:i.DEPTH_ATTACHMENT;i.invalidateFramebuffer(i.DRAW_FRAMEBUFFER,[b])}}}function q(C){return Math.min(s.maxSamples,C.samples)}function nt(C){let b=n.get(C);return C.samples>0&&t.has("WEBGL_multisampled_render_to_texture")===!0&&b.__useRenderToTexture!==!1}function O(C){let b=o.render.frame;h.get(C)!==b&&(h.set(C,b),C.update())}function F(C,b){let rt=C.colorSpace,pt=C.format,St=C.type;return C.isCompressedTexture===!0||C.isVideoTexture===!0||rt!==Ir&&rt!==Rs&&(Ae.getTransfer(rt)===De?(pt!==bi||St!==ss)&&console.warn("THREE.WebGLTextures: sRGB encoded textures have to use RGBAFormat and UnsignedByteType."):console.error("THREE.WebGLTextures: Unsupported texture color space:",rt)),b}function ct(C){return typeof HTMLImageElement<"u"&&C instanceof HTMLImageElement?(c.width=C.naturalWidth||C.width,c.height=C.naturalHeight||C.height):typeof VideoFrame<"u"&&C instanceof VideoFrame?(c.width=C.displayWidth,c.height=C.displayHeight):(c.width=C.width,c.height=C.height),c}this.allocateTextureUnit=Z,this.resetTextureUnits=z,this.setTexture2D=ot,this.setTexture2DArray=j,this.setTexture3D=ut,this.setTextureCube=G,this.rebindTextures=H,this.setupRenderTarget=it,this.updateRenderTargetMipmap=W,this.updateMultisampleRenderTarget=et,this.setupDepthRenderbuffer=tt,this.setupFrameBufferTexture=D,this.useMultisampledRTT=nt}function A_(i,t){function e(n,s=Rs){let r,o=Ae.getTransfer(s);if(n===ss)return i.UNSIGNED_BYTE;if(n===Qc)return i.UNSIGNED_SHORT_4_4_4_4;if(n===Gc)return i.UNSIGNED_SHORT_5_5_5_1;if(n===uu)return i.UNSIGNED_INT_5_9_9_9_REV;if(n===cu)return i.BYTE;if(n===hu)return i.SHORT;if(n===Bo)return i.UNSIGNED_SHORT;if(n===Vc)return i.INT;if(n===nr)return i.UNSIGNED_INT;if(n===Hi)return i.FLOAT;if(n===ir)return i.HALF_FLOAT;if(n===fu)return i.ALPHA;if(n===du)return i.RGB;if(n===bi)return i.RGBA;if(n===pu)return i.LUMINANCE;if(n===mu)return i.LUMINANCE_ALPHA;if(n===Ar)return i.DEPTH_COMPONENT;if(n===Cr)return i.DEPTH_STENCIL;if(n===Wc)return i.RED;if(n===Xc)return i.RED_INTEGER;if(n===gu)return i.RG;if(n===qc)return i.RG_INTEGER;if(n===Yc)return i.RGBA_INTEGER;if(n===ja||n===tl||n===el||n===nl)if(o===De)if(r=t.get("WEBGL_compressed_texture_s3tc_srgb"),r!==null){if(n===ja)return r.COMPRESSED_SRGB_S3TC_DXT1_EXT;if(n===tl)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT1_EXT;if(n===el)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT3_EXT;if(n===nl)return r.COMPRESSED_SRGB_ALPHA_S3TC_DXT5_EXT}else return null;else if(r=t.get("WEBGL_compressed_texture_s3tc"),r!==null){if(n===ja)return r.COMPRESSED_RGB_S3TC_DXT1_EXT;if(n===tl)return r.COMPRESSED_RGBA_S3TC_DXT1_EXT;if(n===el)return r.COMPRESSED_RGBA_S3TC_DXT3_EXT;if(n===nl)return r.COMPRESSED_RGBA_S3TC_DXT5_EXT}else return null;if(n===Zc||n===$c||n===Kc||n===Jc)if(r=t.get("WEBGL_compressed_texture_pvrtc"),r!==null){if(n===Zc)return r.COMPRESSED_RGB_PVRTC_4BPPV1_IMG;if(n===$c)return r.COMPRESSED_RGB_PVRTC_2BPPV1_IMG;if(n===Kc)return r.COMPRESSED_RGBA_PVRTC_4BPPV1_IMG;if(n===Jc)return r.COMPRESSED_RGBA_PVRTC_2BPPV1_IMG}else return null;if(n===jc||n===t0||n===e0)if(r=t.get("WEBGL_compressed_texture_etc"),r!==null){if(n===jc||n===t0)return o===De?r.COMPRESSED_SRGB8_ETC2:r.COMPRESSED_RGB8_ETC2;if(n===e0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ETC2_EAC:r.COMPRESSED_RGBA8_ETC2_EAC}else return null;if(n===n0||n===i0||n===s0||n===r0||n===o0||n===a0||n===l0||n===c0||n===h0||n===u0||n===f0||n===d0||n===p0||n===m0)if(r=t.get("WEBGL_compressed_texture_astc"),r!==null){if(n===n0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_4x4_KHR:r.COMPRESSED_RGBA_ASTC_4x4_KHR;if(n===i0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_5x4_KHR:r.COMPRESSED_RGBA_ASTC_5x4_KHR;if(n===s0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_5x5_KHR:r.COMPRESSED_RGBA_ASTC_5x5_KHR;if(n===r0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_6x5_KHR:r.COMPRESSED_RGBA_ASTC_6x5_KHR;if(n===o0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_6x6_KHR:r.COMPRESSED_RGBA_ASTC_6x6_KHR;if(n===a0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x5_KHR:r.COMPRESSED_RGBA_ASTC_8x5_KHR;if(n===l0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x6_KHR:r.COMPRESSED_RGBA_ASTC_8x6_KHR;if(n===c0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_8x8_KHR:r.COMPRESSED_RGBA_ASTC_8x8_KHR;if(n===h0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x5_KHR:r.COMPRESSED_RGBA_ASTC_10x5_KHR;if(n===u0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x6_KHR:r.COMPRESSED_RGBA_ASTC_10x6_KHR;if(n===f0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x8_KHR:r.COMPRESSED_RGBA_ASTC_10x8_KHR;if(n===d0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_10x10_KHR:r.COMPRESSED_RGBA_ASTC_10x10_KHR;if(n===p0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_12x10_KHR:r.COMPRESSED_RGBA_ASTC_12x10_KHR;if(n===m0)return o===De?r.COMPRESSED_SRGB8_ALPHA8_ASTC_12x12_KHR:r.COMPRESSED_RGBA_ASTC_12x12_KHR}else return null;if(n===il||n===g0||n===y0)if(r=t.get("EXT_texture_compression_bptc"),r!==null){if(n===il)return o===De?r.COMPRESSED_SRGB_ALPHA_BPTC_UNORM_EXT:r.COMPRESSED_RGBA_BPTC_UNORM_EXT;if(n===g0)return r.COMPRESSED_RGB_BPTC_SIGNED_FLOAT_EXT;if(n===y0)return r.COMPRESSED_RGB_BPTC_UNSIGNED_FLOAT_EXT}else return null;if(n===yu||n===v0||n===_0||n===x0)if(r=t.get("EXT_texture_compression_rgtc"),r!==null){if(n===il)return r.COMPRESSED_RED_RGTC1_EXT;if(n===v0)return r.COMPRESSED_SIGNED_RED_RGTC1_EXT;if(n===_0)return r.COMPRESSED_RED_GREEN_RGTC2_EXT;if(n===x0)return r.COMPRESSED_SIGNED_RED_GREEN_RGTC2_EXT}else return null;return n===Hr?i.UNSIGNED_INT_24_8:i[n]!==void 0?i[n]:null}return{convert:e}}var R_=`
void main() {

	gl_Position = vec4( position, 1.0 );

}`,C_=`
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

}`,zu=class{constructor(){this.texture=null,this.mesh=null,this.depthNear=0,this.depthFar=0}init(t,e,n){if(this.texture===null){let s=new Qn,r=t.properties.get(s);r.__webglTexture=e.texture,(e.depthNear!==n.depthNear||e.depthFar!==n.depthFar)&&(this.depthNear=e.depthNear,this.depthFar=e.depthFar),this.texture=s}}getMesh(t){if(this.texture!==null&&this.mesh===null){let e=t.cameras[0].viewport,n=new wn({vertexShader:R_,fragmentShader:C_,uniforms:{depthColor:{value:this.texture},depthWidth:{value:e.z},depthHeight:{value:e.w}}});this.mesh=new Yt(new Jn(20,20),n)}return this.mesh}reset(){this.texture=null,this.mesh=null}getDepthTexture(){return this.texture}},Vu=class extends Es{constructor(t,e){super();let n=this,s=null,r=1,o=null,a="local-floor",l=1,c=null,h=null,u=null,f=null,p=null,g=null,_=new zu,m=e.getContextAttributes(),d=null,A=null,v=[],M=[],R=new _t,T=null,w=new In;w.viewport=new Re;let P=new In;P.viewport=new Re;let y=[w,P],x=new Pc,N=null,z=null;this.cameraAutoUpdate=!0,this.enabled=!1,this.isPresenting=!1,this.getController=function(k){let B=v[k];return B===void 0&&(B=new Po,v[k]=B),B.getTargetRaySpace()},this.getControllerGrip=function(k){let B=v[k];return B===void 0&&(B=new Po,v[k]=B),B.getGripSpace()},this.getHand=function(k){let B=v[k];return B===void 0&&(B=new Po,v[k]=B),B.getHandSpace()};function Z(k){let B=M.indexOf(k.inputSource);if(B===-1)return;let D=v[B];D!==void 0&&(D.update(k.inputSource,k.frame,c||o),D.dispatchEvent({type:k.type,data:k.inputSource}))}function $(){s.removeEventListener("select",Z),s.removeEventListener("selectstart",Z),s.removeEventListener("selectend",Z),s.removeEventListener("squeeze",Z),s.removeEventListener("squeezestart",Z),s.removeEventListener("squeezeend",Z),s.removeEventListener("end",$),s.removeEventListener("inputsourceschange",ot);for(let k=0;k<v.length;k++){let B=M[k];B!==null&&(M[k]=null,v[k].disconnect(B))}N=null,z=null,_.reset(),t.setRenderTarget(d),p=null,f=null,u=null,s=null,A=null,ee.stop(),n.isPresenting=!1,t.setPixelRatio(T),t.setSize(R.width,R.height,!1),n.dispatchEvent({type:"sessionend"})}this.setFramebufferScaleFactor=function(k){r=k,n.isPresenting===!0&&console.warn("THREE.WebXRManager: Cannot change framebuffer scale while presenting.")},this.setReferenceSpaceType=function(k){a=k,n.isPresenting===!0&&console.warn("THREE.WebXRManager: Cannot change reference space type while presenting.")},this.getReferenceSpace=function(){return c||o},this.setReferenceSpace=function(k){c=k},this.getBaseLayer=function(){return f!==null?f:p},this.getBinding=function(){return u},this.getFrame=function(){return g},this.getSession=function(){return s},this.setSession=async function(k){if(s=k,s!==null){if(d=t.getRenderTarget(),s.addEventListener("select",Z),s.addEventListener("selectstart",Z),s.addEventListener("selectend",Z),s.addEventListener("squeeze",Z),s.addEventListener("squeezestart",Z),s.addEventListener("squeezeend",Z),s.addEventListener("end",$),s.addEventListener("inputsourceschange",ot),m.xrCompatible!==!0&&await e.makeXRCompatible(),T=t.getPixelRatio(),t.getSize(R),typeof XRWebGLBinding<"u"&&"createProjectionLayer"in XRWebGLBinding.prototype){let D=null,E=null,at=null;m.depth&&(at=m.stencil?e.DEPTH24_STENCIL8:e.DEPTH_COMPONENT24,D=m.stencil?Cr:Ar,E=m.stencil?Hr:nr);let tt={colorFormat:e.RGBA8,depthFormat:at,scaleFactor:r};u=new XRWebGLBinding(s,e),f=u.createProjectionLayer(tt),s.updateRenderState({layers:[f]}),t.setPixelRatio(1),t.setSize(f.textureWidth,f.textureHeight,!1),A=new Mi(f.textureWidth,f.textureHeight,{format:bi,type:ss,depthTexture:new Na(f.textureWidth,f.textureHeight,E,void 0,void 0,void 0,void 0,void 0,void 0,D),stencilBuffer:m.stencil,colorSpace:t.outputColorSpace,samples:m.antialias?4:0,resolveDepthBuffer:f.ignoreDepthValues===!1,resolveStencilBuffer:f.ignoreDepthValues===!1})}else{let D={antialias:m.antialias,alpha:!0,depth:m.depth,stencil:m.stencil,framebufferScaleFactor:r};p=new XRWebGLLayer(s,e,D),s.updateRenderState({baseLayer:p}),t.setPixelRatio(1),t.setSize(p.framebufferWidth,p.framebufferHeight,!1),A=new Mi(p.framebufferWidth,p.framebufferHeight,{format:bi,type:ss,colorSpace:t.outputColorSpace,stencilBuffer:m.stencil,resolveDepthBuffer:p.ignoreDepthValues===!1,resolveStencilBuffer:p.ignoreDepthValues===!1})}A.isXRRenderTarget=!0,this.setFoveation(l),c=null,o=await s.requestReferenceSpace(a),ee.setContext(s),ee.start(),n.isPresenting=!0,n.dispatchEvent({type:"sessionstart"})}},this.getEnvironmentBlendMode=function(){if(s!==null)return s.environmentBlendMode},this.getDepthTexture=function(){return _.getDepthTexture()};function ot(k){for(let B=0;B<k.removed.length;B++){let D=k.removed[B],E=M.indexOf(D);E>=0&&(M[E]=null,v[E].disconnect(D))}for(let B=0;B<k.added.length;B++){let D=k.added[B],E=M.indexOf(D);if(E===-1){for(let tt=0;tt<v.length;tt++)if(tt>=M.length){M.push(D),E=tt;break}else if(M[tt]===null){M[tt]=D,E=tt;break}if(E===-1)break}let at=v[E];at&&at.connect(D)}}let j=new Q,ut=new Q;function G(k,B,D){j.setFromMatrixPosition(B.matrixWorld),ut.setFromMatrixPosition(D.matrixWorld);let E=j.distanceTo(ut),at=B.projectionMatrix.elements,tt=D.projectionMatrix.elements,H=at[14]/(at[10]-1),it=at[14]/(at[10]+1),W=(at[9]+1)/at[5],V=(at[9]-1)/at[5],S=(at[8]-1)/at[0],et=(tt[8]+1)/tt[0],q=H*S,nt=H*et,O=E/(-S+et),F=O*-S;if(B.matrixWorld.decompose(k.position,k.quaternion,k.scale),k.translateX(F),k.translateZ(O),k.matrixWorld.compose(k.position,k.quaternion,k.scale),k.matrixWorldInverse.copy(k.matrixWorld).invert(),at[10]===-1)k.projectionMatrix.copy(B.projectionMatrix),k.projectionMatrixInverse.copy(B.projectionMatrixInverse);else{let ct=H+O,C=it+O,b=q-F,rt=nt+(E-F),pt=W*it/C*ct,St=V*it/C*ct;k.projectionMatrix.makePerspective(b,rt,pt,St,ct,C),k.projectionMatrixInverse.copy(k.projectionMatrix).invert()}}function Mt(k,B){B===null?k.matrixWorld.copy(k.matrix):k.matrixWorld.multiplyMatrices(B.matrixWorld,k.matrix),k.matrixWorldInverse.copy(k.matrixWorld).invert()}this.updateCamera=function(k){if(s===null)return;let B=k.near,D=k.far;_.texture!==null&&(_.depthNear>0&&(B=_.depthNear),_.depthFar>0&&(D=_.depthFar)),x.near=P.near=w.near=B,x.far=P.far=w.far=D,(N!==x.near||z!==x.far)&&(s.updateRenderState({depthNear:x.near,depthFar:x.far}),N=x.near,z=x.far),w.layers.mask=k.layers.mask|2,P.layers.mask=k.layers.mask|4,x.layers.mask=w.layers.mask|P.layers.mask;let E=k.parent,at=x.cameras;Mt(x,E);for(let tt=0;tt<at.length;tt++)Mt(at[tt],E);at.length===2?G(x,w,P):x.projectionMatrix.copy(w.projectionMatrix),At(k,x,E)};function At(k,B,D){D===null?k.matrix.copy(B.matrixWorld):(k.matrix.copy(D.matrixWorld),k.matrix.invert(),k.matrix.multiply(B.matrixWorld)),k.matrix.decompose(k.position,k.quaternion,k.scale),k.updateMatrixWorld(!0),k.projectionMatrix.copy(B.projectionMatrix),k.projectionMatrixInverse.copy(B.projectionMatrixInverse),k.isPerspectiveCamera&&(k.fov=Ro*2*Math.atan(1/k.projectionMatrix.elements[5]),k.zoom=1)}this.getCamera=function(){return x},this.getFoveation=function(){if(!(f===null&&p===null))return l},this.setFoveation=function(k){l=k,f!==null&&(f.fixedFoveation=k),p!==null&&p.fixedFoveation!==void 0&&(p.fixedFoveation=k)},this.hasDepthSensing=function(){return _.texture!==null},this.getDepthSensingMesh=function(){return _.getMesh(x)};let Ct=null;function Zt(k,B){if(h=B.getViewerPose(c||o),g=B,h!==null){let D=h.views;p!==null&&(t.setRenderTargetFramebuffer(A,p.framebuffer),t.setRenderTarget(A));let E=!1;D.length!==x.cameras.length&&(x.cameras.length=0,E=!0);for(let H=0;H<D.length;H++){let it=D[H],W=null;if(p!==null)W=p.getViewport(it);else{let S=u.getViewSubImage(f,it);W=S.viewport,H===0&&(t.setRenderTargetTextures(A,S.colorTexture,f.ignoreDepthValues?void 0:S.depthStencilTexture),t.setRenderTarget(A))}let V=y[H];V===void 0&&(V=new In,V.layers.enable(H),V.viewport=new Re,y[H]=V),V.matrix.fromArray(it.transform.matrix),V.matrix.decompose(V.position,V.quaternion,V.scale),V.projectionMatrix.fromArray(it.projectionMatrix),V.projectionMatrixInverse.copy(V.projectionMatrix).invert(),V.viewport.set(W.x,W.y,W.width,W.height),H===0&&(x.matrix.copy(V.matrix),x.matrix.decompose(x.position,x.quaternion,x.scale)),E===!0&&x.cameras.push(V)}let at=s.enabledFeatures;if(at&&at.includes("depth-sensing")&&s.depthUsage=="gpu-optimized"&&u){let H=u.getDepthInformation(D[0]);H&&H.isValid&&H.texture&&_.init(t,H,s.renderState)}}for(let D=0;D<v.length;D++){let E=M[D],at=v[D];E!==null&&at!==void 0&&at.update(E,B,c||o)}Ct&&Ct(k,B),B.detectedPlanes&&n.dispatchEvent({type:"planesdetected",data:B}),g=null}let ee=new wp;ee.setAnimationLoop(Zt),this.setAnimationLoop=function(k){Ct=k},this.dispose=function(){}}},Gr=new Kn,I_=new Oe;function P_(i,t){function e(m,d){m.matrixAutoUpdate===!0&&m.updateMatrix(),d.value.copy(m.matrix)}function n(m,d){d.color.getRGB(m.fogColor.value,wu(i)),d.isFog?(m.fogNear.value=d.near,m.fogFar.value=d.far):d.isFogExp2&&(m.fogDensity.value=d.density)}function s(m,d,A,v,M){d.isMeshBasicMaterial||d.isMeshLambertMaterial?r(m,d):d.isMeshToonMaterial?(r(m,d),u(m,d)):d.isMeshPhongMaterial?(r(m,d),h(m,d)):d.isMeshStandardMaterial?(r(m,d),f(m,d),d.isMeshPhysicalMaterial&&p(m,d,M)):d.isMeshMatcapMaterial?(r(m,d),g(m,d)):d.isMeshDepthMaterial?r(m,d):d.isMeshDistanceMaterial?(r(m,d),_(m,d)):d.isMeshNormalMaterial?r(m,d):d.isLineBasicMaterial?(o(m,d),d.isLineDashedMaterial&&a(m,d)):d.isPointsMaterial?l(m,d,A,v):d.isSpriteMaterial?c(m,d):d.isShadowMaterial?(m.color.value.copy(d.color),m.opacity.value=d.opacity):d.isShaderMaterial&&(d.uniformsNeedUpdate=!1)}function r(m,d){m.opacity.value=d.opacity,d.color&&m.diffuse.value.copy(d.color),d.emissive&&m.emissive.value.copy(d.emissive).multiplyScalar(d.emissiveIntensity),d.map&&(m.map.value=d.map,e(d.map,m.mapTransform)),d.alphaMap&&(m.alphaMap.value=d.alphaMap,e(d.alphaMap,m.alphaMapTransform)),d.bumpMap&&(m.bumpMap.value=d.bumpMap,e(d.bumpMap,m.bumpMapTransform),m.bumpScale.value=d.bumpScale,d.side===Pn&&(m.bumpScale.value*=-1)),d.normalMap&&(m.normalMap.value=d.normalMap,e(d.normalMap,m.normalMapTransform),m.normalScale.value.copy(d.normalScale),d.side===Pn&&m.normalScale.value.negate()),d.displacementMap&&(m.displacementMap.value=d.displacementMap,e(d.displacementMap,m.displacementMapTransform),m.displacementScale.value=d.displacementScale,m.displacementBias.value=d.displacementBias),d.emissiveMap&&(m.emissiveMap.value=d.emissiveMap,e(d.emissiveMap,m.emissiveMapTransform)),d.specularMap&&(m.specularMap.value=d.specularMap,e(d.specularMap,m.specularMapTransform)),d.alphaTest>0&&(m.alphaTest.value=d.alphaTest);let A=t.get(d),v=A.envMap,M=A.envMapRotation;v&&(m.envMap.value=v,Gr.copy(M),Gr.x*=-1,Gr.y*=-1,Gr.z*=-1,v.isCubeTexture&&v.isRenderTargetTexture===!1&&(Gr.y*=-1,Gr.z*=-1),m.envMapRotation.value.setFromMatrix4(I_.makeRotationFromEuler(Gr)),m.flipEnvMap.value=v.isCubeTexture&&v.isRenderTargetTexture===!1?-1:1,m.reflectivity.value=d.reflectivity,m.ior.value=d.ior,m.refractionRatio.value=d.refractionRatio),d.lightMap&&(m.lightMap.value=d.lightMap,m.lightMapIntensity.value=d.lightMapIntensity,e(d.lightMap,m.lightMapTransform)),d.aoMap&&(m.aoMap.value=d.aoMap,m.aoMapIntensity.value=d.aoMapIntensity,e(d.aoMap,m.aoMapTransform))}function o(m,d){m.diffuse.value.copy(d.color),m.opacity.value=d.opacity,d.map&&(m.map.value=d.map,e(d.map,m.mapTransform))}function a(m,d){m.dashSize.value=d.dashSize,m.totalSize.value=d.dashSize+d.gapSize,m.scale.value=d.scale}function l(m,d,A,v){m.diffuse.value.copy(d.color),m.opacity.value=d.opacity,m.size.value=d.size*A,m.scale.value=v*.5,d.map&&(m.map.value=d.map,e(d.map,m.uvTransform)),d.alphaMap&&(m.alphaMap.value=d.alphaMap,e(d.alphaMap,m.alphaMapTransform)),d.alphaTest>0&&(m.alphaTest.value=d.alphaTest)}function c(m,d){m.diffuse.value.copy(d.color),m.opacity.value=d.opacity,m.rotation.value=d.rotation,d.map&&(m.map.value=d.map,e(d.map,m.mapTransform)),d.alphaMap&&(m.alphaMap.value=d.alphaMap,e(d.alphaMap,m.alphaMapTransform)),d.alphaTest>0&&(m.alphaTest.value=d.alphaTest)}function h(m,d){m.specular.value.copy(d.specular),m.shininess.value=Math.max(d.shininess,1e-4)}function u(m,d){d.gradientMap&&(m.gradientMap.value=d.gradientMap)}function f(m,d){m.metalness.value=d.metalness,d.metalnessMap&&(m.metalnessMap.value=d.metalnessMap,e(d.metalnessMap,m.metalnessMapTransform)),m.roughness.value=d.roughness,d.roughnessMap&&(m.roughnessMap.value=d.roughnessMap,e(d.roughnessMap,m.roughnessMapTransform)),d.envMap&&(m.envMapIntensity.value=d.envMapIntensity)}function p(m,d,A){m.ior.value=d.ior,d.sheen>0&&(m.sheenColor.value.copy(d.sheenColor).multiplyScalar(d.sheen),m.sheenRoughness.value=d.sheenRoughness,d.sheenColorMap&&(m.sheenColorMap.value=d.sheenColorMap,e(d.sheenColorMap,m.sheenColorMapTransform)),d.sheenRoughnessMap&&(m.sheenRoughnessMap.value=d.sheenRoughnessMap,e(d.sheenRoughnessMap,m.sheenRoughnessMapTransform))),d.clearcoat>0&&(m.clearcoat.value=d.clearcoat,m.clearcoatRoughness.value=d.clearcoatRoughness,d.clearcoatMap&&(m.clearcoatMap.value=d.clearcoatMap,e(d.clearcoatMap,m.clearcoatMapTransform)),d.clearcoatRoughnessMap&&(m.clearcoatRoughnessMap.value=d.clearcoatRoughnessMap,e(d.clearcoatRoughnessMap,m.clearcoatRoughnessMapTransform)),d.clearcoatNormalMap&&(m.clearcoatNormalMap.value=d.clearcoatNormalMap,e(d.clearcoatNormalMap,m.clearcoatNormalMapTransform),m.clearcoatNormalScale.value.copy(d.clearcoatNormalScale),d.side===Pn&&m.clearcoatNormalScale.value.negate())),d.dispersion>0&&(m.dispersion.value=d.dispersion),d.iridescence>0&&(m.iridescence.value=d.iridescence,m.iridescenceIOR.value=d.iridescenceIOR,m.iridescenceThicknessMinimum.value=d.iridescenceThicknessRange[0],m.iridescenceThicknessMaximum.value=d.iridescenceThicknessRange[1],d.iridescenceMap&&(m.iridescenceMap.value=d.iridescenceMap,e(d.iridescenceMap,m.iridescenceMapTransform)),d.iridescenceThicknessMap&&(m.iridescenceThicknessMap.value=d.iridescenceThicknessMap,e(d.iridescenceThicknessMap,m.iridescenceThicknessMapTransform))),d.transmission>0&&(m.transmission.value=d.transmission,m.transmissionSamplerMap.value=A.texture,m.transmissionSamplerSize.value.set(A.width,A.height),d.transmissionMap&&(m.transmissionMap.value=d.transmissionMap,e(d.transmissionMap,m.transmissionMapTransform)),m.thickness.value=d.thickness,d.thicknessMap&&(m.thicknessMap.value=d.thicknessMap,e(d.thicknessMap,m.thicknessMapTransform)),m.attenuationDistance.value=d.attenuationDistance,m.attenuationColor.value.copy(d.attenuationColor)),d.anisotropy>0&&(m.anisotropyVector.value.set(d.anisotropy*Math.cos(d.anisotropyRotation),d.anisotropy*Math.sin(d.anisotropyRotation)),d.anisotropyMap&&(m.anisotropyMap.value=d.anisotropyMap,e(d.anisotropyMap,m.anisotropyMapTransform))),m.specularIntensity.value=d.specularIntensity,m.specularColor.value.copy(d.specularColor),d.specularColorMap&&(m.specularColorMap.value=d.specularColorMap,e(d.specularColorMap,m.specularColorMapTransform)),d.specularIntensityMap&&(m.specularIntensityMap.value=d.specularIntensityMap,e(d.specularIntensityMap,m.specularIntensityMapTransform))}function g(m,d){d.matcap&&(m.matcap.value=d.matcap)}function _(m,d){let A=t.get(d).light;m.referencePosition.value.setFromMatrixPosition(A.matrixWorld),m.nearDistance.value=A.shadow.camera.near,m.farDistance.value=A.shadow.camera.far}return{refreshFogUniforms:n,refreshMaterialUniforms:s}}function L_(i,t,e,n){let s={},r={},o=[],a=i.getParameter(i.MAX_UNIFORM_BUFFER_BINDINGS);function l(A,v){let M=v.program;n.uniformBlockBinding(A,M)}function c(A,v){let M=s[A.id];M===void 0&&(g(A),M=h(A),s[A.id]=M,A.addEventListener("dispose",m));let R=v.program;n.updateUBOMapping(A,R);let T=t.render.frame;r[A.id]!==T&&(f(A),r[A.id]=T)}function h(A){let v=u();A.__bindingPointIndex=v;let M=i.createBuffer(),R=A.__size,T=A.usage;return i.bindBuffer(i.UNIFORM_BUFFER,M),i.bufferData(i.UNIFORM_BUFFER,R,T),i.bindBuffer(i.UNIFORM_BUFFER,null),i.bindBufferBase(i.UNIFORM_BUFFER,v,M),M}function u(){for(let A=0;A<a;A++)if(o.indexOf(A)===-1)return o.push(A),A;return console.error("THREE.WebGLRenderer: Maximum number of simultaneously usable uniforms groups reached."),0}function f(A){let v=s[A.id],M=A.uniforms,R=A.__cache;i.bindBuffer(i.UNIFORM_BUFFER,v);for(let T=0,w=M.length;T<w;T++){let P=Array.isArray(M[T])?M[T]:[M[T]];for(let y=0,x=P.length;y<x;y++){let N=P[y];if(p(N,T,y,R)===!0){let z=N.__offset,Z=Array.isArray(N.value)?N.value:[N.value],$=0;for(let ot=0;ot<Z.length;ot++){let j=Z[ot],ut=_(j);typeof j=="number"||typeof j=="boolean"?(N.__data[0]=j,i.bufferSubData(i.UNIFORM_BUFFER,z+$,N.__data)):j.isMatrix3?(N.__data[0]=j.elements[0],N.__data[1]=j.elements[1],N.__data[2]=j.elements[2],N.__data[3]=0,N.__data[4]=j.elements[3],N.__data[5]=j.elements[4],N.__data[6]=j.elements[5],N.__data[7]=0,N.__data[8]=j.elements[6],N.__data[9]=j.elements[7],N.__data[10]=j.elements[8],N.__data[11]=0):(j.toArray(N.__data,$),$+=ut.storage/Float32Array.BYTES_PER_ELEMENT)}i.bufferSubData(i.UNIFORM_BUFFER,z,N.__data)}}}i.bindBuffer(i.UNIFORM_BUFFER,null)}function p(A,v,M,R){let T=A.value,w=v+"_"+M;if(R[w]===void 0)return typeof T=="number"||typeof T=="boolean"?R[w]=T:R[w]=T.clone(),!0;{let P=R[w];if(typeof T=="number"||typeof T=="boolean"){if(P!==T)return R[w]=T,!0}else if(P.equals(T)===!1)return P.copy(T),!0}return!1}function g(A){let v=A.uniforms,M=0,R=16;for(let w=0,P=v.length;w<P;w++){let y=Array.isArray(v[w])?v[w]:[v[w]];for(let x=0,N=y.length;x<N;x++){let z=y[x],Z=Array.isArray(z.value)?z.value:[z.value];for(let $=0,ot=Z.length;$<ot;$++){let j=Z[$],ut=_(j),G=M%R,Mt=G%ut.boundary,At=G+Mt;M+=Mt,At!==0&&R-At<ut.storage&&(M+=R-At),z.__data=new Float32Array(ut.storage/Float32Array.BYTES_PER_ELEMENT),z.__offset=M,M+=ut.storage}}}let T=M%R;return T>0&&(M+=R-T),A.__size=M,A.__cache={},this}function _(A){let v={boundary:0,storage:0};return typeof A=="number"||typeof A=="boolean"?(v.boundary=4,v.storage=4):A.isVector2?(v.boundary=8,v.storage=8):A.isVector3||A.isColor?(v.boundary=16,v.storage=12):A.isVector4?(v.boundary=16,v.storage=16):A.isMatrix3?(v.boundary=48,v.storage=48):A.isMatrix4?(v.boundary=64,v.storage=64):A.isTexture?console.warn("THREE.WebGLRenderer: Texture samplers can not be part of an uniforms group."):console.warn("THREE.WebGLRenderer: Unsupported uniform value type.",A),v}function m(A){let v=A.target;v.removeEventListener("dispose",m);let M=o.indexOf(v.__bindingPointIndex);o.splice(M,1),i.deleteBuffer(s[v.id]),delete s[v.id],delete r[v.id]}function d(){for(let A in s)i.deleteBuffer(s[A]);o=[],s={},r={}}return{bind:l,update:c,dispose:d}}var E0=class{constructor(t={}){let{canvas:e=Wd(),context:n=null,depth:s=!0,stencil:r=!1,alpha:o=!1,antialias:a=!1,premultipliedAlpha:l=!0,preserveDrawingBuffer:c=!1,powerPreference:h="default",failIfMajorPerformanceCaveat:u=!1,reverseDepthBuffer:f=!1}=t;this.isWebGLRenderer=!0;let p;if(n!==null){if(typeof WebGLRenderingContext<"u"&&n instanceof WebGLRenderingContext)throw new Error("THREE.WebGLRenderer: WebGL 1 is not supported since r163.");p=n.getContextAttributes().alpha}else p=o;let g=new Uint32Array(4),_=new Int32Array(4),m=null,d=null,A=[],v=[];this.domElement=e,this.debug={checkShaderErrors:!0,onShaderError:null},this.autoClear=!0,this.autoClearColor=!0,this.autoClearDepth=!0,this.autoClearStencil=!0,this.sortObjects=!0,this.clippingPlanes=[],this.localClippingEnabled=!1,this._outputColorSpace=nn,this.toneMapping=ki,this.toneMappingExposure=1;let M=this,R=!1,T=0,w=0,P=null,y=-1,x=null,N=new Re,z=new Re,Z=null,$=new re(0),ot=0,j=e.width,ut=e.height,G=1,Mt=null,At=null,Ct=new Re(0,0,j,ut),Zt=new Re(0,0,j,ut),ee=!1,k=new Do,B=!1,D=!1;this.transmissionResolutionScale=1;let E=new Oe,at=new Oe,tt=new Q,H=new Re,it={background:null,fog:null,environment:null,overrideMaterial:null,isScene:!0},W=!1;function V(){return P===null?G:1}let S=n;function et(I,J){return e.getContext(I,J)}try{let I={alpha:!0,depth:s,stencil:r,antialias:a,premultipliedAlpha:l,preserveDrawingBuffer:c,powerPreference:h,failIfMajorPerformanceCaveat:u};if("setAttribute"in e&&e.setAttribute("data-engine",`three.js r${"174"}`),e.addEventListener("webglcontextlost",vt,!1),e.addEventListener("webglcontextrestored",Dt,!1),e.addEventListener("webglcontextcreationerror",zt,!1),S===null){let J="webgl2";if(S=et(J,I),S===null)throw et(J)?new Error("Error creating WebGL context with your selected attributes."):new Error("Error creating WebGL context.")}}catch(I){throw console.error("THREE.WebGLRenderer: "+I.message),I}let q,nt,O,F,ct,C,b,rt,pt,St,mt,Vt,Nt,Bt,ue,Tt,Qt,Ft,qt,It,Se,fe,Ue,K;function dt(){q=new $y(S),q.init(),fe=new A_(S,q),nt=new Qy(S,q,t,fe),O=new E_(S,q),nt.reverseDepthBuffer&&f&&O.buffers.depth.setReversed(!0),F=new jy(S),ct=new f_,C=new T_(S,q,O,ct,nt,fe,F),b=new Wy(M),rt=new Zy(M),pt=new rg(S),Ue=new zy(S,pt),St=new Ky(S,pt,F,Ue),mt=new ev(S,St,pt,F),qt=new tv(S,nt,C),Tt=new Gy(ct),Vt=new u_(M,b,rt,q,nt,Ue,Tt),Nt=new P_(M,ct),Bt=new p_,ue=new x_(q),Ft=new Hy(M,b,rt,O,mt,p,l),Qt=new b_(M,mt,nt),K=new L_(S,F,nt,O),It=new Vy(S,q,F),Se=new Jy(S,q,F),F.programs=Vt.programs,M.capabilities=nt,M.extensions=q,M.properties=ct,M.renderLists=Bt,M.shadowMap=Qt,M.state=O,M.info=F}dt();let gt=new Vu(M,S);this.xr=gt,this.getContext=function(){return S},this.getContextAttributes=function(){return S.getContextAttributes()},this.forceContextLoss=function(){let I=q.get("WEBGL_lose_context");I&&I.loseContext()},this.forceContextRestore=function(){let I=q.get("WEBGL_lose_context");I&&I.restoreContext()},this.getPixelRatio=function(){return G},this.setPixelRatio=function(I){I!==void 0&&(G=I,this.setSize(j,ut,!1))},this.getSize=function(I){return I.set(j,ut)},this.setSize=function(I,J,ft=!0){if(gt.isPresenting){console.warn("THREE.WebGLRenderer: Can't change size while VR device is presenting.");return}j=I,ut=J,e.width=Math.floor(I*G),e.height=Math.floor(J*G),ft===!0&&(e.style.width=I+"px",e.style.height=J+"px"),this.setViewport(0,0,I,J)},this.getDrawingBufferSize=function(I){return I.set(j*G,ut*G).floor()},this.setDrawingBufferSize=function(I,J,ft){j=I,ut=J,G=ft,e.width=Math.floor(I*ft),e.height=Math.floor(J*ft),this.setViewport(0,0,I,J)},this.getCurrentViewport=function(I){return I.copy(N)},this.getViewport=function(I){return I.copy(Ct)},this.setViewport=function(I,J,ft,lt){I.isVector4?Ct.set(I.x,I.y,I.z,I.w):Ct.set(I,J,ft,lt),O.viewport(N.copy(Ct).multiplyScalar(G).round())},this.getScissor=function(I){return I.copy(Zt)},this.setScissor=function(I,J,ft,lt){I.isVector4?Zt.set(I.x,I.y,I.z,I.w):Zt.set(I,J,ft,lt),O.scissor(z.copy(Zt).multiplyScalar(G).round())},this.getScissorTest=function(){return ee},this.setScissorTest=function(I){O.setScissorTest(ee=I)},this.setOpaqueSort=function(I){Mt=I},this.setTransparentSort=function(I){At=I},this.getClearColor=function(I){return I.copy(Ft.getClearColor())},this.setClearColor=function(){Ft.setClearColor(...arguments)},this.getClearAlpha=function(){return Ft.getClearAlpha()},this.setClearAlpha=function(){Ft.setClearAlpha(...arguments)},this.clear=function(I=!0,J=!0,ft=!0){let lt=0;if(I){let st=!1;if(P!==null){let yt=P.texture.format;st=yt===Yc||yt===qc||yt===Xc}if(st){let yt=P.texture.type,Lt=yt===ss||yt===nr||yt===Bo||yt===Hr||yt===Qc||yt===Gc,Gt=Ft.getClearColor(),Xt=Ft.getClearAlpha(),te=Gt.r,se=Gt.g,Jt=Gt.b;Lt?(g[0]=te,g[1]=se,g[2]=Jt,g[3]=Xt,S.clearBufferuiv(S.COLOR,0,g)):(_[0]=te,_[1]=se,_[2]=Jt,_[3]=Xt,S.clearBufferiv(S.COLOR,0,_))}else lt|=S.COLOR_BUFFER_BIT}J&&(lt|=S.DEPTH_BUFFER_BIT),ft&&(lt|=S.STENCIL_BUFFER_BIT,this.state.buffers.stencil.setMask(4294967295)),S.clear(lt)},this.clearColor=function(){this.clear(!0,!1,!1)},this.clearDepth=function(){this.clear(!1,!0,!1)},this.clearStencil=function(){this.clear(!1,!1,!0)},this.dispose=function(){e.removeEventListener("webglcontextlost",vt,!1),e.removeEventListener("webglcontextrestored",Dt,!1),e.removeEventListener("webglcontextcreationerror",zt,!1),Ft.dispose(),Bt.dispose(),ue.dispose(),ct.dispose(),b.dispose(),rt.dispose(),mt.dispose(),Ue.dispose(),K.dispose(),Vt.dispose(),gt.dispose(),gt.removeEventListener("sessionstart",ta),gt.removeEventListener("sessionend",gi),Nn.stop()};function vt(I){I.preventDefault(),console.log("THREE.WebGLRenderer: Context Lost."),R=!0}function Dt(){console.log("THREE.WebGLRenderer: Context Restored."),R=!1;let I=F.autoReset,J=Qt.enabled,ft=Qt.autoUpdate,lt=Qt.needsUpdate,st=Qt.type;dt(),F.autoReset=I,Qt.enabled=J,Qt.autoUpdate=ft,Qt.needsUpdate=lt,Qt.type=st}function zt(I){console.error("THREE.WebGLRenderer: A WebGL context could not be created. Reason: ",I.statusMessage)}function ae(I){let J=I.target;J.removeEventListener("dispose",ae),ze(J)}function ze(I){ln(I),ct.remove(I)}function ln(I){let J=ct.get(I).programs;J!==void 0&&(J.forEach(function(ft){Vt.releaseProgram(ft)}),I.isShaderMaterial&&Vt.releaseShaderCache(I))}this.renderBufferDirect=function(I,J,ft,lt,st,yt){J===null&&(J=it);let Lt=st.isMesh&&st.matrixWorld.determinant()<0,Gt=dn(I,J,ft,lt,st);O.setMaterial(lt,Lt);let Xt=ft.index,te=1;if(lt.wireframe===!0){if(Xt=St.getWireframeAttribute(ft),Xt===void 0)return;te=2}let se=ft.drawRange,Jt=ft.attributes.position,ne=se.start*te,Te=(se.start+se.count)*te;yt!==null&&(ne=Math.max(ne,yt.start*te),Te=Math.min(Te,(yt.start+yt.count)*te)),Xt!==null?(ne=Math.max(ne,0),Te=Math.min(Te,Xt.count)):Jt!=null&&(ne=Math.max(ne,0),Te=Math.min(Te,Jt.count));let $e=Te-ne;if($e<0||$e===1/0)return;Ue.setup(st,lt,Gt,ft,Xt);let Qe,be=It;if(Xt!==null&&(Qe=pt.get(Xt),be=Se,be.setIndex(Qe)),st.isMesh)lt.wireframe===!0?(O.setLineWidth(lt.wireframeLinewidth*V()),be.setMode(S.LINES)):be.setMode(S.TRIANGLES);else if(st.isLine){let jt=lt.linewidth;jt===void 0&&(jt=1),O.setLineWidth(jt*V()),st.isLineSegments?be.setMode(S.LINES):st.isLineLoop?be.setMode(S.LINE_LOOP):be.setMode(S.LINE_STRIP)}else st.isPoints?be.setMode(S.POINTS):st.isSprite&&be.setMode(S.TRIANGLES);if(st.isBatchedMesh)if(st._multiDrawInstances!==null)sr("THREE.WebGLRenderer: renderMultiDrawInstances has been deprecated and will be removed in r184. Append to renderMultiDraw arguments and use indirection."),be.renderMultiDrawInstances(st._multiDrawStarts,st._multiDrawCounts,st._multiDrawCount,st._multiDrawInstances);else if(q.get("WEBGL_multi_draw"))be.renderMultiDraw(st._multiDrawStarts,st._multiDrawCounts,st._multiDrawCount);else{let jt=st._multiDrawStarts,Kt=st._multiDrawCounts,Ce=st._multiDrawCount,Ie=Xt?pt.get(Xt).bytesPerElement:1,Bs=ct.get(lt).currentProgram.getUniforms();for(let je=0;je<Ce;je++)Bs.setValue(S,"_gl_DrawID",je),be.render(jt[je]/Ie,Kt[je])}else if(st.isInstancedMesh)be.renderInstances(ne,$e,st.count);else if(ft.isInstancedBufferGeometry){let jt=ft._maxInstanceCount!==void 0?ft._maxInstanceCount:1/0,Kt=Math.min(ft.instanceCount,jt);be.renderInstances(ne,$e,Kt)}else be.render(ne,$e)};function Ee(I,J,ft){I.transparent===!0&&I.side===jn&&I.forceSinglePass===!1?(I.side=Pn,I.needsUpdate=!0,eo(I,J,ft),I.side=bs,I.needsUpdate=!0,eo(I,J,ft),I.side=jn):eo(I,J,ft)}this.compile=function(I,J,ft=null){ft===null&&(ft=I),d=ue.get(ft),d.init(J),v.push(d),ft.traverseVisible(function(st){st.isLight&&st.layers.test(J.layers)&&(d.pushLight(st),st.castShadow&&d.pushShadow(st))}),I!==ft&&I.traverseVisible(function(st){st.isLight&&st.layers.test(J.layers)&&(d.pushLight(st),st.castShadow&&d.pushShadow(st))}),d.setupLights();let lt=new Set;return I.traverse(function(st){if(!(st.isMesh||st.isPoints||st.isLine||st.isSprite))return;let yt=st.material;if(yt)if(Array.isArray(yt))for(let Lt=0;Lt<yt.length;Lt++){let Gt=yt[Lt];Ee(Gt,ft,st),lt.add(Gt)}else Ee(yt,ft,st),lt.add(yt)}),d=v.pop(),lt},this.compileAsync=function(I,J,ft=null){let lt=this.compile(I,J,ft);return new Promise(st=>{function yt(){if(lt.forEach(function(Lt){ct.get(Lt).currentProgram.isReady()&&lt.delete(Lt)}),lt.size===0){st(I);return}setTimeout(yt,10)}q.get("KHR_parallel_shader_compile")!==null?yt():setTimeout(yt,10)})};let Dn=null;function ii(I){Dn&&Dn(I)}function ta(){Nn.stop()}function gi(){Nn.start()}let Nn=new wp;Nn.setAnimationLoop(ii),typeof self<"u"&&Nn.setContext(self),this.setAnimationLoop=function(I){Dn=I,gt.setAnimationLoop(I),I===null?Nn.stop():Nn.start()},gt.addEventListener("sessionstart",ta),gt.addEventListener("sessionend",gi),this.render=function(I,J){if(J!==void 0&&J.isCamera!==!0){console.error("THREE.WebGLRenderer.render: camera is not an instance of THREE.Camera.");return}if(R===!0)return;if(I.matrixWorldAutoUpdate===!0&&I.updateMatrixWorld(),J.parent===null&&J.matrixWorldAutoUpdate===!0&&J.updateMatrixWorld(),gt.enabled===!0&&gt.isPresenting===!0&&(gt.cameraAutoUpdate===!0&&gt.updateCamera(J),J=gt.getCamera()),I.isScene===!0&&I.onBeforeRender(M,I,J,P),d=ue.get(I,v.length),d.init(J),v.push(d),at.multiplyMatrices(J.projectionMatrix,J.matrixWorldInverse),k.setFromProjectionMatrix(at),D=this.localClippingEnabled,B=Tt.init(this.clippingPlanes,D),m=Bt.get(I,A.length),m.init(),A.push(m),gt.enabled===!0&&gt.isPresenting===!0){let yt=M.xr.getDepthSensingMesh();yt!==null&&ea(yt,J,-1/0,M.sortObjects)}ea(I,J,0,M.sortObjects),m.finish(),M.sortObjects===!0&&m.sort(Mt,At),W=gt.enabled===!1||gt.isPresenting===!1||gt.hasDepthSensing()===!1,W&&Ft.addToRenderList(m,I),this.info.render.frame++,B===!0&&Tt.beginShadows();let ft=d.state.shadowsArray;Qt.render(ft,I,J),B===!0&&Tt.endShadows(),this.info.autoReset===!0&&this.info.reset();let lt=m.opaque,st=m.transmissive;if(d.setupLights(),J.isArrayCamera){let yt=J.cameras;if(st.length>0)for(let Lt=0,Gt=yt.length;Lt<Gt;Lt++){let Xt=yt[Lt];gr(lt,st,I,Xt)}W&&Ft.render(I);for(let Lt=0,Gt=yt.length;Lt<Gt;Lt++){let Xt=yt[Lt];to(m,I,Xt,Xt.viewport)}}else st.length>0&&gr(lt,st,I,J),W&&Ft.render(I),to(m,I,J);P!==null&&w===0&&(C.updateMultisampleRenderTarget(P),C.updateRenderTargetMipmap(P)),I.isScene===!0&&I.onAfterRender(M,I,J),Ue.resetDefaultState(),y=-1,x=null,v.pop(),v.length>0?(d=v[v.length-1],B===!0&&Tt.setGlobalState(M.clippingPlanes,d.state.camera)):d=null,A.pop(),A.length>0?m=A[A.length-1]:m=null};function ea(I,J,ft,lt){if(I.visible===!1)return;if(I.layers.test(J.layers)){if(I.isGroup)ft=I.renderOrder;else if(I.isLOD)I.autoUpdate===!0&&I.update(J);else if(I.isLight)d.pushLight(I),I.castShadow&&d.pushShadow(I);else if(I.isSprite){if(!I.frustumCulled||k.intersectsSprite(I)){lt&&H.setFromMatrixPosition(I.matrixWorld).applyMatrix4(at);let Lt=mt.update(I),Gt=I.material;Gt.visible&&m.push(I,Lt,Gt,ft,H.z,null)}}else if((I.isMesh||I.isLine||I.isPoints)&&(!I.frustumCulled||k.intersectsObject(I))){let Lt=mt.update(I),Gt=I.material;if(lt&&(I.boundingSphere!==void 0?(I.boundingSphere===null&&I.computeBoundingSphere(),H.copy(I.boundingSphere.center)):(Lt.boundingSphere===null&&Lt.computeBoundingSphere(),H.copy(Lt.boundingSphere.center)),H.applyMatrix4(I.matrixWorld).applyMatrix4(at)),Array.isArray(Gt)){let Xt=Lt.groups;for(let te=0,se=Xt.length;te<se;te++){let Jt=Xt[te],ne=Gt[Jt.materialIndex];ne&&ne.visible&&m.push(I,Lt,ne,ft,H.z,Jt)}}else Gt.visible&&m.push(I,Lt,Gt,ft,H.z,null)}}let yt=I.children;for(let Lt=0,Gt=yt.length;Lt<Gt;Lt++)ea(yt[Lt],J,ft,lt)}function to(I,J,ft,lt){let st=I.opaque,yt=I.transmissive,Lt=I.transparent;d.setupLightsView(ft),B===!0&&Tt.setGlobalState(M.clippingPlanes,ft),lt&&O.viewport(N.copy(lt)),st.length>0&&Gi(st,J,ft),yt.length>0&&Gi(yt,J,ft),Lt.length>0&&Gi(Lt,J,ft),O.buffers.depth.setTest(!0),O.buffers.depth.setMask(!0),O.buffers.color.setMask(!0),O.setPolygonOffset(!1)}function gr(I,J,ft,lt){if((ft.isScene===!0?ft.overrideMaterial:null)!==null)return;d.state.transmissionRenderTarget[lt.id]===void 0&&(d.state.transmissionRenderTarget[lt.id]=new Mi(1,1,{generateMipmaps:!0,type:q.has("EXT_color_buffer_half_float")||q.has("EXT_color_buffer_float")?ir:ss,minFilter:is,samples:4,stencilBuffer:r,resolveDepthBuffer:!1,resolveStencilBuffer:!1,colorSpace:Ae.workingColorSpace}));let yt=d.state.transmissionRenderTarget[lt.id],Lt=lt.viewport||N;yt.setSize(Lt.z*M.transmissionResolutionScale,Lt.w*M.transmissionResolutionScale);let Gt=M.getRenderTarget();M.setRenderTarget(yt),M.getClearColor($),ot=M.getClearAlpha(),ot<1&&M.setClearColor(16777215,.5),M.clear(),W&&Ft.render(ft);let Xt=M.toneMapping;M.toneMapping=ki;let te=lt.viewport;if(lt.viewport!==void 0&&(lt.viewport=void 0),d.setupLightsView(lt),B===!0&&Tt.setGlobalState(M.clippingPlanes,lt),Gi(I,ft,lt),C.updateMultisampleRenderTarget(yt),C.updateRenderTargetMipmap(yt),q.has("WEBGL_multisampled_render_to_texture")===!1){let se=!1;for(let Jt=0,ne=J.length;Jt<ne;Jt++){let Te=J[Jt],$e=Te.object,Qe=Te.geometry,be=Te.material,jt=Te.group;if(be.side===jn&&$e.layers.test(lt.layers)){let Kt=be.side;be.side=Pn,be.needsUpdate=!0,bl($e,ft,lt,Qe,be,jt),be.side=Kt,be.needsUpdate=!0,se=!0}}se===!0&&(C.updateMultisampleRenderTarget(yt),C.updateRenderTargetMipmap(yt))}M.setRenderTarget(Gt),M.setClearColor($,ot),te!==void 0&&(lt.viewport=te),M.toneMapping=Xt}function Gi(I,J,ft){let lt=J.isScene===!0?J.overrideMaterial:null;for(let st=0,yt=I.length;st<yt;st++){let Lt=I[st],Gt=Lt.object,Xt=Lt.geometry,te=lt===null?Lt.material:lt,se=Lt.group;Gt.layers.test(ft.layers)&&bl(Gt,J,ft,Xt,te,se)}}function bl(I,J,ft,lt,st,yt){I.onBeforeRender(M,J,ft,lt,st,yt),I.modelViewMatrix.multiplyMatrices(ft.matrixWorldInverse,I.matrixWorld),I.normalMatrix.getNormalMatrix(I.modelViewMatrix),st.onBeforeRender(M,J,ft,lt,I,yt),st.transparent===!0&&st.side===jn&&st.forceSinglePass===!1?(st.side=Pn,st.needsUpdate=!0,M.renderBufferDirect(ft,J,lt,st,I,yt),st.side=bs,st.needsUpdate=!0,M.renderBufferDirect(ft,J,lt,st,I,yt),st.side=jn):M.renderBufferDirect(ft,J,lt,st,I,yt),I.onAfterRender(M,J,ft,lt,st,yt)}function eo(I,J,ft){J.isScene!==!0&&(J=it);let lt=ct.get(I),st=d.state.lights,yt=d.state.shadowsArray,Lt=st.state.version,Gt=Vt.getParameters(I,st.state,yt,J,ft),Xt=Vt.getProgramCacheKey(Gt),te=lt.programs;lt.environment=I.isMeshStandardMaterial?J.environment:null,lt.fog=J.fog,lt.envMap=(I.isMeshStandardMaterial?rt:b).get(I.envMap||lt.environment),lt.envMapRotation=lt.environment!==null&&I.envMap===null?J.environmentRotation:I.envMapRotation,te===void 0&&(I.addEventListener("dispose",ae),te=new Map,lt.programs=te);let se=te.get(Xt);if(se!==void 0){if(lt.currentProgram===se&&lt.lightsStateVersion===Lt)return Wi(I,Gt),se}else Gt.uniforms=Vt.getUniforms(I),I.onBeforeCompile(Gt,M),se=Vt.acquireProgram(Gt,Xt),te.set(Xt,se),lt.uniforms=Gt.uniforms;let Jt=lt.uniforms;return(!I.isShaderMaterial&&!I.isRawShaderMaterial||I.clipping===!0)&&(Jt.clippingPlanes=Tt.uniform),Wi(I,Gt),lt.needsLights=Tl(I),lt.lightsStateVersion=Lt,lt.needsLights&&(Jt.ambientLightColor.value=st.state.ambient,Jt.lightProbe.value=st.state.probe,Jt.directionalLights.value=st.state.directional,Jt.directionalLightShadows.value=st.state.directionalShadow,Jt.spotLights.value=st.state.spot,Jt.spotLightShadows.value=st.state.spotShadow,Jt.rectAreaLights.value=st.state.rectArea,Jt.ltc_1.value=st.state.rectAreaLTC1,Jt.ltc_2.value=st.state.rectAreaLTC2,Jt.pointLights.value=st.state.point,Jt.pointLightShadows.value=st.state.pointShadow,Jt.hemisphereLights.value=st.state.hemi,Jt.directionalShadowMap.value=st.state.directionalShadowMap,Jt.directionalShadowMatrix.value=st.state.directionalShadowMatrix,Jt.spotShadowMap.value=st.state.spotShadowMap,Jt.spotLightMatrix.value=st.state.spotLightMatrix,Jt.spotLightMap.value=st.state.spotLightMap,Jt.pointShadowMap.value=st.state.pointShadowMap,Jt.pointShadowMatrix.value=st.state.pointShadowMatrix),lt.currentProgram=se,lt.uniformsList=null,se}function wl(I){if(I.uniformsList===null){let J=I.currentProgram.getUniforms();I.uniformsList=zo.seqWithValue(J.seq,I.uniforms)}return I.uniformsList}function Wi(I,J){let ft=ct.get(I);ft.outputColorSpace=J.outputColorSpace,ft.batching=J.batching,ft.batchingColor=J.batchingColor,ft.instancing=J.instancing,ft.instancingColor=J.instancingColor,ft.instancingMorph=J.instancingMorph,ft.skinning=J.skinning,ft.morphTargets=J.morphTargets,ft.morphNormals=J.morphNormals,ft.morphColors=J.morphColors,ft.morphTargetsCount=J.morphTargetsCount,ft.numClippingPlanes=J.numClippingPlanes,ft.numIntersection=J.numClipIntersection,ft.vertexAlphas=J.vertexAlphas,ft.vertexTangents=J.vertexTangents,ft.toneMapping=J.toneMapping}function dn(I,J,ft,lt,st){J.isScene!==!0&&(J=it),C.resetTextureUnits();let yt=J.fog,Lt=lt.isMeshStandardMaterial?J.environment:null,Gt=P===null?M.outputColorSpace:P.isXRRenderTarget===!0?P.texture.colorSpace:Ir,Xt=(lt.isMeshStandardMaterial?rt:b).get(lt.envMap||Lt),te=lt.vertexColors===!0&&!!ft.attributes.color&&ft.attributes.color.itemSize===4,se=!!ft.attributes.tangent&&(!!lt.normalMap||lt.anisotropy>0),Jt=!!ft.morphAttributes.position,ne=!!ft.morphAttributes.normal,Te=!!ft.morphAttributes.color,$e=ki;lt.toneMapped&&(P===null||P.isXRRenderTarget===!0)&&($e=M.toneMapping);let Qe=ft.morphAttributes.position||ft.morphAttributes.normal||ft.morphAttributes.color,be=Qe!==void 0?Qe.length:0,jt=ct.get(lt),Kt=d.state.lights;if(B===!0&&(D===!0||I!==x)){let Rn=I===x&&lt.id===y;Tt.setState(lt,I,Rn)}let Ce=!1;lt.version===jt.__version?(jt.needsLights&&jt.lightsStateVersion!==Kt.state.version||jt.outputColorSpace!==Gt||st.isBatchedMesh&&jt.batching===!1||!st.isBatchedMesh&&jt.batching===!0||st.isBatchedMesh&&jt.batchingColor===!0&&st.colorTexture===null||st.isBatchedMesh&&jt.batchingColor===!1&&st.colorTexture!==null||st.isInstancedMesh&&jt.instancing===!1||!st.isInstancedMesh&&jt.instancing===!0||st.isSkinnedMesh&&jt.skinning===!1||!st.isSkinnedMesh&&jt.skinning===!0||st.isInstancedMesh&&jt.instancingColor===!0&&st.instanceColor===null||st.isInstancedMesh&&jt.instancingColor===!1&&st.instanceColor!==null||st.isInstancedMesh&&jt.instancingMorph===!0&&st.morphTexture===null||st.isInstancedMesh&&jt.instancingMorph===!1&&st.morphTexture!==null||jt.envMap!==Xt||lt.fog===!0&&jt.fog!==yt||jt.numClippingPlanes!==void 0&&(jt.numClippingPlanes!==Tt.numPlanes||jt.numIntersection!==Tt.numIntersection)||jt.vertexAlphas!==te||jt.vertexTangents!==se||jt.morphTargets!==Jt||jt.morphNormals!==ne||jt.morphColors!==Te||jt.toneMapping!==$e||jt.morphTargetsCount!==be)&&(Ce=!0):(Ce=!0,jt.__version=lt.version);let Ie=jt.currentProgram;Ce===!0&&(Ie=eo(lt,J,st));let Bs=!1,je=!1,Xi=!1,Fe=Ie.getUniforms(),Ke=jt.uniforms;if(O.useProgram(Ie.program)&&(Bs=!0,je=!0,Xi=!0),lt.id!==y&&(y=lt.id,je=!0),Bs||x!==I){O.buffers.depth.getReversed()?(E.copy(I.projectionMatrix),qd(E),Yd(E),Fe.setValue(S,"projectionMatrix",E)):Fe.setValue(S,"projectionMatrix",I.projectionMatrix),Fe.setValue(S,"viewMatrix",I.matrixWorldInverse);let Un=Fe.map.cameraPosition;Un!==void 0&&Un.setValue(S,tt.setFromMatrixPosition(I.matrixWorld)),nt.logarithmicDepthBuffer&&Fe.setValue(S,"logDepthBufFC",2/(Math.log(I.far+1)/Math.LN2)),(lt.isMeshPhongMaterial||lt.isMeshToonMaterial||lt.isMeshLambertMaterial||lt.isMeshBasicMaterial||lt.isMeshStandardMaterial||lt.isShaderMaterial)&&Fe.setValue(S,"isOrthographic",I.isOrthographicCamera===!0),x!==I&&(x=I,je=!0,Xi=!0)}if(st.isSkinnedMesh){Fe.setOptional(S,st,"bindMatrix"),Fe.setOptional(S,st,"bindMatrixInverse");let Rn=st.skeleton;Rn&&(Rn.boneTexture===null&&Rn.computeBoneTexture(),Fe.setValue(S,"boneTexture",Rn.boneTexture,C))}st.isBatchedMesh&&(Fe.setOptional(S,st,"batchingTexture"),Fe.setValue(S,"batchingTexture",st._matricesTexture,C),Fe.setOptional(S,st,"batchingIdTexture"),Fe.setValue(S,"batchingIdTexture",st._indirectTexture,C),Fe.setOptional(S,st,"batchingColorTexture"),st._colorsTexture!==null&&Fe.setValue(S,"batchingColorTexture",st._colorsTexture,C));let qn=ft.morphAttributes;if((qn.position!==void 0||qn.normal!==void 0||qn.color!==void 0)&&qt.update(st,ft,Ie),(je||jt.receiveShadow!==st.receiveShadow)&&(jt.receiveShadow=st.receiveShadow,Fe.setValue(S,"receiveShadow",st.receiveShadow)),lt.isMeshGouraudMaterial&&lt.envMap!==null&&(Ke.envMap.value=Xt,Ke.flipEnvMap.value=Xt.isCubeTexture&&Xt.isRenderTargetTexture===!1?-1:1),lt.isMeshStandardMaterial&&lt.envMap===null&&J.environment!==null&&(Ke.envMapIntensity.value=J.environmentIntensity),je&&(Fe.setValue(S,"toneMappingExposure",M.toneMappingExposure),jt.needsLights&&El(Ke,Xi),yt&&lt.fog===!0&&Nt.refreshFogUniforms(Ke,yt),Nt.refreshMaterialUniforms(Ke,lt,G,ut,d.state.transmissionRenderTarget[I.id]),zo.upload(S,wl(jt),Ke,C)),lt.isShaderMaterial&&lt.uniformsNeedUpdate===!0&&(zo.upload(S,wl(jt),Ke,C),lt.uniformsNeedUpdate=!1),lt.isSpriteMaterial&&Fe.setValue(S,"center",st.center),Fe.setValue(S,"modelViewMatrix",st.modelViewMatrix),Fe.setValue(S,"normalMatrix",st.normalMatrix),Fe.setValue(S,"modelMatrix",st.matrixWorld),lt.isShaderMaterial||lt.isRawShaderMaterial){let Rn=lt.uniformsGroups;for(let Un=0,si=Rn.length;Un<si;Un++){let qi=Rn[Un];K.update(qi,Ie),K.bind(qi,Ie)}}return Ie}function El(I,J){I.ambientLightColor.needsUpdate=J,I.lightProbe.needsUpdate=J,I.directionalLights.needsUpdate=J,I.directionalLightShadows.needsUpdate=J,I.pointLights.needsUpdate=J,I.pointLightShadows.needsUpdate=J,I.spotLights.needsUpdate=J,I.spotLightShadows.needsUpdate=J,I.rectAreaLights.needsUpdate=J,I.hemisphereLights.needsUpdate=J}function Tl(I){return I.isMeshLambertMaterial||I.isMeshToonMaterial||I.isMeshPhongMaterial||I.isMeshStandardMaterial||I.isShadowMaterial||I.isShaderMaterial&&I.lights===!0}this.getActiveCubeFace=function(){return T},this.getActiveMipmapLevel=function(){return w},this.getRenderTarget=function(){return P},this.setRenderTargetTextures=function(I,J,ft){ct.get(I.texture).__webglTexture=J,ct.get(I.depthTexture).__webglTexture=ft;let lt=ct.get(I);lt.__hasExternalTextures=!0,lt.__autoAllocateDepthBuffer=ft===void 0,lt.__autoAllocateDepthBuffer||q.has("WEBGL_multisampled_render_to_texture")===!0&&(console.warn("THREE.WebGLRenderer: Render-to-texture extension was disabled because an external texture was provided"),lt.__useRenderToTexture=!1)},this.setRenderTargetFramebuffer=function(I,J){let ft=ct.get(I);ft.__webglFramebuffer=J,ft.__useDefaultFramebuffer=J===void 0};let no=S.createFramebuffer();this.setRenderTarget=function(I,J=0,ft=0){P=I,T=J,w=ft;let lt=!0,st=null,yt=!1,Lt=!1;if(I){let Xt=ct.get(I);if(Xt.__useDefaultFramebuffer!==void 0)O.bindFramebuffer(S.FRAMEBUFFER,null),lt=!1;else if(Xt.__webglFramebuffer===void 0)C.setupRenderTarget(I);else if(Xt.__hasExternalTextures)C.rebindTextures(I,ct.get(I.texture).__webglTexture,ct.get(I.depthTexture).__webglTexture);else if(I.depthBuffer){let Jt=I.depthTexture;if(Xt.__boundDepthTexture!==Jt){if(Jt!==null&&ct.has(Jt)&&(I.width!==Jt.image.width||I.height!==Jt.image.height))throw new Error("WebGLRenderTarget: Attached DepthTexture is initialized to the incorrect size.");C.setupDepthRenderbuffer(I)}}let te=I.texture;(te.isData3DTexture||te.isDataArrayTexture||te.isCompressedArrayTexture)&&(Lt=!0);let se=ct.get(I).__webglFramebuffer;I.isWebGLCubeRenderTarget?(Array.isArray(se[J])?st=se[J][ft]:st=se[J],yt=!0):I.samples>0&&C.useMultisampledRTT(I)===!1?st=ct.get(I).__webglMultisampledFramebuffer:Array.isArray(se)?st=se[ft]:st=se,N.copy(I.viewport),z.copy(I.scissor),Z=I.scissorTest}else N.copy(Ct).multiplyScalar(G).floor(),z.copy(Zt).multiplyScalar(G).floor(),Z=ee;if(ft!==0&&(st=no),O.bindFramebuffer(S.FRAMEBUFFER,st)&&lt&&O.drawBuffers(I,st),O.viewport(N),O.scissor(z),O.setScissorTest(Z),yt){let Xt=ct.get(I.texture);S.framebufferTexture2D(S.FRAMEBUFFER,S.COLOR_ATTACHMENT0,S.TEXTURE_CUBE_MAP_POSITIVE_X+J,Xt.__webglTexture,ft)}else if(Lt){let Xt=ct.get(I.texture),te=J;S.framebufferTextureLayer(S.FRAMEBUFFER,S.COLOR_ATTACHMENT0,Xt.__webglTexture,ft,te)}else if(I!==null&&ft!==0){let Xt=ct.get(I.texture);S.framebufferTexture2D(S.FRAMEBUFFER,S.COLOR_ATTACHMENT0,S.TEXTURE_2D,Xt.__webglTexture,ft)}y=-1},this.readRenderTargetPixels=function(I,J,ft,lt,st,yt,Lt){if(!(I&&I.isWebGLRenderTarget)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not THREE.WebGLRenderTarget.");return}let Gt=ct.get(I).__webglFramebuffer;if(I.isWebGLCubeRenderTarget&&Lt!==void 0&&(Gt=Gt[Lt]),Gt){O.bindFramebuffer(S.FRAMEBUFFER,Gt);try{let Xt=I.texture,te=Xt.format,se=Xt.type;if(!nt.textureFormatReadable(te)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not in RGBA or implementation defined format.");return}if(!nt.textureTypeReadable(se)){console.error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not in UnsignedByteType or implementation defined type.");return}J>=0&&J<=I.width-lt&&ft>=0&&ft<=I.height-st&&S.readPixels(J,ft,lt,st,fe.convert(te),fe.convert(se),yt)}finally{let Xt=P!==null?ct.get(P).__webglFramebuffer:null;O.bindFramebuffer(S.FRAMEBUFFER,Xt)}}},this.readRenderTargetPixelsAsync=async function(I,J,ft,lt,st,yt,Lt){if(!(I&&I.isWebGLRenderTarget))throw new Error("THREE.WebGLRenderer.readRenderTargetPixels: renderTarget is not THREE.WebGLRenderTarget.");let Gt=ct.get(I).__webglFramebuffer;if(I.isWebGLCubeRenderTarget&&Lt!==void 0&&(Gt=Gt[Lt]),Gt){let Xt=I.texture,te=Xt.format,se=Xt.type;if(!nt.textureFormatReadable(te))throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: renderTarget is not in RGBA or implementation defined format.");if(!nt.textureTypeReadable(se))throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: renderTarget is not in UnsignedByteType or implementation defined type.");if(J>=0&&J<=I.width-lt&&ft>=0&&ft<=I.height-st){O.bindFramebuffer(S.FRAMEBUFFER,Gt);let Jt=S.createBuffer();S.bindBuffer(S.PIXEL_PACK_BUFFER,Jt),S.bufferData(S.PIXEL_PACK_BUFFER,yt.byteLength,S.STREAM_READ),S.readPixels(J,ft,lt,st,fe.convert(te),fe.convert(se),0);let ne=P!==null?ct.get(P).__webglFramebuffer:null;O.bindFramebuffer(S.FRAMEBUFFER,ne);let Te=S.fenceSync(S.SYNC_GPU_COMMANDS_COMPLETE,0);return S.flush(),await Xd(S,Te,4),S.bindBuffer(S.PIXEL_PACK_BUFFER,Jt),S.getBufferSubData(S.PIXEL_PACK_BUFFER,0,yt),S.deleteBuffer(Jt),S.deleteSync(Te),yt}else throw new Error("THREE.WebGLRenderer.readRenderTargetPixelsAsync: requested read bounds are out of range.")}},this.copyFramebufferToTexture=function(I,J=null,ft=0){I.isTexture!==!0&&(sr("WebGLRenderer: copyFramebufferToTexture function signature has changed."),J=arguments[0]||null,I=arguments[1]);let lt=Math.pow(2,-ft),st=Math.floor(I.image.width*lt),yt=Math.floor(I.image.height*lt),Lt=J!==null?J.x:0,Gt=J!==null?J.y:0;C.setTexture2D(I,0),S.copyTexSubImage2D(S.TEXTURE_2D,ft,0,0,Lt,Gt,st,yt),O.unbindTexture()};let na=S.createFramebuffer(),th=S.createFramebuffer();this.copyTextureToTexture=function(I,J,ft=null,lt=null,st=0,yt=null){I.isTexture!==!0&&(sr("WebGLRenderer: copyTextureToTexture function signature has changed."),lt=arguments[0]||null,I=arguments[1],J=arguments[2],yt=arguments[3]||0,ft=null),yt===null&&(st!==0?(sr("WebGLRenderer: copyTextureToTexture function signature has changed to support src and dst mipmap levels."),yt=st,st=0):yt=0);let Lt,Gt,Xt,te,se,Jt,ne,Te,$e,Qe=I.isCompressedTexture?I.mipmaps[yt]:I.image;if(ft!==null)Lt=ft.max.x-ft.min.x,Gt=ft.max.y-ft.min.y,Xt=ft.isBox3?ft.max.z-ft.min.z:1,te=ft.min.x,se=ft.min.y,Jt=ft.isBox3?ft.min.z:0;else{let qn=Math.pow(2,-st);Lt=Math.floor(Qe.width*qn),Gt=Math.floor(Qe.height*qn),I.isDataArrayTexture?Xt=Qe.depth:I.isData3DTexture?Xt=Math.floor(Qe.depth*qn):Xt=1,te=0,se=0,Jt=0}lt!==null?(ne=lt.x,Te=lt.y,$e=lt.z):(ne=0,Te=0,$e=0);let be=fe.convert(J.format),jt=fe.convert(J.type),Kt;J.isData3DTexture?(C.setTexture3D(J,0),Kt=S.TEXTURE_3D):J.isDataArrayTexture||J.isCompressedArrayTexture?(C.setTexture2DArray(J,0),Kt=S.TEXTURE_2D_ARRAY):(C.setTexture2D(J,0),Kt=S.TEXTURE_2D),S.pixelStorei(S.UNPACK_FLIP_Y_WEBGL,J.flipY),S.pixelStorei(S.UNPACK_PREMULTIPLY_ALPHA_WEBGL,J.premultiplyAlpha),S.pixelStorei(S.UNPACK_ALIGNMENT,J.unpackAlignment);let Ce=S.getParameter(S.UNPACK_ROW_LENGTH),Ie=S.getParameter(S.UNPACK_IMAGE_HEIGHT),Bs=S.getParameter(S.UNPACK_SKIP_PIXELS),je=S.getParameter(S.UNPACK_SKIP_ROWS),Xi=S.getParameter(S.UNPACK_SKIP_IMAGES);S.pixelStorei(S.UNPACK_ROW_LENGTH,Qe.width),S.pixelStorei(S.UNPACK_IMAGE_HEIGHT,Qe.height),S.pixelStorei(S.UNPACK_SKIP_PIXELS,te),S.pixelStorei(S.UNPACK_SKIP_ROWS,se),S.pixelStorei(S.UNPACK_SKIP_IMAGES,Jt);let Fe=I.isDataArrayTexture||I.isData3DTexture,Ke=J.isDataArrayTexture||J.isData3DTexture;if(I.isDepthTexture){let qn=ct.get(I),Rn=ct.get(J),Un=ct.get(qn.__renderTarget),si=ct.get(Rn.__renderTarget);O.bindFramebuffer(S.READ_FRAMEBUFFER,Un.__webglFramebuffer),O.bindFramebuffer(S.DRAW_FRAMEBUFFER,si.__webglFramebuffer);for(let qi=0;qi<Xt;qi++)Fe&&(S.framebufferTextureLayer(S.READ_FRAMEBUFFER,S.COLOR_ATTACHMENT0,ct.get(I).__webglTexture,st,Jt+qi),S.framebufferTextureLayer(S.DRAW_FRAMEBUFFER,S.COLOR_ATTACHMENT0,ct.get(J).__webglTexture,yt,$e+qi)),S.blitFramebuffer(te,se,Lt,Gt,ne,Te,Lt,Gt,S.DEPTH_BUFFER_BIT,S.NEAREST);O.bindFramebuffer(S.READ_FRAMEBUFFER,null),O.bindFramebuffer(S.DRAW_FRAMEBUFFER,null)}else if(st!==0||I.isRenderTargetTexture||ct.has(I)){let qn=ct.get(I),Rn=ct.get(J);O.bindFramebuffer(S.READ_FRAMEBUFFER,na),O.bindFramebuffer(S.DRAW_FRAMEBUFFER,th);for(let Un=0;Un<Xt;Un++)Fe?S.framebufferTextureLayer(S.READ_FRAMEBUFFER,S.COLOR_ATTACHMENT0,qn.__webglTexture,st,Jt+Un):S.framebufferTexture2D(S.READ_FRAMEBUFFER,S.COLOR_ATTACHMENT0,S.TEXTURE_2D,qn.__webglTexture,st),Ke?S.framebufferTextureLayer(S.DRAW_FRAMEBUFFER,S.COLOR_ATTACHMENT0,Rn.__webglTexture,yt,$e+Un):S.framebufferTexture2D(S.DRAW_FRAMEBUFFER,S.COLOR_ATTACHMENT0,S.TEXTURE_2D,Rn.__webglTexture,yt),st!==0?S.blitFramebuffer(te,se,Lt,Gt,ne,Te,Lt,Gt,S.COLOR_BUFFER_BIT,S.NEAREST):Ke?S.copyTexSubImage3D(Kt,yt,ne,Te,$e+Un,te,se,Lt,Gt):S.copyTexSubImage2D(Kt,yt,ne,Te,te,se,Lt,Gt);O.bindFramebuffer(S.READ_FRAMEBUFFER,null),O.bindFramebuffer(S.DRAW_FRAMEBUFFER,null)}else Ke?I.isDataTexture||I.isData3DTexture?S.texSubImage3D(Kt,yt,ne,Te,$e,Lt,Gt,Xt,be,jt,Qe.data):J.isCompressedArrayTexture?S.compressedTexSubImage3D(Kt,yt,ne,Te,$e,Lt,Gt,Xt,be,Qe.data):S.texSubImage3D(Kt,yt,ne,Te,$e,Lt,Gt,Xt,be,jt,Qe):I.isDataTexture?S.texSubImage2D(S.TEXTURE_2D,yt,ne,Te,Lt,Gt,be,jt,Qe.data):I.isCompressedTexture?S.compressedTexSubImage2D(S.TEXTURE_2D,yt,ne,Te,Qe.width,Qe.height,be,Qe.data):S.texSubImage2D(S.TEXTURE_2D,yt,ne,Te,Lt,Gt,be,jt,Qe);S.pixelStorei(S.UNPACK_ROW_LENGTH,Ce),S.pixelStorei(S.UNPACK_IMAGE_HEIGHT,Ie),S.pixelStorei(S.UNPACK_SKIP_PIXELS,Bs),S.pixelStorei(S.UNPACK_SKIP_ROWS,je),S.pixelStorei(S.UNPACK_SKIP_IMAGES,Xi),yt===0&&J.generateMipmaps&&S.generateMipmap(Kt),O.unbindTexture()},this.copyTextureToTexture3D=function(I,J,ft=null,lt=null,st=0){return I.isTexture!==!0&&(sr("WebGLRenderer: copyTextureToTexture3D function signature has changed."),ft=arguments[0]||null,lt=arguments[1]||null,I=arguments[2],J=arguments[3],st=arguments[4]||0),sr('WebGLRenderer: copyTextureToTexture3D function has been deprecated. Use "copyTextureToTexture" instead.'),this.copyTextureToTexture(I,J,ft,lt,st)},this.initRenderTarget=function(I){ct.get(I).__webglFramebuffer===void 0&&C.setupRenderTarget(I)},this.initTexture=function(I){I.isCubeTexture?C.setTextureCube(I,0):I.isData3DTexture?C.setTexture3D(I,0):I.isDataArrayTexture||I.isCompressedArrayTexture?C.setTexture2DArray(I,0):C.setTexture2D(I,0),O.unbindTexture()},this.resetState=function(){T=0,w=0,P=null,O.reset(),Ue.reset()},typeof __THREE_DEVTOOLS__<"u"&&__THREE_DEVTOOLS__.dispatchEvent(new CustomEvent("observe",{detail:this}))}get coordinateSystem(){return ji}get outputColorSpace(){return this._outputColorSpace}set outputColorSpace(t){this._outputColorSpace=t;let e=this.getContext();e.drawingBufferColorspace=Ae._getDrawingBufferColorSpace(t),e.unpackColorSpace=Ae._getUnpackColorSpace()}};var Cp="1.3.32";function Np(i,t,e){return Math.max(i,Math.min(t,e))}function D_(i,t,e){return(1-e)*i+e*t}function N_(i,t,e,n){return D_(i,t,1-Math.exp(-e*n))}function Ip(i,t){return(i%t+t)%t}var U_=.05,F_=class{isRunning=!1;value=0;from=0;to=0;currentTime=0;lerp;duration;easing;onUpdate;advance(i){if(!this.isRunning)return;let t=!1;if(this.duration&&this.easing){this.currentTime+=i;let e=Np(0,this.currentTime/this.duration,1);t=e>=1;let n=t?1:this.easing(e);this.value=this.from+(this.to-this.from)*n}else this.lerp?(this.value=N_(this.value,this.to,this.lerp*60,i),Math.abs(this.to-this.value)<U_&&(this.value=this.to,t=!0)):(this.value=this.to,t=!0);t&&this.stop(),this.onUpdate?.(this.value,t)}stop(){this.isRunning=!1}fromTo(i,t,{lerp:e,duration:n,easing:s,onStart:r,onUpdate:o}){this.from=this.value=i,this.to=t,this.lerp=e,this.duration=n,this.easing=s,this.currentTime=0,this.isRunning=!0,r?.(),this.onUpdate=o}};function O_(i,t){let e;return function(...n){clearTimeout(e),e=setTimeout(()=>{e=void 0,i.apply(this,n)},t)}}var B_=class{wrapper;content;width=0;height=0;scrollHeight=0;scrollWidth=0;debouncedResize;wrapperResizeObserver;contentResizeObserver;constructor(i,t,{autoResize:e=!0,debounce:n=250}={}){this.wrapper=i,this.content=t,e&&(this.debouncedResize=O_(this.resize,n),this.wrapper instanceof Window?window.addEventListener("resize",this.debouncedResize):(this.wrapperResizeObserver=new ResizeObserver(this.debouncedResize),this.wrapperResizeObserver.observe(this.wrapper)),this.contentResizeObserver=new ResizeObserver(this.debouncedResize),this.contentResizeObserver.observe(this.content)),this.resize()}destroy(){this.wrapperResizeObserver?.disconnect(),this.contentResizeObserver?.disconnect(),this.wrapper===window&&this.debouncedResize&&window.removeEventListener("resize",this.debouncedResize)}resize=()=>{this.onWrapperResize(),this.onContentResize()};onWrapperResize=()=>{this.wrapper instanceof Window?(this.width=window.innerWidth,this.height=window.innerHeight):(this.width=this.wrapper.clientWidth,this.height=this.wrapper.clientHeight)};onContentResize=()=>{this.wrapper instanceof Window?(this.scrollHeight=this.content.scrollHeight,this.scrollWidth=this.content.scrollWidth):(this.scrollHeight=this.wrapper.scrollHeight,this.scrollWidth=this.wrapper.scrollWidth)};get limit(){return{x:this.scrollWidth-this.width,y:this.scrollHeight-this.height}}},Up=class{events={};emit(i,...t){let e=this.events[i]||[];for(let n=0,s=e.length;n<s;n++)e[n]?.(...t)}on(i,t){return this.events[i]?this.events[i].push(t):this.events[i]=[t],()=>{this.events[i]=this.events[i]?.filter(e=>t!==e)}}off(i,t){this.events[i]=this.events[i]?.filter(e=>t!==e)}destroy(){this.events={}}},Pp=40,k_=.875,H_=new Set(["button","checkbox","image","reset","submit"]);function z_(i,t){return i instanceof HTMLElement?i.matches("button, summary")||i instanceof HTMLInputElement&&H_.has(i.type)?t===" ":i.isContentEditable||i.matches("input, textarea, select, video, audio, embed, object")||i.localName.includes("-")&&!i.shadowRoot:!1}function V_({key:i,shiftKey:t},e,n,s){if(t&&i!==" ")return;let r=e*k_;if(i==="ArrowUp")return{deltaX:0,deltaY:-40};if(i==="ArrowDown")return{deltaX:0,deltaY:Pp};if(i==="ArrowLeft")return{deltaX:-40,deltaY:0};if(i==="ArrowRight")return{deltaX:Pp,deltaY:0};if(i==="PageUp")return{deltaX:0,deltaY:-r};if(i==="PageDown")return{deltaX:0,deltaY:r};if(i===" ")return{deltaX:0,deltaY:t?-r:r};if(i==="Home")return{deltaX:0,deltaY:-n};if(i==="End")return{deltaX:0,deltaY:s-n}}var Q_=100/6,rr={passive:!1};function Lp(i,t){return i===1?Q_:i===2?t:1}var G_=class{element;options;touchStart={x:0,y:0};lastDelta={x:0,y:0};window={width:0,height:0};emitter=new Up;constructor(i,t={wheelMultiplier:1,touchMultiplier:1}){this.element=i,this.options=t,window.addEventListener("resize",this.onWindowResize),this.onWindowResize(),this.element.addEventListener("wheel",this.onWheel,rr),this.element.addEventListener("touchstart",this.onTouchStart,rr),this.element.addEventListener("touchmove",this.onTouchMove,rr),this.element.addEventListener("touchend",this.onTouchEnd,rr)}on(i,t){return this.emitter.on(i,t)}destroy(){this.emitter.destroy(),window.removeEventListener("resize",this.onWindowResize),this.element.removeEventListener("wheel",this.onWheel,rr),this.element.removeEventListener("touchstart",this.onTouchStart,rr),this.element.removeEventListener("touchmove",this.onTouchMove,rr),this.element.removeEventListener("touchend",this.onTouchEnd,rr)}onTouchStart=i=>{let{clientX:t,clientY:e}=i.targetTouches?i.targetTouches[0]:i;this.touchStart.x=t,this.touchStart.y=e,this.lastDelta={x:0,y:0},this.emitter.emit("scroll",{deltaX:0,deltaY:0,event:i})};onTouchMove=i=>{let{clientX:t,clientY:e}=i.targetTouches?i.targetTouches[0]:i,n=-(t-this.touchStart.x)*this.options.touchMultiplier,s=-(e-this.touchStart.y)*this.options.touchMultiplier;this.touchStart.x=t,this.touchStart.y=e,this.lastDelta={x:n,y:s},this.emitter.emit("scroll",{deltaX:n,deltaY:s,event:i})};onTouchEnd=i=>{this.emitter.emit("scroll",{deltaX:this.lastDelta.x,deltaY:this.lastDelta.y,event:i})};onWheel=i=>{let{deltaMode:t}=i,{deltaX:e,deltaY:n}=i,s=Lp(t,this.window.width),r=Lp(t,this.window.height);e*=s,n*=r,e*=this.options.wheelMultiplier,n*=this.options.wheelMultiplier,this.emitter.emit("scroll",{deltaX:e,deltaY:n,event:i})};onWindowResize=()=>{this.window={width:window.innerWidth,height:window.innerHeight}}},Dp=i=>Math.min(1,1.001-2**(-10*i)),rl=new WeakMap,Fp=class Op{_isScrolling=!1;_isStopped=!1;_isLocked=!1;_isManuallyLocked=!1;_preventNextNativeScrollEvent=!1;_resetVelocityTimeout=null;_rafId=null;_isDraggingSelection=!1;_pressedNode=null;nestedInstances=new Set;_nestedSweepFrame=0;_adopter=null;reducedMotionMediaQuery=window.matchMedia("(prefers-reduced-motion: reduce)");isTouching;isIos;time=0;userData={};lastVelocity=0;velocity=0;direction=0;options;targetScroll;animatedScroll;animate=new F_;emitter=new Up;dimensions;virtualScroll;static get(t){return rl.get(t)}constructor({wrapper:t=window,content:e=document.documentElement,eventsTarget:n=t,smoothWheel:s=!0,syncTouch:r=!1,syncTouchLerp:o=.075,touchInertiaExponent:a=1.7,duration:l,easing:c,lerp:h=.1,infinite:u=!1,orientation:f="vertical",gestureOrientation:p=f==="horizontal"?"both":"vertical",touchMultiplier:g=1,wheelMultiplier:_=1,autoResize:m=!0,prevent:d,virtualScroll:A,overscroll:v=!0,autoRaf:M=!1,anchors:R=!1,autoToggle:T=!1,allowNestedScroll:w=!1,__experimental__naiveDimensions:P=!1,naiveDimensions:y=P,stopInertiaOnNavigate:x=!1,respectReducedMotion:N=!0,smoothKeyboard:z=!1}={}){window.lenisVersion=Cp,window.lenis||(window.lenis={}),window.lenis.version=Cp,f==="horizontal"&&(window.lenis.horizontal=!0),r===!0&&(window.lenis.touch=!0),this.isIos=/(iPad|iPhone|iPod)/g.test(navigator.userAgent),(!t||t===document.documentElement)&&(t=window),typeof l=="number"&&typeof c!="function"?c=Dp:typeof c=="function"&&typeof l!="number"&&(l=1),this.options={wrapper:t,content:e,eventsTarget:n,smoothWheel:s,syncTouch:r,syncTouchLerp:o,touchInertiaExponent:a,duration:l,easing:c,lerp:h,infinite:u,gestureOrientation:p,orientation:f,touchMultiplier:g,wheelMultiplier:_,autoResize:m,prevent:d,virtualScroll:A,overscroll:v,autoRaf:M,anchors:R,autoToggle:T,allowNestedScroll:w,naiveDimensions:y,stopInertiaOnNavigate:x,respectReducedMotion:N,smoothKeyboard:z},this.dimensions=new B_(t,e,{autoResize:m}),this.updateClassName(),this.targetScroll=this.animatedScroll=this.actualScroll,this.options.wrapper.addEventListener("scroll",this.onNativeScroll),this.options.wrapper.addEventListener("scrollend",this.onScrollEnd,{capture:!0}),(this.options.anchors||this.options.stopInertiaOnNavigate)&&this.options.wrapper.addEventListener("click",this.onClick),this.options.wrapper.addEventListener("pointerdown",this.onPointerDown),this.virtualScroll=new G_(n,{touchMultiplier:g,wheelMultiplier:_}),this.virtualScroll.on("scroll",this.onVirtualScroll),this.options.smoothKeyboard&&(window.addEventListener("keydown",this.onKeyDown),window.addEventListener("keydown",this.onKeyDownCapture,{capture:!0}),window.addEventListener("pointerdown",this.onPress,{capture:!0})),this.options.autoToggle&&(this.checkOverflow(),this.rootElement.addEventListener("transitionend",this.onTransitionEnd)),rl.set(this.rootElement,this)}destroy(){for(let t of this.nestedInstances)t.destroy();this.nestedInstances.clear(),rl.get(this.rootElement)===this&&rl.delete(this.rootElement),this.emitter.destroy(),this._resetVelocityTimeout!==null&&(clearTimeout(this._resetVelocityTimeout),this._resetVelocityTimeout=null),this.options.wrapper.removeEventListener("scroll",this.onNativeScroll),this.options.wrapper.removeEventListener("scrollend",this.onScrollEnd,{capture:!0}),this.options.wrapper.removeEventListener("pointerdown",this.onPointerDown),(this.options.anchors||this.options.stopInertiaOnNavigate)&&this.options.wrapper.removeEventListener("click",this.onClick),this.options.smoothKeyboard&&(window.removeEventListener("keydown",this.onKeyDown),window.removeEventListener("keydown",this.onKeyDownCapture,{capture:!0}),window.removeEventListener("pointerdown",this.onPress,{capture:!0})),this.options.autoToggle&&this.rootElement.removeEventListener("transitionend",this.onTransitionEnd),this.virtualScroll.destroy(),this.dimensions.destroy(),this.cleanUpClassName(),this._rafId&&cancelAnimationFrame(this._rafId)}on(t,e){return this.emitter.on(t,e)}off(t,e){return this.emitter.off(t,e)}onScrollEnd=t=>{t instanceof CustomEvent||(this.isScrolling==="smooth"||this.isScrolling===!1)&&t.stopPropagation()};dispatchScrollendEvent=()=>{this.options.wrapper.dispatchEvent(new CustomEvent("scrollend",{bubbles:this.options.wrapper===window,detail:{lenisScrollEnd:!0}}))};get overflow(){let t=this.isHorizontal?"overflow-x":"overflow-y";return getComputedStyle(this.rootElement)[t]}checkOverflow(){["hidden","clip"].includes(this.overflow)?this.internalStop():this.internalStart()}onTransitionEnd=t=>{t.propertyName?.includes("overflow")&&t.target===this.rootElement&&this.checkOverflow()};setScroll(t){this.isHorizontal?this.options.wrapper.scrollTo({left:t,behavior:"instant"}):this.options.wrapper.scrollTo({top:t,behavior:"instant"})}onClick=t=>{let e=t.composedPath().flatMap(s=>{if(!(s instanceof HTMLAnchorElement&&s.href))return[];try{return[new URL(s.href)]}catch{return[]}}),n=new URL(window.location.href);if(this.options.anchors){let s=e.find(r=>n.host===r.host&&n.pathname===r.pathname&&r.hash);if(s){let r=typeof this.options.anchors=="object"&&this.options.anchors?this.options.anchors:void 0,{hash:o}=s,a=document.getElementById(o.slice(1))?o:o.replace(/(?:%[\da-f]{2})+/gi,l=>{try{return decodeURIComponent(l)}catch{return l}});this.scrollTo(a,r);return}}if(this.options.stopInertiaOnNavigate&&e.some(s=>n.host===s.host&&n.pathname!==s.pathname)){this.internalReset();return}};onPointerDown=t=>{t.button===1&&this.internalReset()};onPress=t=>{t.target instanceof Node&&(this._pressedNode=new WeakRef(t.target))};onKeyDownCapture=()=>{window.removeEventListener("keydown",this.onKeyDown),window.addEventListener("keydown",this.onKeyDown)};onKeyDown=t=>{if(t.defaultPrevented||t.isComposing||t.ctrlKey||t.altKey||t.metaKey)return;let e=t.composedPath();if(z_(e[0],t.key))return;let n=this._pressedNode?.deref();if(e[0]===document.body&&n?.isConnected){e=[];for(let r=n;r;r=r.parentNode??r.host??null)e.push(r)}if(!e.includes(this.rootElement)||this.prefersReducedMotion)return;let s=V_(t,this.isHorizontal?this.dimensions.width:this.dimensions.height,this.options.infinite?Ip(this.targetScroll,this.limit):this.targetScroll,this.limit);s&&this.onVirtualScroll({...s,event:t},e)};isTouchOnSelectionHandle(t){let e=window.getSelection();if(!e||e.isCollapsed||e.rangeCount===0)return!1;let n=t.targetTouches[0]??t.changedTouches[0];if(!n)return!1;let s=e.getRangeAt(0).getClientRects();if(s.length===0)return!1;let r=s[0],o=s[s.length-1],a=40,l=Math.hypot(n.clientX-r.left,n.clientY-r.top)<=a,c=Math.hypot(n.clientX-o.right,n.clientY-o.bottom)<=a;return l||c}onVirtualScroll=(t,e=t.event.composedPath())=>{if(typeof this.options.virtualScroll=="function"&&this.options.virtualScroll(t)===!1)return;let{deltaX:n,deltaY:s,event:r}=t;if(this.emitter.emit("virtual-scroll",{deltaX:n,deltaY:s,event:r}),r.ctrlKey||r.lenisStopPropagation)return;let o=r.type.includes("touch"),a=r.type.includes("wheel"),l=r.type==="keydown";if(o&&this.isIos&&(r.type==="touchstart"&&(this._isDraggingSelection=this.isTouchOnSelectionHandle(r)),this._isDraggingSelection)){r.type==="touchend"&&(this._isDraggingSelection=!1);return}this.isTouching=r.type==="touchstart"||r.type==="touchmove";let c=n===0&&s===0;if(this.options.syncTouch&&o&&r.type==="touchstart"&&c&&!this.isStopped&&!this.isLocked){this.internalReset();return}let h=this.options.gestureOrientation==="vertical"&&s===0||this.options.gestureOrientation==="horizontal"&&n===0,u=this.options.allowNestedScroll==="smooth";if(c||h&&!u)return;let f=Math.abs(n)>=Math.abs(s)?"horizontal":"vertical";if(this._adopter&&f!==(this.isHorizontal?"horizontal":"vertical"))return;let p=e.slice(0,e.indexOf(this.rootElement)),g=this.options.prevent,_=T=>typeof g=="function"&&g?.(T)||T.hasAttribute?.("data-lenis-prevent")||f==="vertical"&&T.hasAttribute?.("data-lenis-prevent-vertical")||f==="horizontal"&&T.hasAttribute?.("data-lenis-prevent-horizontal")||o&&T.hasAttribute?.("data-lenis-prevent-touch")||a&&T.hasAttribute?.("data-lenis-prevent-wheel")||l&&T.hasAttribute?.("data-lenis-prevent-keyboard"),m=p.find(T=>T instanceof HTMLElement&&(_(T)||(this.options.allowNestedScroll||l)&&this.hasNestedScroll(T,{deltaX:n,deltaY:s})));if(m){u&&(a&&this.options.smoothWheel||o&&this.options.syncTouch)&&!p.slice(p.indexOf(m)).some(T=>T instanceof HTMLElement&&_(T))&&this.isNestedAdoptable(m)&&this.adoptNestedScroller(m,t);return}if(h)return;let d=this.options.syncTouch&&o||this.options.smoothWheel&&a||l,A=!d&&r.type==="touchmove"&&!r.cancelable;if(this.isStopped||this.isLocked&&!A){r.cancelable&&r.preventDefault();return}if(!d){this.isScrolling="native",this.isLocked=!1,this.animate.stop(),this.settleNativeScrollLater(),r.lenisStopPropagation=!0;return}let v=s;this.options.gestureOrientation==="both"?v=Math.abs(s)>Math.abs(n)?s:n:this.options.gestureOrientation==="horizontal"&&(v=n),(!this.options.overscroll||this.options.infinite||this.options.wrapper!==window&&this.limit>0&&(this.animatedScroll>0&&this.animatedScroll<this.limit||this.animatedScroll===0&&(this._adopter?v:s)>0||this.animatedScroll===this.limit&&(this._adopter?v:s)<0))&&(r.lenisStopPropagation=!0),r.cancelable&&r.preventDefault();let M=o&&this.options.syncTouch,R=o&&r.type==="touchend";R&&(v=Math.sign(v)*Math.abs(this.velocity)**this.options.touchInertiaExponent),this.scrollTo(this.targetScroll+v,{programmatic:!1,...M?{lerp:R?this.options.syncTouchLerp:1}:{lerp:this.options.lerp,duration:this.options.duration,easing:this.options.easing}})};resize(){this.sweepNestedInstances(),this.dimensions.resize(),this.animatedScroll=this.targetScroll=this.actualScroll,this.emit()}emit(){this.emitter.emit("scroll",this)}onNativeScroll=()=>{if(this._resetVelocityTimeout!==null&&(clearTimeout(this._resetVelocityTimeout),this._resetVelocityTimeout=null),this._preventNextNativeScrollEvent){this._preventNextNativeScrollEvent=!1;return}if(this.isScrolling===!1||this.isScrolling==="native"){let t=this.animatedScroll;this.animatedScroll=this.targetScroll=this.actualScroll,this.lastVelocity=this.velocity,this.velocity=this.animatedScroll-t,this.direction=Math.sign(this.animatedScroll-t),this.isStopped||(this.isScrolling="native"),this.emit(),this.settleNativeScrollLater()}};settleNativeScrollLater(){this._resetVelocityTimeout!==null&&clearTimeout(this._resetVelocityTimeout),this._resetVelocityTimeout=setTimeout(()=>{this._resetVelocityTimeout=null,this.isScrolling!=="smooth"&&(this.isScrolling===!1&&this.velocity===0||(this.lastVelocity=this.velocity,this.velocity=0,this.isScrolling=!1,this.emit()))},400)}internalReset(){this.isLocked=!1,this.isScrolling=!1,this.animatedScroll=this.targetScroll=this.actualScroll,this.lastVelocity=this.velocity=0,this.animate.stop()}reset(){this.internalReset(),this.emit()}start(){if(this.isStopped){if(this.options.autoToggle){this.rootElement.style.removeProperty("overflow");return}this.internalStart()}}internalStart(){this.isStopped&&(this.internalReset(),this.isStopped=!1,this.emit())}stop(){if(!this.isStopped){if(this.options.autoToggle){this.rootElement.style.setProperty("overflow","clip");return}this.internalStop()}}internalStop(){this.isStopped||(this.internalReset(),this.isStopped=!0,this.emit())}lock(){this._isManuallyLocked=!0,this.updateClassName()}unlock(){this._isManuallyLocked=!1,this._isLocked=!1,this.updateClassName()}raf=t=>{let e=this.time||t;if(this.time=t,this.animate.advance((t-e)*.001),this.nestedInstances.size>0){for(let n of this.nestedInstances)n.time=e,n.raf(t);++this._nestedSweepFrame>=60&&(this._nestedSweepFrame=0,this.sweepNestedInstances())}this.options.autoRaf&&(this._rafId=this.isAnimating?requestAnimationFrame(this.raf):null)};get isAnimating(){if(this.animate.isRunning)return!0;for(let t of this.nestedInstances)if(t.isAnimating)return!0;return!1}startRaf(){if(this._adopter)return this._adopter.startRaf();!this.options.autoRaf||this._rafId!==null||(this._rafId=requestAnimationFrame(t=>{this.time=t-1e3/60,this.raf(t)}))}scrollTo(t,{offset:e=0,immediate:n=!1,lock:s=!1,programmatic:r=!0,lerp:o=r?this.options.lerp:void 0,duration:a=r?this.options.duration:void 0,easing:l=r?this.options.easing:void 0,onStart:c,onComplete:h,force:u=!1,userData:f}={}){if(this.prefersReducedMotion&&(r?n=!0:(o=1,a=void 0,l=void 0)),(this.isStopped||this._isLocked)&&!u)return;let p=t,g=e;if(typeof p=="string"&&["top","left","start","#"].includes(p))p=0;else if(typeof p=="string"&&["bottom","right","end"].includes(p))p=this.limit;else{let _=null;if(typeof p=="string"?(_=p.startsWith("#")?document.getElementById(p.slice(1)):document.querySelector(p),_||(p==="#top"?p=0:console.warn("Lenis: Target not found",p))):p instanceof Element&&(_=p),_){if(this.options.wrapper!==window){let R=this.rootElement.getBoundingClientRect();g-=this.isHorizontal?R.left:R.top}let m=_.getBoundingClientRect(),d=getComputedStyle(_),A=this.isHorizontal?Number.parseFloat(d.scrollMarginLeft):Number.parseFloat(d.scrollMarginTop),v=getComputedStyle(this.rootElement),M=this.isHorizontal?Number.parseFloat(v.scrollPaddingLeft):Number.parseFloat(v.scrollPaddingTop);p=(this.isHorizontal?m.left:m.top)+this.animatedScroll-(Number.isNaN(A)?0:A)-(Number.isNaN(M)?0:M)}}if(typeof p=="number"){if(p+=g,this.options.infinite){if(r){this.targetScroll=this.animatedScroll=this.scroll;let _=p-this.animatedScroll;_>this.limit/2?p-=this.limit:_<-this.limit/2&&(p+=this.limit)}}else p=Np(0,p,this.limit);if(p===this.targetScroll){c?.(this),h?.(this);return}if(this.userData=f??{},n){this.animatedScroll=this.targetScroll=p,this.setScroll(this.scroll),this.internalReset(),this.preventNextNativeScrollEvent(),this.emit(),h?.(this),this.userData={},requestAnimationFrame(()=>{this.dispatchScrollendEvent()});return}r||(this.targetScroll=p),typeof a=="number"&&typeof l!="function"?l=Dp:typeof l=="function"&&typeof a!="number"&&(a=1),this.animate.fromTo(this.animatedScroll,p,{duration:a,easing:l,lerp:o,onStart:()=>{s&&(this.isLocked=!0),this.isScrolling="smooth",c?.(this)},onUpdate:(_,m)=>{this.isScrolling="smooth",this.lastVelocity=this.velocity,this.velocity=_-this.animatedScroll,this.direction=Math.sign(this.velocity),this.animatedScroll=_,this.setScroll(this.scroll),r&&(this.targetScroll=_),m||this.emit(),m&&(this.internalReset(),this.emit(),h?.(this),this.userData={},requestAnimationFrame(()=>{this.dispatchScrollendEvent()}),this.preventNextNativeScrollEvent())}}),this.startRaf()}}preventNextNativeScrollEvent(){this._preventNextNativeScrollEvent=!0,requestAnimationFrame(()=>{this._preventNextNativeScrollEvent=!1})}sweepNestedInstances(){for(let t of this.nestedInstances)t.rootElement.isConnected||(this.nestedInstances.delete(t),t.destroy())}isNestedAdoptable(t){return!(rl.has(t)||t instanceof HTMLInputElement||t instanceof HTMLTextAreaElement||t instanceof HTMLSelectElement||t.isContentEditable)}adoptNestedScroller(t,e){let n=getComputedStyle(t),s=["auto","overlay","scroll"].includes(n.overflowX)&&t.scrollWidth>t.clientWidth,r=["auto","overlay","scroll"].includes(n.overflowY)&&t.scrollHeight>t.clientHeight,o=s&&!r?"horizontal":"vertical",a=window.lenis?.horizontal,l=new Op({wrapper:t,content:t.firstElementChild??t,eventsTarget:t,orientation:o,gestureOrientation:o,smoothWheel:this.options.smoothWheel,syncTouch:this.options.syncTouch,syncTouchLerp:this.options.syncTouchLerp,touchInertiaExponent:this.options.touchInertiaExponent,duration:this.options.duration,easing:this.options.easing,lerp:this.options.lerp,touchMultiplier:this.options.touchMultiplier,wheelMultiplier:this.options.wheelMultiplier,autoResize:this.options.autoResize,prevent:this.options.prevent,overscroll:this.options.overscroll,allowNestedScroll:this.options.allowNestedScroll,naiveDimensions:this.options.naiveDimensions,respectReducedMotion:this.options.respectReducedMotion,smoothKeyboard:this.options.smoothKeyboard,infinite:!1,anchors:!1,autoToggle:!1,stopInertiaOnNavigate:!1,autoRaf:!1});l._adopter=this,window.lenis&&(window.lenis.horizontal=a),this.nestedInstances.add(l),e.event.type.includes("touch")&&(l.virtualScroll.touchStart.x=this.virtualScroll.touchStart.x,l.virtualScroll.touchStart.y=this.virtualScroll.touchStart.y,l.virtualScroll.lastDelta.x=this.virtualScroll.lastDelta.x,l.virtualScroll.lastDelta.y=this.virtualScroll.lastDelta.y),l.onVirtualScroll(e)}hasNestedScroll(t,{deltaX:e,deltaY:n}){let s=Date.now();t._lenis||(t._lenis={});let r=t._lenis,o,a,l,c,h,u,f,p,g,_;if(s-(r.time??0)>2e3){r.time=Date.now();let w=window.getComputedStyle(t);if(r.computedStyle=w,o=["auto","overlay","scroll"].includes(w.overflowX),a=["auto","overlay","scroll"].includes(w.overflowY),h=["auto"].includes(w.overscrollBehaviorX),u=["auto"].includes(w.overscrollBehaviorY),r.hasOverflowX=o,r.hasOverflowY=a,!(o||a))return!1;f=t.scrollWidth,p=t.scrollHeight,g=t.clientWidth,_=t.clientHeight,l=f>g,c=p>_,r.isScrollableX=l,r.isScrollableY=c,r.scrollWidth=f,r.scrollHeight=p,r.clientWidth=g,r.clientHeight=_,r.hasOverscrollBehaviorX=h,r.hasOverscrollBehaviorY=u}else l=r.isScrollableX,c=r.isScrollableY,o=r.hasOverflowX,a=r.hasOverflowY,f=r.scrollWidth,p=r.scrollHeight,g=r.clientWidth,_=r.clientHeight,h=r.hasOverscrollBehaviorX,u=r.hasOverscrollBehaviorY;if(!(o&&l||a&&c))return!1;let m=Math.abs(e)>=Math.abs(n)?"horizontal":"vertical",d,A,v,M,R,T;if(m==="horizontal")d=Math.round(t.scrollLeft),A=f-g,v=e,M=o,R=l,T=h;else if(m==="vertical")d=Math.round(t.scrollTop),A=p-_,v=n,M=a,R=c,T=u;else return!1;return!T&&(d>=A||d<=0)?!0:(v>0?d<A:d>0)&&M&&R}get rootElement(){return this.options.wrapper===window?document.documentElement:this.options.wrapper}get limit(){return this.options.naiveDimensions?this.isHorizontal?this.rootElement.scrollWidth-this.rootElement.clientWidth:this.rootElement.scrollHeight-this.rootElement.clientHeight:this.dimensions.limit[this.isHorizontal?"x":"y"]}get isHorizontal(){return this.options.orientation==="horizontal"}get actualScroll(){let t=this.options.wrapper;return this.isHorizontal?t.scrollX??t.scrollLeft:t.scrollY??t.scrollTop}get scroll(){return this.options.infinite?Ip(this.animatedScroll,this.limit):this.animatedScroll}get progress(){return this.limit===0?1:this.scroll/this.limit}get isScrolling(){return this._isScrolling}set isScrolling(t){this._isScrolling!==t&&(this._isScrolling=t,this.updateClassName())}get isStopped(){return this._isStopped}set isStopped(t){this._isStopped!==t&&(this._isStopped=t,this.updateClassName())}get isLocked(){return this._isLocked||this._isManuallyLocked}set isLocked(t){this._isLocked!==t&&(this._isLocked=t,this.updateClassName())}get isSmooth(){return this.isScrolling==="smooth"}get prefersReducedMotion(){return this.options.respectReducedMotion&&this.reducedMotionMediaQuery.matches}get className(){let t="lenis";return this.options.autoToggle&&(t+=" lenis-autoToggle"),this.isStopped&&(t+=" lenis-stopped"),this.isLocked&&(t+=" lenis-locked"),this.isScrolling&&(t+=" lenis-scrolling"),this.isScrolling==="smooth"&&(t+=" lenis-smooth"),t}updateClassName(){this.cleanUpClassName(),this.className.split(" ").forEach(t=>{this.rootElement.classList.add(t)})}cleanUpClassName(){for(let t of Array.from(this.rootElement.classList))(t==="lenis"||t.startsWith("lenis-"))&&this.rootElement.classList.remove(t)}};var ol=new Q;function wi(i,t,e,n,s,r){let o=2*Math.PI*s/4,a=Math.max(r-2*s,0),l=Math.PI/4;ol.copy(t),ol[n]=0,ol.normalize();let c=.5*o/(o+a),h=1-ol.angleTo(i)/l;return Math.sign(ol[e])===1?h*c:a/(o+a)+c+c*(1-h)}var Cs=class extends es{constructor(t=1,e=1,n=1,s=2,r=.1){if(s=s*2+1,r=Math.min(t/2,e/2,n/2,r),super(1,1,1,s,s,s),s===1)return;let o=this.toNonIndexed();this.index=null,this.attributes.position=o.attributes.position,this.attributes.normal=o.attributes.normal,this.attributes.uv=o.attributes.uv;let a=new Q,l=new Q,c=new Q(t,e,n).divideScalar(2).subScalar(r),h=this.attributes.position.array,u=this.attributes.normal.array,f=this.attributes.uv.array,p=h.length/6,g=new Q,_=.5/s;for(let m=0,d=0;m<h.length;m+=3,d+=2)switch(a.fromArray(h,m),l.copy(a),l.x-=Math.sign(l.x)*_,l.y-=Math.sign(l.y)*_,l.z-=Math.sign(l.z)*_,l.normalize(),h[m+0]=c.x*Math.sign(a.x)+l.x*r,h[m+1]=c.y*Math.sign(a.y)+l.y*r,h[m+2]=c.z*Math.sign(a.z)+l.z*r,u[m+0]=l.x,u[m+1]=l.y,u[m+2]=l.z,Math.floor(m/p)){case 0:g.set(1,0,0),f[d+0]=wi(g,l,"z","y",r,n),f[d+1]=1-wi(g,l,"y","z",r,e);break;case 1:g.set(-1,0,0),f[d+0]=1-wi(g,l,"z","y",r,n),f[d+1]=1-wi(g,l,"y","z",r,e);break;case 2:g.set(0,1,0),f[d+0]=1-wi(g,l,"x","z",r,t),f[d+1]=wi(g,l,"z","x",r,n);break;case 3:g.set(0,-1,0),f[d+0]=1-wi(g,l,"x","z",r,t),f[d+1]=1-wi(g,l,"z","x",r,n);break;case 4:g.set(0,0,1),f[d+0]=1-wi(g,l,"x","y",r,t),f[d+1]=1-wi(g,l,"y","x",r,e);break;case 5:g.set(0,0,-1),f[d+0]=wi(g,l,"x","y",r,t),f[d+1]=1-wi(g,l,"y","x",r,e);break}}};var W_=nn,al=class i extends Ur{constructor(t){super(t),this.defaultDPI=90,this.defaultUnit="px"}load(t,e,n,s){let r=this,o=new Xa(r.manager);o.setPath(r.path),o.setRequestHeader(r.requestHeader),o.setWithCredentials(r.withCredentials),o.load(t,function(a){try{e(r.parse(a))}catch(l){s?s(l):console.error(l),r.manager.itemError(t)}},n,s)}parse(t){let e=this;function n(k,B){if(k.nodeType!==1)return;let D=M(k),E=!1,at=null;switch(k.nodeName){case"svg":B=g(k,B);break;case"style":r(k);break;case"g":B=g(k,B);break;case"path":B=g(k,B),k.hasAttribute("d")&&(at=s(k));break;case"rect":B=g(k,B),at=l(k);break;case"polygon":B=g(k,B),at=c(k);break;case"polyline":B=g(k,B),at=h(k);break;case"circle":B=g(k,B),at=u(k);break;case"ellipse":B=g(k,B),at=f(k);break;case"line":B=g(k,B),at=p(k);break;case"defs":E=!0;break;case"use":B=g(k,B);let it=(k.getAttributeNS("http://www.w3.org/1999/xlink","href")||"").substring(1),W=k.viewportElement.getElementById(it);W?n(W,B):console.warn("SVGLoader: 'use node' references non-existent node id: "+it);break;default:}at&&(B.fill!==void 0&&B.fill!=="none"&&at.color.setStyle(B.fill,W_),T(at,Ct),z.push(at),at.userData={node:k,style:B});let tt=k.childNodes;for(let H=0;H<tt.length;H++){let it=tt[H];E&&it.nodeName!=="style"&&it.nodeName!=="defs"||n(it,B)}D&&($.pop(),$.length>0?Ct.copy($[$.length-1]):Ct.identity())}function s(k){let B=new Bi,D=new _t,E=new _t,at=new _t,tt=!0,H=!1,it=k.getAttribute("d");if(it===""||it==="none")return null;let W=it.match(/[a-df-z][^a-df-z]*/ig);for(let V=0,S=W.length;V<S;V++){let et=W[V],q=et.charAt(0),nt=et.slice(1).trim();tt===!0&&(H=!0,tt=!1);let O;switch(q){case"M":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=2)D.x=O[F+0],D.y=O[F+1],E.x=D.x,E.y=D.y,F===0?B.moveTo(D.x,D.y):B.lineTo(D.x,D.y),F===0&&at.copy(D);break;case"H":O=m(nt);for(let F=0,ct=O.length;F<ct;F++)D.x=O[F],E.x=D.x,E.y=D.y,B.lineTo(D.x,D.y),F===0&&H===!0&&at.copy(D);break;case"V":O=m(nt);for(let F=0,ct=O.length;F<ct;F++)D.y=O[F],E.x=D.x,E.y=D.y,B.lineTo(D.x,D.y),F===0&&H===!0&&at.copy(D);break;case"L":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=2)D.x=O[F+0],D.y=O[F+1],E.x=D.x,E.y=D.y,B.lineTo(D.x,D.y),F===0&&H===!0&&at.copy(D);break;case"C":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=6)B.bezierCurveTo(O[F+0],O[F+1],O[F+2],O[F+3],O[F+4],O[F+5]),E.x=O[F+2],E.y=O[F+3],D.x=O[F+4],D.y=O[F+5],F===0&&H===!0&&at.copy(D);break;case"S":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=4)B.bezierCurveTo(_(D.x,E.x),_(D.y,E.y),O[F+0],O[F+1],O[F+2],O[F+3]),E.x=O[F+0],E.y=O[F+1],D.x=O[F+2],D.y=O[F+3],F===0&&H===!0&&at.copy(D);break;case"Q":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=4)B.quadraticCurveTo(O[F+0],O[F+1],O[F+2],O[F+3]),E.x=O[F+0],E.y=O[F+1],D.x=O[F+2],D.y=O[F+3],F===0&&H===!0&&at.copy(D);break;case"T":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=2){let C=_(D.x,E.x),b=_(D.y,E.y);B.quadraticCurveTo(C,b,O[F+0],O[F+1]),E.x=C,E.y=b,D.x=O[F+0],D.y=O[F+1],F===0&&H===!0&&at.copy(D)}break;case"A":O=m(nt,[3,4],7);for(let F=0,ct=O.length;F<ct;F+=7){if(O[F+5]==D.x&&O[F+6]==D.y)continue;let C=D.clone();D.x=O[F+5],D.y=O[F+6],E.x=D.x,E.y=D.y,o(B,O[F],O[F+1],O[F+2],O[F+3],O[F+4],C,D),F===0&&H===!0&&at.copy(D)}break;case"m":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=2)D.x+=O[F+0],D.y+=O[F+1],E.x=D.x,E.y=D.y,F===0?B.moveTo(D.x,D.y):B.lineTo(D.x,D.y),F===0&&at.copy(D);break;case"h":O=m(nt);for(let F=0,ct=O.length;F<ct;F++)D.x+=O[F],E.x=D.x,E.y=D.y,B.lineTo(D.x,D.y),F===0&&H===!0&&at.copy(D);break;case"v":O=m(nt);for(let F=0,ct=O.length;F<ct;F++)D.y+=O[F],E.x=D.x,E.y=D.y,B.lineTo(D.x,D.y),F===0&&H===!0&&at.copy(D);break;case"l":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=2)D.x+=O[F+0],D.y+=O[F+1],E.x=D.x,E.y=D.y,B.lineTo(D.x,D.y),F===0&&H===!0&&at.copy(D);break;case"c":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=6)B.bezierCurveTo(D.x+O[F+0],D.y+O[F+1],D.x+O[F+2],D.y+O[F+3],D.x+O[F+4],D.y+O[F+5]),E.x=D.x+O[F+2],E.y=D.y+O[F+3],D.x+=O[F+4],D.y+=O[F+5],F===0&&H===!0&&at.copy(D);break;case"s":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=4)B.bezierCurveTo(_(D.x,E.x),_(D.y,E.y),D.x+O[F+0],D.y+O[F+1],D.x+O[F+2],D.y+O[F+3]),E.x=D.x+O[F+0],E.y=D.y+O[F+1],D.x+=O[F+2],D.y+=O[F+3],F===0&&H===!0&&at.copy(D);break;case"q":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=4)B.quadraticCurveTo(D.x+O[F+0],D.y+O[F+1],D.x+O[F+2],D.y+O[F+3]),E.x=D.x+O[F+0],E.y=D.y+O[F+1],D.x+=O[F+2],D.y+=O[F+3],F===0&&H===!0&&at.copy(D);break;case"t":O=m(nt);for(let F=0,ct=O.length;F<ct;F+=2){let C=_(D.x,E.x),b=_(D.y,E.y);B.quadraticCurveTo(C,b,D.x+O[F+0],D.y+O[F+1]),E.x=C,E.y=b,D.x=D.x+O[F+0],D.y=D.y+O[F+1],F===0&&H===!0&&at.copy(D)}break;case"a":O=m(nt,[3,4],7);for(let F=0,ct=O.length;F<ct;F+=7){if(O[F+5]==0&&O[F+6]==0)continue;let C=D.clone();D.x+=O[F+5],D.y+=O[F+6],E.x=D.x,E.y=D.y,o(B,O[F],O[F+1],O[F+2],O[F+3],O[F+4],C,D),F===0&&H===!0&&at.copy(D)}break;case"Z":case"z":B.currentPath.autoClose=!0,B.currentPath.curves.length>0&&(D.copy(at),B.currentPath.currentPoint.copy(D),tt=!0);break;default:console.warn(et)}H=!1}return B}function r(k){if(!(!k.sheet||!k.sheet.cssRules||!k.sheet.cssRules.length))for(let B=0;B<k.sheet.cssRules.length;B++){let D=k.sheet.cssRules[B];if(D.type!==1)continue;let E=D.selectorText.split(/,/gm).filter(Boolean).map(at=>at.trim());for(let at=0;at<E.length;at++){let tt=Object.fromEntries(Object.entries(D.style).filter(([,H])=>H!==""));Z[E[at]]=Object.assign(Z[E[at]]||{},tt)}}}function o(k,B,D,E,at,tt,H,it){if(B==0||D==0){k.lineTo(it.x,it.y);return}E=E*Math.PI/180,B=Math.abs(B),D=Math.abs(D);let W=(H.x-it.x)/2,V=(H.y-it.y)/2,S=Math.cos(E)*W+Math.sin(E)*V,et=-Math.sin(E)*W+Math.cos(E)*V,q=B*B,nt=D*D,O=S*S,F=et*et,ct=O/q+F/nt;if(ct>1){let ue=Math.sqrt(ct);B=ue*B,D=ue*D,q=B*B,nt=D*D}let C=q*F+nt*O,b=(q*nt-C)/C,rt=Math.sqrt(Math.max(0,b));at===tt&&(rt=-rt);let pt=rt*B*et/D,St=-rt*D*S/B,mt=Math.cos(E)*pt-Math.sin(E)*St+(H.x+it.x)/2,Vt=Math.sin(E)*pt+Math.cos(E)*St+(H.y+it.y)/2,Nt=a(1,0,(S-pt)/B,(et-St)/D),Bt=a((S-pt)/B,(et-St)/D,(-S-pt)/B,(-et-St)/D)%(Math.PI*2);k.currentPath.absellipse(mt,Vt,B,D,Nt,Nt+Bt,tt===0,E)}function a(k,B,D,E){let at=k*D+B*E,tt=Math.sqrt(k*k+B*B)*Math.sqrt(D*D+E*E),H=Math.acos(Math.max(-1,Math.min(1,at/tt)));return k*E-B*D<0&&(H=-H),H}function l(k){let B=v(k.getAttribute("x")||0),D=v(k.getAttribute("y")||0),E=v(k.getAttribute("rx")||k.getAttribute("ry")||0),at=v(k.getAttribute("ry")||k.getAttribute("rx")||0),tt=v(k.getAttribute("width")),H=v(k.getAttribute("height")),it=1-.551915024494,W=new Bi;return W.moveTo(B+E,D),W.lineTo(B+tt-E,D),(E!==0||at!==0)&&W.bezierCurveTo(B+tt-E*it,D,B+tt,D+at*it,B+tt,D+at),W.lineTo(B+tt,D+H-at),(E!==0||at!==0)&&W.bezierCurveTo(B+tt,D+H-at*it,B+tt-E*it,D+H,B+tt-E,D+H),W.lineTo(B+E,D+H),(E!==0||at!==0)&&W.bezierCurveTo(B+E*it,D+H,B,D+H-at*it,B,D+H-at),W.lineTo(B,D+at),(E!==0||at!==0)&&W.bezierCurveTo(B,D+at*it,B+E*it,D,B+E,D),W}function c(k){function B(tt,H,it){let W=v(H),V=v(it);at===0?E.moveTo(W,V):E.lineTo(W,V),at++}let D=/([+-]?\d*\.?\d+(?:e[+-]?\d+)?)(?:,|\s)([+-]?\d*\.?\d+(?:e[+-]?\d+)?)/g,E=new Bi,at=0;return k.getAttribute("points").replace(D,B),E.currentPath.autoClose=!0,E}function h(k){function B(tt,H,it){let W=v(H),V=v(it);at===0?E.moveTo(W,V):E.lineTo(W,V),at++}let D=/([+-]?\d*\.?\d+(?:e[+-]?\d+)?)(?:,|\s)([+-]?\d*\.?\d+(?:e[+-]?\d+)?)/g,E=new Bi,at=0;return k.getAttribute("points").replace(D,B),E.currentPath.autoClose=!1,E}function u(k){let B=v(k.getAttribute("cx")||0),D=v(k.getAttribute("cy")||0),E=v(k.getAttribute("r")||0),at=new fi;at.absarc(B,D,E,0,Math.PI*2);let tt=new Bi;return tt.subPaths.push(at),tt}function f(k){let B=v(k.getAttribute("cx")||0),D=v(k.getAttribute("cy")||0),E=v(k.getAttribute("rx")||0),at=v(k.getAttribute("ry")||0),tt=new fi;tt.absellipse(B,D,E,at,0,Math.PI*2);let H=new Bi;return H.subPaths.push(tt),H}function p(k){let B=v(k.getAttribute("x1")||0),D=v(k.getAttribute("y1")||0),E=v(k.getAttribute("x2")||0),at=v(k.getAttribute("y2")||0),tt=new Bi;return tt.moveTo(B,D),tt.lineTo(E,at),tt.currentPath.autoClose=!1,tt}function g(k,B){B=Object.assign({},B);let D={};if(k.hasAttribute("class")){let H=k.getAttribute("class").split(/\s/).filter(Boolean).map(it=>it.trim());for(let it=0;it<H.length;it++)D=Object.assign(D,Z["."+H[it]])}k.hasAttribute("id")&&(D=Object.assign(D,Z["#"+k.getAttribute("id")]));function E(H,it,W){W===void 0&&(W=function(S){return S.startsWith("url")&&console.warn("SVGLoader: url access in attributes is not implemented."),S}),k.hasAttribute(H)&&(B[it]=W(k.getAttribute(H))),D[H]&&(B[it]=W(D[H])),k.style&&k.style[H]!==""&&(B[it]=W(k.style[H]))}function at(H){return Math.max(0,Math.min(1,v(H)))}function tt(H){return Math.max(0,v(H))}return E("fill","fill"),E("fill-opacity","fillOpacity",at),E("fill-rule","fillRule"),E("opacity","opacity",at),E("stroke","stroke"),E("stroke-opacity","strokeOpacity",at),E("stroke-width","strokeWidth",tt),E("stroke-linejoin","strokeLineJoin"),E("stroke-linecap","strokeLineCap"),E("stroke-miterlimit","strokeMiterLimit",tt),E("visibility","visibility"),B}function _(k,B){return k-(B-k)}function m(k,B,D){if(typeof k!="string")throw new TypeError("Invalid input: "+typeof k);let E={SEPARATOR:/[ \t\r\n\,.\-+]/,WHITESPACE:/[ \t\r\n]/,DIGIT:/[\d]/,SIGN:/[-+]/,POINT:/\./,COMMA:/,/,EXP:/e/i,FLAGS:/[01]/},at=0,tt=1,H=2,it=3,W=at,V=!0,S="",et="",q=[];function nt(C,b,rt){let pt=new SyntaxError('Unexpected character "'+C+'" at index '+b+".");throw pt.partial=rt,pt}function O(){S!==""&&(et===""?q.push(Number(S)):q.push(Number(S)*Math.pow(10,Number(et)))),S="",et=""}let F,ct=k.length;for(let C=0;C<ct;C++){if(F=k[C],Array.isArray(B)&&B.includes(q.length%D)&&E.FLAGS.test(F)){W=tt,S=F,O();continue}if(W===at){if(E.WHITESPACE.test(F))continue;if(E.DIGIT.test(F)||E.SIGN.test(F)){W=tt,S=F;continue}if(E.POINT.test(F)){W=H,S=F;continue}E.COMMA.test(F)&&(V&&nt(F,C,q),V=!0)}if(W===tt){if(E.DIGIT.test(F)){S+=F;continue}if(E.POINT.test(F)){S+=F,W=H;continue}if(E.EXP.test(F)){W=it;continue}E.SIGN.test(F)&&S.length===1&&E.SIGN.test(S[0])&&nt(F,C,q)}if(W===H){if(E.DIGIT.test(F)){S+=F;continue}if(E.EXP.test(F)){W=it;continue}E.POINT.test(F)&&S[S.length-1]==="."&&nt(F,C,q)}if(W===it){if(E.DIGIT.test(F)){et+=F;continue}if(E.SIGN.test(F)){if(et===""){et+=F;continue}et.length===1&&E.SIGN.test(et)&&nt(F,C,q)}}E.WHITESPACE.test(F)?(O(),W=at,V=!1):E.COMMA.test(F)?(O(),W=at,V=!0):E.SIGN.test(F)?(O(),W=tt,S=F):E.POINT.test(F)?(O(),W=H,S=F):nt(F,C,q)}return O(),q}let d=["mm","cm","in","pt","pc","px"],A={mm:{mm:1,cm:.1,in:1/25.4,pt:72/25.4,pc:6/25.4,px:-1},cm:{mm:10,cm:1,in:1/2.54,pt:72/2.54,pc:6/2.54,px:-1},in:{mm:25.4,cm:2.54,in:1,pt:72,pc:6,px:-1},pt:{mm:25.4/72,cm:2.54/72,in:1/72,pt:1,pc:6/72,px:-1},pc:{mm:25.4/6,cm:2.54/6,in:1/6,pt:72/6,pc:1,px:-1},px:{px:1}};function v(k){let B="px";if(typeof k=="string"||k instanceof String)for(let E=0,at=d.length;E<at;E++){let tt=d[E];if(k.endsWith(tt)){B=tt,k=k.substring(0,k.length-tt.length);break}}let D;return B==="px"&&e.defaultUnit!=="px"?D=A.in[e.defaultUnit]/e.defaultDPI:(D=A[B][e.defaultUnit],D<0&&(D=A[B].in*e.defaultDPI)),D*parseFloat(k)}function M(k){if(!(k.hasAttribute("transform")||k.nodeName==="use"&&(k.hasAttribute("x")||k.hasAttribute("y"))))return null;let B=R(k);return $.length>0&&B.premultiply($[$.length-1]),Ct.copy(B),$.push(B),B}function R(k){let B=new ie,D=ot;if(k.nodeName==="use"&&(k.hasAttribute("x")||k.hasAttribute("y"))){let E=v(k.getAttribute("x")),at=v(k.getAttribute("y"));B.translate(E,at)}if(k.hasAttribute("transform")){let E=k.getAttribute("transform").split(")");for(let at=E.length-1;at>=0;at--){let tt=E[at].trim();if(tt==="")continue;let H=tt.indexOf("("),it=tt.length;if(H>0&&H<it){let W=tt.slice(0,H),V=m(tt.slice(H+1));switch(D.identity(),W){case"translate":if(V.length>=1){let S=V[0],et=0;V.length>=2&&(et=V[1]),D.translate(S,et)}break;case"rotate":if(V.length>=1){let S=0,et=0,q=0;S=V[0]*Math.PI/180,V.length>=3&&(et=V[1],q=V[2]),j.makeTranslation(-et,-q),ut.makeRotation(S),G.multiplyMatrices(ut,j),j.makeTranslation(et,q),D.multiplyMatrices(j,G)}break;case"scale":if(V.length>=1){let S=V[0],et=S;V.length>=2&&(et=V[1]),D.scale(S,et)}break;case"skewX":V.length===1&&D.set(1,Math.tan(V[0]*Math.PI/180),0,0,1,0,0,0,1);break;case"skewY":V.length===1&&D.set(1,0,0,Math.tan(V[0]*Math.PI/180),1,0,0,0,1);break;case"matrix":V.length===6&&D.set(V[0],V[2],V[4],V[1],V[3],V[5],0,0,1);break}}B.premultiply(D)}}return B}function T(k,B){function D(H){At.set(H.x,H.y,1).applyMatrix3(B),H.set(At.x,At.y)}function E(H){let it=H.xRadius,W=H.yRadius,V=Math.cos(H.aRotation),S=Math.sin(H.aRotation),et=new Q(it*V,it*S,0),q=new Q(-W*S,W*V,0),nt=et.applyMatrix3(B),O=q.applyMatrix3(B),F=ot.set(nt.x,O.x,0,nt.y,O.y,0,0,0,1),ct=j.copy(F).invert(),rt=ut.copy(ct).transpose().multiply(ct).elements,pt=N(rt[0],rt[1],rt[4]),St=Math.sqrt(pt.rt1),mt=Math.sqrt(pt.rt2);if(H.xRadius=1/St,H.yRadius=1/mt,H.aRotation=Math.atan2(pt.sn,pt.cs),!((H.aEndAngle-H.aStartAngle)%(2*Math.PI)<Number.EPSILON)){let Nt=j.set(St,0,0,0,mt,0,0,0,1),Bt=ut.set(pt.cs,pt.sn,0,-pt.sn,pt.cs,0,0,0,1),ue=Nt.multiply(Bt).multiply(F),Tt=Qt=>{let{x:Ft,y:qt}=new Q(Math.cos(Qt),Math.sin(Qt),0).applyMatrix3(ue);return Math.atan2(qt,Ft)};H.aStartAngle=Tt(H.aStartAngle),H.aEndAngle=Tt(H.aEndAngle),w(B)&&(H.aClockwise=!H.aClockwise)}}function at(H){let it=y(B),W=x(B);H.xRadius*=it,H.yRadius*=W;let V=it>Number.EPSILON?Math.atan2(B.elements[1],B.elements[0]):Math.atan2(-B.elements[3],B.elements[4]);H.aRotation+=V,w(B)&&(H.aStartAngle*=-1,H.aEndAngle*=-1,H.aClockwise=!H.aClockwise)}let tt=k.subPaths;for(let H=0,it=tt.length;H<it;H++){let V=tt[H].curves;for(let S=0;S<V.length;S++){let et=V[S];et.isLineCurve?(D(et.v1),D(et.v2)):et.isCubicBezierCurve?(D(et.v0),D(et.v1),D(et.v2),D(et.v3)):et.isQuadraticBezierCurve?(D(et.v0),D(et.v1),D(et.v2)):et.isEllipseCurve&&(Mt.set(et.aX,et.aY),D(Mt),et.aX=Mt.x,et.aY=Mt.y,P(B)?E(et):at(et))}}}function w(k){let B=k.elements;return B[0]*B[4]-B[1]*B[3]<0}function P(k){let B=k.elements,D=B[0]*B[3]+B[1]*B[4];if(D===0)return!1;let E=y(k),at=x(k);return Math.abs(D/(E*at))>Number.EPSILON}function y(k){let B=k.elements;return Math.sqrt(B[0]*B[0]+B[1]*B[1])}function x(k){let B=k.elements;return Math.sqrt(B[3]*B[3]+B[4]*B[4])}function N(k,B,D){let E,at,tt,H,it,W=k+D,V=k-D,S=Math.sqrt(V*V+4*B*B);return W>0?(E=.5*(W+S),it=1/E,at=k*it*D-B*it*B):W<0?at=.5*(W-S):(E=.5*S,at=-.5*S),V>0?tt=V+S:tt=V-S,Math.abs(tt)>2*Math.abs(B)?(it=-2*B/tt,H=1/Math.sqrt(1+it*it),tt=it*H):Math.abs(B)===0?(tt=1,H=0):(it=-.5*tt/B,tt=1/Math.sqrt(1+it*it),H=it*tt),V>0&&(it=tt,tt=-H,H=it),{rt1:E,rt2:at,cs:tt,sn:H}}let z=[],Z={},$=[],ot=new ie,j=new ie,ut=new ie,G=new ie,Mt=new _t,At=new Q,Ct=new ie,Zt=new DOMParser().parseFromString(t,"image/svg+xml");return n(Zt.documentElement,{fill:"#000",fillOpacity:1,strokeOpacity:1,strokeWidth:1,strokeLineJoin:"miter",strokeLineCap:"butt",strokeMiterLimit:4}),{paths:z,xml:Zt.documentElement}}static createShapes(t){let n={ORIGIN:0,DESTINATION:1,BETWEEN:2,LEFT:3,RIGHT:4,BEHIND:5,BEYOND:6},s={loc:n.ORIGIN,t:0};function r(_,m,d,A){let v=_.x,M=m.x,R=d.x,T=A.x,w=_.y,P=m.y,y=d.y,x=A.y,N=(T-R)*(w-y)-(x-y)*(v-R),z=(M-v)*(w-y)-(P-w)*(v-R),Z=(x-y)*(M-v)-(T-R)*(P-w),$=N/Z,ot=z/Z;if(Z===0&&N!==0||$<=0||$>=1||ot<0||ot>1)return null;if(N===0&&Z===0){for(let j=0;j<2;j++)if(o(j===0?d:A,_,m),s.loc==n.ORIGIN){let ut=j===0?d:A;return{x:ut.x,y:ut.y,t:s.t}}else if(s.loc==n.BETWEEN){let ut=+(v+s.t*(M-v)).toPrecision(10),G=+(w+s.t*(P-w)).toPrecision(10);return{x:ut,y:G,t:s.t}}return null}else{for(let G=0;G<2;G++)if(o(G===0?d:A,_,m),s.loc==n.ORIGIN){let Mt=G===0?d:A;return{x:Mt.x,y:Mt.y,t:s.t}}let j=+(v+$*(M-v)).toPrecision(10),ut=+(w+$*(P-w)).toPrecision(10);return{x:j,y:ut,t:$}}}function o(_,m,d){let A=d.x-m.x,v=d.y-m.y,M=_.x-m.x,R=_.y-m.y,T=A*R-M*v;if(_.x===m.x&&_.y===m.y){s.loc=n.ORIGIN,s.t=0;return}if(_.x===d.x&&_.y===d.y){s.loc=n.DESTINATION,s.t=1;return}if(T<-Number.EPSILON){s.loc=n.LEFT;return}if(T>Number.EPSILON){s.loc=n.RIGHT;return}if(A*M<0||v*R<0){s.loc=n.BEHIND;return}if(Math.sqrt(A*A+v*v)<Math.sqrt(M*M+R*R)){s.loc=n.BEYOND;return}let w;A!==0?w=M/A:w=R/v,s.loc=n.BETWEEN,s.t=w}function a(_,m){let d=[],A=[];for(let v=1;v<_.length;v++){let M=_[v-1],R=_[v];for(let T=1;T<m.length;T++){let w=m[T-1],P=m[T],y=r(M,R,w,P);y!==null&&d.find(x=>x.t<=y.t+Number.EPSILON&&x.t>=y.t-Number.EPSILON)===void 0&&(d.push(y),A.push(new _t(y.x,y.y)))}}return A}function l(_,m,d){let A=new _t;m.getCenter(A);let v=[];return d.forEach(M=>{M.boundingBox.containsPoint(A)&&a(_,M.points).forEach(T=>{v.push({identifier:M.identifier,isCW:M.isCW,point:T})})}),v.sort((M,R)=>M.point.x-R.point.x),v}function c(_,m,d,A,v){(v==null||v==="")&&(v="nonzero");let M=new _t;_.boundingBox.getCenter(M);let R=[new _t(d,M.y),new _t(A,M.y)],T=l(R,_.boundingBox,m);T.sort((z,Z)=>z.point.x-Z.point.x);let w=[],P=[];T.forEach(z=>{z.identifier===_.identifier?w.push(z):P.push(z)});let y=w[0].point.x,x=[],N=0;for(;N<P.length&&P[N].point.x<y;)x.length>0&&x[x.length-1]===P[N].identifier?x.pop():x.push(P[N].identifier),N++;if(x.push(_.identifier),v==="evenodd"){let z=x.length%2===0,Z=x[x.length-2];return{identifier:_.identifier,isHole:z,for:Z}}else if(v==="nonzero"){let z=!0,Z=null,$=null;for(let ot=0;ot<x.length;ot++){let j=x[ot];z?($=m[j].isCW,z=!1,Z=j):$!==m[j].isCW&&($=m[j].isCW,z=!0)}return{identifier:_.identifier,isHole:z,for:Z}}else console.warn('fill-rule: "'+v+'" is currently not implemented.')}let h=999999999,u=-999999999,f=t.subPaths.map(_=>{let m=_.getPoints(),d=-999999999,A=999999999,v=-999999999,M=999999999;for(let R=0;R<m.length;R++){let T=m[R];T.y>d&&(d=T.y),T.y<A&&(A=T.y),T.x>v&&(v=T.x),T.x<M&&(M=T.x)}return u<=v&&(u=v+1),h>=M&&(h=M-1),{curves:_.curves,points:m,isCW:xi.isClockWise(m),identifier:-1,boundingBox:new $a(new _t(M,A),new _t(v,d))}});f=f.filter(_=>_.points.length>1);for(let _=0;_<f.length;_++)f[_].identifier=_;let p=f.map(_=>c(_,f,h,u,t.userData?t.userData.style.fillRule:void 0)),g=[];return f.forEach(_=>{if(!p[_.identifier].isHole){let d=new Vn;d.curves=_.curves,p.filter(v=>v.isHole&&v.for===_.identifier).forEach(v=>{let M=f[v.identifier],R=new fi;R.curves=M.curves,d.holes.push(R)}),g.push(d)}}),g}static getStrokeStyle(t,e,n,s,r){return t=t!==void 0?t:1,e=e!==void 0?e:"#000",n=n!==void 0?n:"miter",s=s!==void 0?s:"butt",r=r!==void 0?r:4,{strokeColor:e,strokeWidth:t,strokeLineJoin:n,strokeLineCap:s,strokeMiterLimit:r}}static pointsToStroke(t,e,n,s){let r=[],o=[],a=[];if(i.pointsToStrokeWithBuffers(t,e,n,s,r,o,a)===0)return null;let l=new tn;return l.setAttribute("position",new Ne(r,3)),l.setAttribute("normal",new Ne(o,3)),l.setAttribute("uv",new Ne(a,2)),l}static pointsToStrokeWithBuffers(t,e,n,s,r,o,a,l){let c=new _t,h=new _t,u=new _t,f=new _t,p=new _t,g=new _t,_=new _t,m=new _t,d=new _t,A=new _t,v=new _t,M=new _t,R=new _t,T=new _t,w=new _t,P=new _t,y=new _t;n=n!==void 0?n:12,s=s!==void 0?s:.001,l=l!==void 0?l:0,t=V(t);let x=t.length;if(x<2)return 0;let N=t[0].equals(t[x-1]),z,Z=t[0],$,ot=e.strokeWidth/2,j=1/(x-1),ut=0,G,Mt,At,Ct,Zt=!1,ee=0,k=l*3,B=l*2;D(t[0],t[1],c).multiplyScalar(ot),m.copy(t[0]).sub(c),d.copy(t[0]).add(c),A.copy(m),v.copy(d);for(let S=1;S<x;S++){z=t[S],S===x-1?N?$=t[1]:$=void 0:$=t[S+1];let et=c;if(D(Z,z,et),u.copy(et).multiplyScalar(ot),M.copy(z).sub(u),R.copy(z).add(u),G=ut+j,Mt=!1,$!==void 0){D(z,$,h),u.copy(h).multiplyScalar(ot),T.copy(z).sub(u),w.copy(z).add(u),At=!0,u.subVectors($,Z),et.dot(u)<0&&(At=!1),S===1&&(Zt=At),u.subVectors($,z),u.normalize();let q=Math.abs(et.dot(u));if(q>Number.EPSILON){let nt=ot/q;u.multiplyScalar(-nt),f.subVectors(z,Z),p.copy(f).setLength(nt).add(u),P.copy(p).negate();let O=p.length(),F=f.length();f.divideScalar(F),g.subVectors($,z);let ct=g.length();switch(g.divideScalar(ct),f.dot(P)<F&&g.dot(P)<ct&&(Mt=!0),y.copy(p).add(z),P.add(z),Ct=!1,Mt?At?(w.copy(P),R.copy(P)):(T.copy(P),M.copy(P)):tt(),e.strokeLineJoin){case"bevel":H(At,Mt,G);break;case"round":it(At,Mt),At?at(z,M,T,G,0):at(z,w,R,G,1);break;default:let C=ot*e.strokeMiterLimit/O;if(C<1)if(e.strokeLineJoin!=="miter-clip"){H(At,Mt,G);break}else it(At,Mt),At?(g.subVectors(y,M).multiplyScalar(C).add(M),_.subVectors(y,T).multiplyScalar(C).add(T),E(M,G,0),E(g,G,0),E(z,G,.5),E(z,G,.5),E(g,G,0),E(_,G,0),E(z,G,.5),E(_,G,0),E(T,G,0)):(g.subVectors(y,R).multiplyScalar(C).add(R),_.subVectors(y,w).multiplyScalar(C).add(w),E(R,G,1),E(g,G,1),E(z,G,.5),E(z,G,.5),E(g,G,1),E(_,G,1),E(z,G,.5),E(_,G,1),E(w,G,1));else Mt?(At?(E(d,ut,1),E(m,ut,0),E(y,G,0),E(d,ut,1),E(y,G,0),E(P,G,1)):(E(d,ut,1),E(m,ut,0),E(y,G,1),E(m,ut,0),E(P,G,0),E(y,G,1)),At?T.copy(y):w.copy(y)):At?(E(M,G,0),E(y,G,0),E(z,G,.5),E(z,G,.5),E(y,G,0),E(T,G,0)):(E(R,G,1),E(y,G,1),E(z,G,.5),E(z,G,.5),E(y,G,1),E(w,G,1)),Ct=!0;break}}else tt()}else tt();!N&&S===x-1&&W(t[0],A,v,At,!0,ut),ut=G,Z=z,m.copy(T),d.copy(w)}if(!N)W(z,M,R,At,!1,G);else if(Mt&&r){let S=y,et=P;Zt!==At&&(S=P,et=y),At?(Ct||Zt)&&(et.toArray(r,0),et.toArray(r,9),Ct&&S.toArray(r,3)):(Ct||!Zt)&&(et.toArray(r,3),et.toArray(r,9),Ct&&S.toArray(r,0))}return ee;function D(S,et,q){return q.subVectors(et,S),q.set(-q.y,q.x).normalize()}function E(S,et,q){r&&(r[k]=S.x,r[k+1]=S.y,r[k+2]=0,o&&(o[k]=0,o[k+1]=0,o[k+2]=1),k+=3,a&&(a[B]=et,a[B+1]=q,B+=2)),ee+=3}function at(S,et,q,nt,O){c.copy(et).sub(S).normalize(),h.copy(q).sub(S).normalize();let F=Math.PI,ct=c.dot(h);Math.abs(ct)<1&&(F=Math.abs(Math.acos(ct))),F/=n,u.copy(et);for(let C=0,b=n-1;C<b;C++)f.copy(u).rotateAround(S,F),E(u,nt,O),E(f,nt,O),E(S,nt,.5),u.copy(f);E(f,nt,O),E(q,nt,O),E(S,nt,.5)}function tt(){E(d,ut,1),E(m,ut,0),E(M,G,0),E(d,ut,1),E(M,G,0),E(R,G,1)}function H(S,et,q){et?S?(E(d,ut,1),E(m,ut,0),E(M,G,0),E(d,ut,1),E(M,G,0),E(P,G,1),E(M,q,0),E(T,q,0),E(P,q,.5)):(E(d,ut,1),E(m,ut,0),E(R,G,1),E(m,ut,0),E(P,G,0),E(R,G,1),E(R,q,1),E(P,q,0),E(w,q,1)):S?(E(M,q,0),E(T,q,0),E(z,q,.5)):(E(R,q,1),E(w,q,0),E(z,q,.5))}function it(S,et){et&&(S?(E(d,ut,1),E(m,ut,0),E(M,G,0),E(d,ut,1),E(M,G,0),E(P,G,1),E(M,ut,0),E(z,G,.5),E(P,G,1),E(z,G,.5),E(T,ut,0),E(P,G,1)):(E(d,ut,1),E(m,ut,0),E(R,G,1),E(m,ut,0),E(P,G,0),E(R,G,1),E(R,ut,1),E(P,G,0),E(z,G,.5),E(z,G,.5),E(P,G,0),E(w,ut,1)))}function W(S,et,q,nt,O,F){switch(e.strokeLineCap){case"round":O?at(S,q,et,F,.5):at(S,et,q,F,.5);break;case"square":if(O)c.subVectors(et,S),h.set(c.y,-c.x),u.addVectors(c,h).add(S),f.subVectors(h,c).add(S),nt?(u.toArray(r,3),f.toArray(r,0),f.toArray(r,9)):(u.toArray(r,3),a[7]===1?f.toArray(r,9):u.toArray(r,9),f.toArray(r,0));else{c.subVectors(q,S),h.set(c.y,-c.x),u.addVectors(c,h).add(S),f.subVectors(h,c).add(S);let ct=r.length;nt?(u.toArray(r,ct-3),f.toArray(r,ct-6),f.toArray(r,ct-12)):(f.toArray(r,ct-6),u.toArray(r,ct-3),f.toArray(r,ct-12))}break;default:break}}function V(S){let et=!1;for(let nt=1,O=S.length-1;nt<O;nt++)if(S[nt].distanceTo(S[nt+1])<s){et=!0;break}if(!et)return S;let q=[];q.push(S[0]);for(let nt=1,O=S.length-1;nt<O;nt++)S[nt].distanceTo(S[nt+1])>=s&&q.push(S[nt]);return q.push(S[S.length-1]),q}}};function Bp(i,t=Math.PI/3){let e=Math.cos(t),n=(1+1e-10)*100,s=[new Q,new Q,new Q],r=new Q,o=new Q,a=new Q,l=new Q;function c(_){let m=~~(_.x*n),d=~~(_.y*n),A=~~(_.z*n);return`${m},${d},${A}`}let h=i.index?i.toNonIndexed():i,u=h.attributes.position,f={};for(let _=0,m=u.count/3;_<m;_++){let d=3*_,A=s[0].fromBufferAttribute(u,d+0),v=s[1].fromBufferAttribute(u,d+1),M=s[2].fromBufferAttribute(u,d+2);r.subVectors(M,v),o.subVectors(A,v);let R=new Q().crossVectors(r,o).normalize();for(let T=0;T<3;T++){let w=s[T],P=c(w);P in f||(f[P]=[]),f[P].push(R)}}let p=new Float32Array(u.count*3),g=new rn(p,3,!1);for(let _=0,m=u.count/3;_<m;_++){let d=3*_,A=s[0].fromBufferAttribute(u,d+0),v=s[1].fromBufferAttribute(u,d+1),M=s[2].fromBufferAttribute(u,d+2);r.subVectors(M,v),o.subVectors(A,v),a.crossVectors(r,o).normalize();for(let R=0;R<3;R++){let T=s[R],w=c(T),P=f[w];l.set(0,0,0);for(let y=0,x=P.length;y<x;y++){let N=P[y];a.dot(N)>e&&l.add(N)}l.normalize(),g.setXYZ(d+R,l.x,l.y,l.z)}}return h.setAttribute("normal",g),h}var R0=class extends Ts{constructor(){super();let t=new es;t.deleteAttribute("uv");let e=new En({side:Pn}),n=new En,s=new Fr(16777215,900,28,2);s.position.set(.418,16.199,.3),this.add(s);let r=new Yt(t,e);r.position.set(-.757,13.219,.717),r.scale.set(31.713,28.305,28.591),this.add(r);let o=new Yt(t,n);o.position.set(-10.906,2.009,1.846),o.rotation.set(0,-.195,0),o.scale.set(2.328,7.905,4.651),this.add(o);let a=new Yt(t,n);a.position.set(-5.607,-.754,-.758),a.rotation.set(0,.994,0),a.scale.set(1.97,1.534,3.955),this.add(a);let l=new Yt(t,n);l.position.set(6.167,.857,7.803),l.rotation.set(0,.561,0),l.scale.set(3.927,6.285,3.687),this.add(l);let c=new Yt(t,n);c.position.set(-2.017,.018,6.124),c.rotation.set(0,.333,0),c.scale.set(2.002,4.566,2.064),this.add(c);let h=new Yt(t,n);h.position.set(2.291,-.756,-2.621),h.rotation.set(0,-.286,0),h.scale.set(1.546,1.552,1.496),this.add(h);let u=new Yt(t,n);u.position.set(-2.193,-.369,-5.547),u.rotation.set(0,.516,0),u.scale.set(3.875,3.487,2.986),this.add(u);let f=new Yt(t,Go(50));f.position.set(-16.116,14.37,8.208),f.scale.set(.1,2.428,2.739),this.add(f);let p=new Yt(t,Go(50));p.position.set(-16.109,18.021,-8.207),p.scale.set(.1,2.425,2.751),this.add(p);let g=new Yt(t,Go(17));g.position.set(14.904,12.198,-1.832),g.scale.set(.15,4.265,6.331),this.add(g);let _=new Yt(t,Go(43));_.position.set(-.462,8.89,14.52),_.scale.set(4.38,5.441,.088),this.add(_);let m=new Yt(t,Go(20));m.position.set(3.235,11.486,-12.541),m.scale.set(2.5,2,.1),this.add(m);let d=new Yt(t,Go(100));d.position.set(0,20,0),d.scale.set(1,.1,1),this.add(d)}dispose(){let t=new Set;this.traverse(e=>{e.isMesh&&(t.add(e.geometry),t.add(e.material))});for(let e of t)e.dispose()}};function Go(i){let t=new on;return t.color.setScalar(i),t}var C0={g:{A:[.891,"M0.0087 0 0.3122 0.688H0.5788L0.8823 0H0.6284L0.5918 0.0932H0.2893L0.2533 0ZM0.3539 0.258H0.5276L0.485 0.3719Q0.4816 0.3813 0.4766 0.3961Q0.4716 0.4108 0.466 0.4286Q0.4603 0.4463 0.455 0.4638Q0.4497 0.4814 0.445 0.4954H0.4377Q0.4324 0.478 0.4249 0.4556Q0.4175 0.4333 0.4102 0.411Q0.4028 0.3888 0.3965 0.3719Z"],B:[.875,"M0.074 0V0.688H0.619Q0.674 0.688 0.7194 0.6665Q0.7647 0.645 0.7917 0.607Q0.8186 0.569 0.8186 0.519Q0.8186 0.469 0.802 0.437Q0.7854 0.405 0.7578 0.3865Q0.7302 0.368 0.6972 0.359V0.355Q0.7352 0.347 0.7663 0.3275Q0.7974 0.308 0.816 0.273Q0.8346 0.238 0.8346 0.183Q0.8346 0.128 0.8067 0.087Q0.7787 0.046 0.7312 0.023Q0.6836 0 0.625 0ZM0.3116 0.16H0.5347Q0.5605 0.16 0.5763 0.176Q0.5921 0.192 0.5921 0.224Q0.5921 0.239 0.5848 0.2515Q0.5775 0.264 0.5644 0.271Q0.5513 0.278 0.5347 0.278H0.3116ZM0.3116 0.42H0.5187Q0.5368 0.42 0.5493 0.4275Q0.5618 0.435 0.5689 0.449Q0.5761 0.463 0.5761 0.484Q0.5761 0.506 0.5593 0.5215Q0.5425 0.537 0.5187 0.537H0.3116Z"],C:[.881,"M0.4564 -0.012Q0.3189 -0.012 0.2276 0.0283Q0.1362 0.0686 0.0906 0.1478Q0.045 0.227 0.045 0.344Q0.045 0.5168 0.1499 0.6084Q0.2548 0.7 0.4577 0.7Q0.5705 0.7 0.6555 0.6639Q0.7406 0.6279 0.7883 0.5616Q0.836 0.4952 0.836 0.405H0.6065Q0.6065 0.4424 0.588 0.4708Q0.5695 0.4992 0.5357 0.5152Q0.5018 0.5312 0.4548 0.5312Q0.3969 0.5312 0.3601 0.5092Q0.3232 0.4873 0.3061 0.4494Q0.2889 0.4115 0.2889 0.3638V0.3248Q0.2889 0.2784 0.3063 0.2402Q0.3236 0.202 0.3593 0.1794Q0.395 0.1568 0.4508 0.1568Q0.5032 0.1568 0.5393 0.1718Q0.5755 0.1868 0.5945 0.2144Q0.6135 0.2419 0.6135 0.279H0.836Q0.836 0.1914 0.791 0.1258Q0.7459 0.0601 0.661 0.0241Q0.5761 -0.012 0.4564 -0.012Z"],D:[.877,"M0.074 0V0.688H0.4373Q0.5617 0.688 0.65 0.6491Q0.7383 0.6102 0.7853 0.5335Q0.8322 0.4569 0.8322 0.344Q0.8322 0.2315 0.7853 0.1547Q0.7383 0.0778 0.65 0.0389Q0.5617 0 0.4373 0ZM0.3116 0.1688H0.4262Q0.4654 0.1688 0.4955 0.1801Q0.5255 0.1914 0.5463 0.212Q0.5672 0.2326 0.5777 0.2616Q0.5883 0.2905 0.5883 0.3262V0.3631Q0.5883 0.3988 0.5777 0.4274Q0.5672 0.456 0.5463 0.4766Q0.5255 0.4972 0.4955 0.5082Q0.4654 0.5192 0.4262 0.5192H0.3116Z"],E:[.81,"M0.0751 0V0.688H0.7597V0.5192H0.3134V0.428H0.6974V0.2674H0.3134V0.1688H0.7673V0Z"],F:[.757,"M0.074 0V0.688H0.7196V0.5192H0.3116V0.4024H0.6668V0.2361H0.3116V0Z"],G:[.948,"M0.4366 -0.012Q0.241 -0.012 0.143 0.0767Q0.045 0.1654 0.045 0.344Q0.045 0.462 0.0964 0.541Q0.1477 0.62 0.2452 0.66Q0.3426 0.7 0.4802 0.7Q0.5624 0.7 0.6349 0.6835Q0.7073 0.667 0.7629 0.6345Q0.8184 0.602 0.8496 0.553Q0.8807 0.504 0.8807 0.439H0.6512Q0.6512 0.4604 0.6384 0.4777Q0.6257 0.4951 0.6032 0.5069Q0.5807 0.5188 0.5518 0.525Q0.5228 0.5312 0.4904 0.5312Q0.4399 0.5312 0.4019 0.52Q0.3639 0.5089 0.3387 0.4869Q0.3134 0.465 0.3008 0.434Q0.2883 0.4031 0.2883 0.3632V0.3248Q0.2883 0.269 0.3096 0.2316Q0.331 0.1942 0.3738 0.1755Q0.4167 0.1568 0.4808 0.1568Q0.5261 0.1568 0.5649 0.1664Q0.6036 0.1759 0.6271 0.195Q0.6505 0.214 0.6505 0.24V0.244H0.4606V0.384H0.8814V0H0.7507L0.7287 0.0731Q0.692 0.0452 0.6479 0.0259Q0.6039 0.0066 0.5516 -0.0027Q0.4992 -0.012 0.4366 -0.012Z"],H:[.946,"M0.074 0V0.688H0.3116V0.4415H0.634V0.688H0.8716V0H0.634V0.2572H0.3116V0Z"],I:[.386,"M0.074 0V0.688H0.3116V0Z"],J:[.729,"M0.34 -0.012Q0.2388 -0.012 0.1678 0.0146Q0.0968 0.0413 0.0596 0.0987Q0.0224 0.1561 0.0224 0.2467V0.2602H0.246V0.2451Q0.246 0.1971 0.2678 0.177Q0.2897 0.1568 0.3317 0.1568Q0.3782 0.1568 0.4004 0.1795Q0.4226 0.2022 0.4226 0.2566V0.688H0.6608V0.2608Q0.6608 0.1651 0.6224 0.1048Q0.5839 0.0445 0.5122 0.0162Q0.4405 -0.012 0.34 -0.012Z"],K:[.932,"M0.074 0V0.688H0.3116V0.3876L0.613 0.688H0.9074L0.624 0.4063L0.9144 0H0.6278L0.4517 0.2583L0.3116 0.1382V0Z"],L:[.743,"M0.074 0V0.688H0.3116V0.1843H0.7242V0Z"],M:[1.104,"M0.074 0V0.688H0.4332L0.5103 0.4396Q0.5168 0.4215 0.5247 0.3931Q0.5325 0.3647 0.5403 0.3345Q0.5482 0.3043 0.5539 0.2807H0.5613Q0.5663 0.3008 0.5738 0.3284Q0.5813 0.356 0.5896 0.3858Q0.5979 0.4155 0.6052 0.4396L0.6823 0.688H1.0298V0H0.7958V0.2813Q0.7958 0.3117 0.7963 0.3462Q0.7968 0.3807 0.7976 0.4129Q0.7984 0.4452 0.7984 0.4676H0.7904Q0.7849 0.4457 0.7768 0.4164Q0.7688 0.3872 0.7605 0.3588Q0.7523 0.3304 0.745 0.3097L0.6438 0H0.4443L0.3428 0.3097Q0.3339 0.3374 0.3249 0.3671Q0.3158 0.3968 0.3089 0.4235Q0.302 0.4502 0.2973 0.4672H0.2893Q0.2903 0.448 0.291 0.4174Q0.2917 0.3867 0.2922 0.3514Q0.2927 0.3162 0.2927 0.2813V0Z"],N:[.944,"M0.074 0V0.688H0.2793L0.5739 0.4154Q0.581 0.4086 0.5934 0.3954Q0.6059 0.3821 0.6191 0.3681Q0.6324 0.354 0.6417 0.3439L0.6499 0.3446Q0.6495 0.3637 0.6495 0.3886Q0.6495 0.4136 0.6495 0.4327V0.688H0.8704V0H0.6667L0.3732 0.2724Q0.3537 0.2905 0.3343 0.3099Q0.315 0.3293 0.302 0.343L0.2945 0.3423Q0.2948 0.3265 0.2948 0.3033Q0.2948 0.2802 0.2948 0.2603V0Z"],O:[.945,"M0.4721 -0.012Q0.3403 -0.012 0.2443 0.0299Q0.1484 0.0718 0.0967 0.1513Q0.045 0.2308 0.045 0.3437Q0.045 0.4575 0.0967 0.5372Q0.1484 0.6168 0.2443 0.6584Q0.3403 0.7 0.4721 0.7Q0.6057 0.7 0.7012 0.6584Q0.7966 0.6168 0.8483 0.5372Q0.9 0.4575 0.9 0.3437Q0.9 0.2308 0.8483 0.1513Q0.7966 0.0718 0.7012 0.0299Q0.6057 -0.012 0.4721 -0.012ZM0.4723 0.1568Q0.5154 0.1568 0.5496 0.169Q0.5838 0.1811 0.6077 0.2037Q0.6317 0.2263 0.6439 0.2575Q0.6561 0.2886 0.6561 0.3254V0.3638Q0.6561 0.4005 0.6439 0.4314Q0.6317 0.4623 0.6077 0.4846Q0.5838 0.5069 0.5496 0.519Q0.5154 0.5312 0.4723 0.5312Q0.4293 0.5312 0.3951 0.519Q0.3608 0.5069 0.3371 0.4846Q0.3133 0.4623 0.3011 0.4314Q0.2889 0.4005 0.2889 0.3638V0.3254Q0.2889 0.2886 0.3011 0.2575Q0.3133 0.2263 0.3371 0.2037Q0.3608 0.1811 0.3951 0.169Q0.4293 0.1568 0.4723 0.1568Z"],P:[.814,"M0.074 0V0.688H0.5741Q0.641 0.688 0.6921 0.6579Q0.7432 0.6277 0.7718 0.5741Q0.8005 0.5205 0.8005 0.4502Q0.8005 0.378 0.7713 0.3239Q0.7422 0.2698 0.6911 0.2401Q0.64 0.2105 0.5741 0.2105H0.3116V0ZM0.3116 0.3779H0.5033Q0.5404 0.3779 0.5584 0.3959Q0.5765 0.414 0.5765 0.4489Q0.5765 0.4729 0.5683 0.4884Q0.5602 0.5039 0.544 0.5119Q0.5279 0.5199 0.5033 0.5199H0.3116Z"],Q:[.945,"M0.5786 -0.131 0.4581 -0.0099Q0.456 -0.0103 0.4525 -0.0105Q0.4489 -0.0106 0.4439 -0.0106Q0.3244 -0.0106 0.2347 0.0315Q0.1449 0.0736 0.095 0.1531Q0.045 0.2326 0.045 0.344Q0.045 0.4575 0.0967 0.5372Q0.1484 0.6168 0.2442 0.6584Q0.34 0.7 0.4723 0.7Q0.6057 0.7 0.7012 0.6584Q0.7966 0.6168 0.8483 0.5372Q0.9 0.4575 0.9 0.344Q0.9 0.2296 0.847 0.1496Q0.7941 0.0696 0.6974 0.028L0.8761 -0.131ZM0.4723 0.1568Q0.5154 0.1568 0.5496 0.169Q0.5838 0.1811 0.6077 0.2037Q0.6317 0.2263 0.6439 0.2574Q0.6561 0.2885 0.6561 0.3254V0.3638Q0.6561 0.4008 0.6439 0.4315Q0.6317 0.4623 0.6077 0.4846Q0.5838 0.5069 0.5496 0.519Q0.5154 0.5312 0.4723 0.5312Q0.4293 0.5312 0.3951 0.519Q0.3608 0.5069 0.3371 0.4846Q0.3133 0.4623 0.3011 0.4315Q0.2889 0.4008 0.2889 0.3638V0.3254Q0.2889 0.2885 0.3011 0.2574Q0.3133 0.2263 0.3371 0.2037Q0.3608 0.1811 0.3951 0.169Q0.4293 0.1568 0.4723 0.1568Z"],R:[.884,"M0.074 0V0.688H0.6106Q0.6876 0.688 0.7391 0.6564Q0.7906 0.6247 0.8166 0.5734Q0.8426 0.5222 0.8426 0.4629Q0.8426 0.395 0.8119 0.3422Q0.7812 0.2894 0.7244 0.2578L0.86 0H0.5922L0.4878 0.2208H0.3116V0ZM0.3116 0.3853H0.5351Q0.5624 0.3853 0.581 0.4039Q0.5997 0.4224 0.5997 0.4545Q0.5997 0.4755 0.591 0.4906Q0.5824 0.5056 0.5681 0.5138Q0.5538 0.522 0.5351 0.522H0.3116Z"],S:[.824,"M0.4374 -0.012Q0.3549 -0.012 0.2835 -0.0015Q0.212 0.009 0.1582 0.0345Q0.1043 0.06 0.0737 0.1055Q0.043 0.151 0.043 0.22Q0.043 0.222 0.043 0.2255Q0.043 0.229 0.044 0.233H0.2735Q0.2725 0.229 0.2725 0.2255Q0.2725 0.222 0.2725 0.219Q0.2725 0.189 0.2903 0.173Q0.3082 0.157 0.3404 0.1515Q0.3726 0.146 0.4142 0.146Q0.4307 0.146 0.4487 0.1465Q0.4666 0.147 0.4836 0.1495Q0.5006 0.152 0.5143 0.157Q0.528 0.162 0.5362 0.1705Q0.5445 0.179 0.5445 0.192Q0.5445 0.2104 0.524 0.2207Q0.5034 0.2311 0.4684 0.2375Q0.4333 0.2439 0.3899 0.2496Q0.3466 0.2553 0.2999 0.2639Q0.2532 0.2724 0.2098 0.2871Q0.1665 0.3018 0.1314 0.3262Q0.0963 0.3507 0.0758 0.3884Q0.0553 0.4262 0.0553 0.48Q0.0553 0.54 0.0844 0.582Q0.1136 0.624 0.1638 0.65Q0.214 0.676 0.2788 0.688Q0.3436 0.7 0.4142 0.7Q0.4864 0.7 0.5499 0.6881Q0.6134 0.6763 0.6621 0.6509Q0.7108 0.6256 0.7386 0.5852Q0.7665 0.5449 0.7668 0.488V0.476H0.5394V0.48Q0.5394 0.4993 0.5278 0.515Q0.5162 0.5306 0.4907 0.5403Q0.4651 0.55 0.4235 0.55Q0.382 0.55 0.3541 0.544Q0.3262 0.538 0.3127 0.5275Q0.2992 0.517 0.2992 0.505Q0.2992 0.4866 0.3197 0.4759Q0.3402 0.4652 0.3753 0.4588Q0.4104 0.4524 0.4538 0.4467Q0.4971 0.441 0.5438 0.4331Q0.5905 0.4252 0.6338 0.4116Q0.6772 0.3979 0.7123 0.3744Q0.7474 0.351 0.7679 0.3154Q0.7884 0.2798 0.7884 0.228Q0.7884 0.143 0.7425 0.09Q0.6966 0.037 0.6172 0.0125Q0.5378 -0.012 0.4374 -0.012Z"],T:[.821,"M0.2912 0V0.5037H0.023V0.688H0.7968V0.5037H0.5289V0Z"],U:[.933,"M0.4663 -0.012Q0.3365 -0.012 0.2495 0.025Q0.1624 0.062 0.1182 0.1341Q0.074 0.2063 0.074 0.3116V0.688H0.3116V0.3197Q0.3116 0.2448 0.3516 0.2012Q0.3915 0.1575 0.4659 0.1575Q0.541 0.1575 0.5811 0.2012Q0.6212 0.2448 0.6212 0.3197V0.688H0.8588V0.3116Q0.8588 0.2063 0.8148 0.1341Q0.7708 0.062 0.6834 0.025Q0.596 -0.012 0.4663 -0.012Z"],V:[.88,"M0.3135 0 0.0112 0.688H0.2716L0.3864 0.3886Q0.3923 0.3743 0.4019 0.347Q0.4114 0.3198 0.4222 0.2896Q0.4329 0.2593 0.4408 0.2344H0.4482Q0.4555 0.2567 0.4654 0.2856Q0.4753 0.3145 0.4854 0.3423Q0.4954 0.37 0.5026 0.3886L0.6191 0.688H0.8688L0.5669 0Z"],W:[1.147,"M0.1922 0 0.005 0.688H0.2491L0.3232 0.387Q0.3284 0.3687 0.3326 0.3481Q0.3369 0.3274 0.3409 0.3085Q0.3449 0.2897 0.3473 0.2769H0.3532Q0.3552 0.2872 0.358 0.3013Q0.3608 0.3154 0.3637 0.3303Q0.3665 0.3452 0.3699 0.3601Q0.3734 0.375 0.376 0.387L0.4472 0.688H0.7183L0.7903 0.387Q0.7942 0.3718 0.7983 0.352Q0.8025 0.3321 0.8065 0.312Q0.8105 0.2919 0.8135 0.2769H0.8194Q0.8214 0.2882 0.8245 0.3023Q0.8277 0.3164 0.8306 0.3313Q0.8336 0.3462 0.8371 0.3606Q0.8405 0.375 0.8432 0.387L0.9164 0.688H1.1422L0.955 0H0.6857L0.5979 0.3636Q0.5946 0.3792 0.5903 0.3963Q0.586 0.4135 0.5826 0.429Q0.5792 0.4444 0.5769 0.4542H0.571Q0.568 0.4422 0.5641 0.4257Q0.5603 0.4091 0.5566 0.3929Q0.553 0.3767 0.55 0.3636L0.4615 0Z"],X:[.895,"M0.0091 0 0.3076 0.3582 0.037 0.688H0.3372L0.4611 0.5203H0.4676L0.5976 0.688H0.8734L0.6011 0.3643L0.899 0H0.599L0.4483 0.2012H0.4411L0.2866 0Z"],Y:[.898,"M0.3312 0V0.2696L0.0134 0.688H0.2898L0.4519 0.4571H0.4578L0.6199 0.688H0.8846L0.5688 0.2696V0Z"],Z:[.821,"M0.024 0V0.071L0.3942 0.5192H0.0518V0.688H0.7809V0.617L0.4101 0.1688H0.7902V0Z"],"0":[.759,"M0.3801 -0.012Q0.2823 -0.012 0.2166 0.0141Q0.151 0.0403 0.1126 0.0879Q0.0741 0.1356 0.0576 0.2007Q0.041 0.2659 0.041 0.344Q0.041 0.4221 0.0576 0.4873Q0.0741 0.5524 0.1122 0.6001Q0.1504 0.6477 0.216 0.6739Q0.2816 0.7 0.3794 0.7Q0.4776 0.7 0.5431 0.6739Q0.6085 0.6477 0.6468 0.6001Q0.685 0.5524 0.7016 0.4873Q0.7182 0.4221 0.7182 0.344Q0.7182 0.2659 0.7016 0.2007Q0.685 0.1356 0.6471 0.0879Q0.6092 0.0403 0.5437 0.0141Q0.4782 -0.012 0.3801 -0.012ZM0.3801 0.1268Q0.4253 0.1268 0.4514 0.1468Q0.4776 0.1667 0.4885 0.2079Q0.4994 0.2491 0.4994 0.3123V0.378Q0.4994 0.4416 0.4885 0.4823Q0.4776 0.523 0.4514 0.5424Q0.4253 0.5618 0.3801 0.5618Q0.3355 0.5618 0.309 0.5424Q0.2826 0.523 0.2712 0.4823Q0.2598 0.4416 0.2598 0.378V0.3123Q0.2598 0.2491 0.2712 0.2079Q0.2826 0.1667 0.309 0.1468Q0.3355 0.1268 0.3801 0.1268Z"],"1":[.708,"M0.0826 0V0.163H0.2808V0.465H0.0826V0.581Q0.1373 0.584 0.1994 0.6Q0.2616 0.616 0.3209 0.64Q0.3802 0.664 0.4256 0.689H0.4958V0.163H0.6797V0Z"],"2":[.758,"M0.049 0V0.0486Q0.049 0.0951 0.0718 0.1342Q0.0946 0.1733 0.1325 0.2068Q0.1703 0.2403 0.215 0.2705Q0.2597 0.3007 0.3044 0.3303Q0.3496 0.3603 0.3894 0.3847Q0.4292 0.409 0.454 0.4334Q0.4789 0.4578 0.4789 0.486Q0.4789 0.5056 0.468 0.5218Q0.4571 0.538 0.4338 0.5475Q0.4105 0.5571 0.3712 0.5571Q0.335 0.5571 0.3097 0.5451Q0.2844 0.5331 0.2709 0.5122Q0.2575 0.4914 0.2575 0.465V0.445H0.052Q0.051 0.451 0.051 0.4565Q0.051 0.462 0.051 0.467Q0.051 0.538 0.0889 0.59Q0.1269 0.642 0.2029 0.671Q0.279 0.7 0.3934 0.7Q0.4646 0.7 0.5213 0.6865Q0.578 0.6729 0.6182 0.6464Q0.6585 0.6198 0.6799 0.5812Q0.7012 0.5426 0.7012 0.493Q0.7012 0.4457 0.6778 0.4068Q0.6544 0.3679 0.6151 0.3349Q0.5758 0.302 0.5288 0.2736Q0.4817 0.2452 0.4334 0.2193Q0.4158 0.2097 0.3996 0.2008Q0.3833 0.1919 0.3705 0.1853Q0.3578 0.1787 0.35 0.1741H0.7099V0Z"],"3":[.76,"M0.3817 -0.012Q0.2657 -0.012 0.1902 0.0153Q0.1146 0.0426 0.0783 0.0883Q0.042 0.1339 0.042 0.1886V0.2096H0.2449V0.1906Q0.2449 0.1633 0.2749 0.1454Q0.3048 0.1276 0.3668 0.1276Q0.4382 0.1276 0.4673 0.1523Q0.4964 0.177 0.4964 0.217Q0.4964 0.2407 0.4847 0.2559Q0.4729 0.2711 0.4539 0.2788Q0.4349 0.2864 0.4117 0.2864H0.3214V0.4146H0.3931Q0.4163 0.4146 0.4353 0.4222Q0.4544 0.4299 0.4661 0.4453Q0.4778 0.4606 0.4778 0.484Q0.4778 0.505 0.4656 0.5227Q0.4534 0.5404 0.4287 0.551Q0.4041 0.5617 0.3668 0.5617Q0.338 0.5617 0.3141 0.5525Q0.2902 0.5434 0.2763 0.5287Q0.2624 0.514 0.2624 0.497V0.4844H0.0678V0.512Q0.0678 0.564 0.105 0.6065Q0.1421 0.649 0.2132 0.6745Q0.2843 0.7 0.3864 0.7Q0.4867 0.7 0.5555 0.6751Q0.6243 0.6503 0.6598 0.6081Q0.6952 0.5659 0.6952 0.513Q0.6952 0.4771 0.6805 0.4464Q0.6658 0.4157 0.6397 0.3939Q0.6137 0.372 0.5792 0.361V0.357Q0.6452 0.3416 0.6818 0.2971Q0.7184 0.2526 0.7184 0.187Q0.7177 0.132 0.6814 0.087Q0.6451 0.042 0.5709 0.015Q0.4967 -0.012 0.3817 -0.012Z"],"4":[.764,"M0.413 0V0.1384H0.023V0.2951Q0.0611 0.3425 0.1027 0.4073Q0.1443 0.4722 0.1821 0.5477Q0.2199 0.6233 0.2457 0.7H0.4699Q0.4652 0.6676 0.445 0.6256Q0.4248 0.5836 0.3946 0.537Q0.3644 0.4903 0.3288 0.4448Q0.2933 0.3993 0.2575 0.3594Q0.2216 0.3196 0.1894 0.2906H0.413V0.4304Q0.428 0.4484 0.4457 0.4744Q0.4634 0.5004 0.4807 0.5292Q0.498 0.558 0.5116 0.5855Q0.5252 0.613 0.5321 0.634H0.6261V0.2906H0.7413V0.1384H0.6261V0Z"],"5":[.76,"M0.3916 -0.012Q0.2756 -0.012 0.1973 0.0175Q0.1189 0.047 0.0789 0.0995Q0.039 0.152 0.039 0.222H0.2419Q0.2432 0.1934 0.2584 0.1721Q0.2736 0.1507 0.3017 0.1393Q0.3299 0.1279 0.3694 0.1279Q0.4101 0.1279 0.4387 0.1401Q0.4674 0.1524 0.4826 0.175Q0.4978 0.1977 0.4978 0.2293Q0.4978 0.2612 0.4826 0.2839Q0.4674 0.3066 0.4387 0.3188Q0.4101 0.331 0.3697 0.331Q0.3386 0.331 0.3158 0.3239Q0.293 0.3168 0.278 0.3056Q0.2631 0.2944 0.2539 0.281L0.0735 0.303L0.107 0.688H0.6591V0.5161H0.2707L0.2608 0.4134Q0.271 0.4198 0.2962 0.4304Q0.3214 0.4411 0.3585 0.4501Q0.3957 0.459 0.441 0.459Q0.5262 0.459 0.5883 0.4316Q0.6505 0.4043 0.6845 0.3521Q0.7184 0.2999 0.7184 0.225Q0.7184 0.1581 0.6785 0.1044Q0.6386 0.0507 0.5653 0.0194Q0.4921 -0.012 0.3916 -0.012Z"],"6":[.762,"M0.387 -0.012Q0.3011 -0.012 0.2365 0.0085Q0.1718 0.029 0.1284 0.0705Q0.085 0.112 0.063 0.176Q0.041 0.24 0.041 0.327Q0.041 0.427 0.063 0.498Q0.085 0.569 0.1284 0.6135Q0.1718 0.658 0.2365 0.679Q0.3011 0.7 0.387 0.7Q0.4818 0.7 0.5532 0.6735Q0.6246 0.647 0.6651 0.5955Q0.7055 0.544 0.7055 0.468H0.5019Q0.5019 0.4997 0.4879 0.5206Q0.4738 0.5414 0.4486 0.5516Q0.4235 0.5618 0.39 0.5618Q0.3391 0.5618 0.3117 0.5428Q0.2842 0.5239 0.274 0.4853Q0.2638 0.4468 0.2638 0.387Q0.2899 0.4066 0.3211 0.418Q0.3524 0.4293 0.3845 0.4341Q0.4166 0.439 0.4427 0.439Q0.5216 0.439 0.5857 0.415Q0.6498 0.391 0.6878 0.344Q0.7257 0.297 0.7257 0.228Q0.7257 0.151 0.684 0.0975Q0.6422 0.044 0.5661 0.016Q0.4901 -0.012 0.387 -0.012ZM0.3857 0.1268Q0.4241 0.1268 0.4516 0.1375Q0.479 0.1482 0.4937 0.1691Q0.5084 0.1899 0.5084 0.2203Q0.5084 0.2516 0.4937 0.2724Q0.479 0.2931 0.4517 0.3041Q0.4245 0.3152 0.3861 0.3152Q0.3487 0.3152 0.3212 0.3043Q0.2938 0.2934 0.2791 0.2729Q0.2644 0.2524 0.2644 0.221Q0.2644 0.1906 0.2789 0.1696Q0.2934 0.1486 0.3209 0.1377Q0.3483 0.1268 0.3857 0.1268Z"],"7":[.723,"M0.1689 0Q0.1689 0.071 0.1878 0.1397Q0.2066 0.2084 0.2406 0.2732Q0.2746 0.3381 0.3208 0.3983Q0.367 0.4584 0.4211 0.5134H0.029V0.688H0.7018V0.5944Q0.658 0.5474 0.6163 0.4979Q0.5745 0.4484 0.5384 0.3966Q0.5023 0.3447 0.4753 0.29Q0.4482 0.2354 0.433 0.1777Q0.4178 0.12 0.4178 0.059V0Z"],"8":[.77,"M0.3845 -0.012Q0.2795 -0.012 0.2018 0.011Q0.1242 0.034 0.0816 0.079Q0.0391 0.124 0.0391 0.189Q0.0391 0.251 0.0742 0.2873Q0.1093 0.3236 0.166 0.349Q0.1077 0.3864 0.0881 0.4202Q0.0686 0.454 0.0686 0.497Q0.0686 0.563 0.1108 0.608Q0.153 0.653 0.225 0.6765Q0.297 0.7 0.3845 0.7Q0.4726 0.7 0.5444 0.6765Q0.6163 0.653 0.6587 0.608Q0.7011 0.563 0.7011 0.497Q0.7011 0.4533 0.6814 0.4195Q0.6616 0.3857 0.6037 0.349Q0.6614 0.3236 0.6962 0.2873Q0.731 0.251 0.731 0.189Q0.731 0.124 0.6881 0.079Q0.6452 0.034 0.5676 0.011Q0.4901 -0.012 0.3845 -0.012ZM0.3845 0.1268Q0.444 0.1268 0.4765 0.1472Q0.5089 0.1676 0.5089 0.2056Q0.5089 0.2441 0.4759 0.2643Q0.443 0.2844 0.3845 0.2844Q0.3264 0.2844 0.2941 0.2643Q0.2618 0.2441 0.2618 0.2056Q0.2618 0.1676 0.2935 0.1472Q0.3253 0.1268 0.3845 0.1268ZM0.3845 0.4166Q0.443 0.4166 0.4759 0.435Q0.5089 0.4535 0.5089 0.489Q0.5089 0.5249 0.4765 0.5433Q0.444 0.5618 0.3845 0.5618Q0.3253 0.5618 0.2935 0.5433Q0.2618 0.5249 0.2618 0.489Q0.2618 0.4535 0.2941 0.435Q0.3264 0.4166 0.3845 0.4166Z"],"9":[.762,"M0.3747 -0.012Q0.2809 -0.012 0.209 0.0145Q0.1371 0.041 0.0966 0.0925Q0.0562 0.144 0.0562 0.22H0.2598Q0.2598 0.1886 0.2739 0.1676Q0.2879 0.1466 0.3133 0.1364Q0.3386 0.1262 0.3717 0.1262Q0.423 0.1262 0.4502 0.1453Q0.4775 0.1645 0.4877 0.2032Q0.498 0.2418 0.498 0.301Q0.4728 0.2817 0.4411 0.2702Q0.4093 0.2587 0.3777 0.2539Q0.3462 0.249 0.319 0.249Q0.2402 0.249 0.176 0.273Q0.1119 0.297 0.0739 0.3445Q0.036 0.392 0.036 0.46Q0.036 0.537 0.0778 0.5905Q0.1195 0.644 0.1956 0.672Q0.2716 0.7 0.3747 0.7Q0.4606 0.7 0.5252 0.6795Q0.5899 0.659 0.6333 0.6175Q0.6767 0.576 0.6987 0.512Q0.7207 0.448 0.7207 0.361Q0.7207 0.261 0.6987 0.19Q0.6767 0.119 0.6333 0.0745Q0.5899 0.03 0.5252 0.009Q0.4606 -0.012 0.3747 -0.012ZM0.3753 0.3728Q0.4137 0.3728 0.4408 0.3835Q0.4679 0.3942 0.4826 0.4151Q0.4973 0.4359 0.4973 0.4663Q0.4973 0.4976 0.4826 0.5184Q0.4679 0.5391 0.441 0.5501Q0.414 0.5612 0.3756 0.5612Q0.3382 0.5612 0.3105 0.5503Q0.2827 0.5394 0.268 0.5189Q0.2533 0.4984 0.2533 0.467Q0.2533 0.4366 0.2678 0.4156Q0.2824 0.3946 0.3098 0.3837Q0.3372 0.3728 0.3753 0.3728Z"],".":[.364,"M0.0604 0V0.2035H0.3037V0Z"],",":[.364,"M0.0604 -0.1971V-0.107Q0.0873 -0.105 0.1133 -0.0905Q0.1394 -0.076 0.1565 -0.052Q0.1736 -0.028 0.1736 0H0.0604V0.2035H0.3037V0.023Q0.3037 -0.0501 0.2697 -0.0971Q0.2358 -0.144 0.1802 -0.1681Q0.1247 -0.1921 0.0604 -0.1971Z"],"!":[.37,"M0.1037 0.2626 0.0614 0.688H0.309L0.2664 0.2626ZM0.0661 0V0.1984H0.3044V0Z"],"?":[.695,"M0.249 0.2588V0.3037Q0.249 0.321 0.261 0.3364Q0.2731 0.3518 0.2921 0.3661Q0.311 0.3805 0.3322 0.3948Q0.3534 0.4092 0.3723 0.4241Q0.3913 0.4389 0.4034 0.4558Q0.4154 0.4726 0.4154 0.492Q0.4154 0.5066 0.4098 0.5188Q0.4042 0.531 0.3937 0.5394Q0.3831 0.5478 0.3676 0.5523Q0.3522 0.5569 0.332 0.5569Q0.303 0.5569 0.2844 0.5502Q0.2658 0.5435 0.2557 0.5322Q0.2456 0.5208 0.2417 0.5068Q0.2377 0.4927 0.2377 0.478Q0.2377 0.471 0.238 0.4645Q0.2384 0.458 0.2394 0.451H0.0387Q0.0371 0.461 0.0361 0.47Q0.0351 0.479 0.0351 0.489Q0.0351 0.528 0.0503 0.561Q0.0656 0.594 0.0939 0.6195Q0.1222 0.645 0.1617 0.663Q0.2011 0.681 0.249 0.6905Q0.2969 0.7 0.3516 0.7Q0.4046 0.7 0.4505 0.6915Q0.4964 0.6829 0.5327 0.6667Q0.569 0.6505 0.5949 0.6264Q0.6207 0.6024 0.6346 0.5712Q0.6486 0.54 0.6486 0.5024Q0.6486 0.4684 0.6345 0.4422Q0.6204 0.416 0.598 0.395Q0.5756 0.374 0.5509 0.3575Q0.5262 0.341 0.5038 0.3274Q0.4814 0.3137 0.4673 0.3007Q0.4532 0.2877 0.4532 0.2747V0.2588ZM0.2338 0V0.1984H0.4721V0Z"],"&":[1.002,"M0.4723 -0.012Q0.3321 -0.012 0.2426 0.0137Q0.1531 0.0394 0.1109 0.0851Q0.0686 0.1308 0.0686 0.192Q0.0686 0.253 0.1044 0.297Q0.1403 0.3409 0.2027 0.357V0.361Q0.1562 0.3757 0.124 0.4149Q0.0918 0.454 0.0918 0.503Q0.0918 0.5592 0.1336 0.6039Q0.1753 0.6486 0.2583 0.6743Q0.3414 0.7 0.4656 0.7Q0.5873 0.7 0.6739 0.6758Q0.7606 0.6516 0.8063 0.6094Q0.852 0.5672 0.852 0.512V0.487H0.6456L0.6452 0.4991Q0.6442 0.5161 0.6262 0.5291Q0.6081 0.5421 0.573 0.5493Q0.5379 0.5564 0.4842 0.5564Q0.439 0.5564 0.4064 0.5504Q0.3739 0.5444 0.3534 0.5333Q0.3329 0.5223 0.323 0.5076Q0.3131 0.4929 0.3131 0.475Q0.3131 0.4543 0.3247 0.4406Q0.3363 0.4269 0.3553 0.4207Q0.3744 0.4146 0.3956 0.4146H0.5316V0.2864H0.3704Q0.3482 0.2864 0.3296 0.2788Q0.3111 0.2711 0.3 0.2559Q0.2889 0.2407 0.2889 0.217Q0.2889 0.1907 0.3067 0.1717Q0.3246 0.1526 0.3649 0.1421Q0.4052 0.1316 0.4713 0.1316Q0.5392 0.1316 0.5772 0.1432Q0.6151 0.1549 0.6304 0.1748Q0.6456 0.1946 0.6456 0.218V0.4146H0.9994V0.2864H0.8528V0.222Q0.8528 0.151 0.8143 0.098Q0.7759 0.045 0.6922 0.0165Q0.6085 -0.012 0.4723 -0.012Z"],"\xB0":[.4,"M0.1996 0.3994Q0.1587 0.3994 0.1246 0.4194Q0.0906 0.4394 0.0705 0.474Q0.0504 0.5085 0.05 0.5495Q0.05 0.5907 0.07 0.6249Q0.09 0.659 0.1246 0.6795Q0.1592 0.7 0.2 0.7Q0.2419 0.7 0.2757 0.6794Q0.3096 0.6589 0.3301 0.625Q0.3506 0.5911 0.3506 0.5492Q0.3506 0.5084 0.3301 0.4739Q0.3095 0.4394 0.2755 0.4194Q0.2416 0.3994 0.1996 0.3994ZM0.1995 0.4883Q0.2253 0.4883 0.2432 0.506Q0.261 0.5238 0.261 0.5488Q0.261 0.5747 0.2428 0.5925Q0.2247 0.6104 0.1992 0.6104Q0.1746 0.6104 0.1568 0.5926Q0.1389 0.5748 0.1389 0.549Q0.1389 0.524 0.1567 0.5061Q0.1744 0.4883 0.1995 0.4883Z"],"%":[1.106,"M0.2552 0 0.7369 0.687H0.853L0.3732 0ZM0.2574 0.342Q0.1841 0.342 0.1388 0.3651Q0.0935 0.3883 0.0722 0.4289Q0.051 0.4696 0.051 0.5206Q0.051 0.5727 0.0722 0.6132Q0.0935 0.6537 0.1388 0.6769Q0.1841 0.7 0.2574 0.7Q0.3307 0.7 0.3763 0.6769Q0.422 0.6537 0.4427 0.6132Q0.4634 0.5727 0.4634 0.5206Q0.4634 0.4696 0.4427 0.4289Q0.422 0.3883 0.3763 0.3651Q0.3307 0.342 0.2574 0.342ZM0.2574 0.4231Q0.2962 0.4231 0.312 0.4478Q0.3279 0.4725 0.3279 0.5088V0.5332Q0.3279 0.5575 0.3211 0.577Q0.3144 0.5965 0.2988 0.6077Q0.2832 0.6189 0.2574 0.6189Q0.219 0.6189 0.2028 0.5944Q0.1865 0.5699 0.1865 0.5332V0.5088Q0.1865 0.4725 0.2028 0.4478Q0.219 0.4231 0.2574 0.4231ZM0.8502 -0.012Q0.7769 -0.012 0.7316 0.0111Q0.6863 0.0343 0.665 0.0749Q0.6438 0.1156 0.6438 0.1666Q0.6438 0.2187 0.665 0.2592Q0.6863 0.2997 0.7319 0.3229Q0.7775 0.346 0.8508 0.346Q0.9242 0.346 0.9695 0.3229Q1.0148 0.2997 1.0355 0.2592Q1.0562 0.2187 1.0562 0.1666Q1.0562 0.1156 1.0355 0.0749Q1.0148 0.0343 0.9691 0.0111Q0.9235 -0.012 0.8502 -0.012ZM0.8502 0.0691Q0.889 0.0691 0.9048 0.0938Q0.9207 0.1185 0.9207 0.1548V0.1792Q0.9207 0.2035 0.9139 0.2227Q0.9072 0.2419 0.8916 0.2534Q0.876 0.2649 0.8502 0.2649Q0.8118 0.2649 0.7956 0.2404Q0.7793 0.2159 0.7793 0.1792V0.1548Q0.7793 0.1185 0.7956 0.0938Q0.8118 0.0691 0.8502 0.0691Z"],"-":[.386,"M0.0464 0.1915V0.3585H0.3397V0.1915Z"],"+":[.718,"M0.2928 0V0.207H0.0769V0.339H0.2928V0.5459H0.4248V0.339H0.6407V0.207H0.4248V0Z"],"/":[.308,"M0 -0.048 0.1805 0.736H0.3079L0.1274 -0.048Z"]},n:{A:[.556,"M0.0011 0 0.1501 0.688H0.4062L0.5552 0H0.3578L0.3423 0.1006H0.2077L0.1931 0ZM0.2314 0.2528H0.3196L0.2974 0.4022Q0.2961 0.4115 0.2942 0.4267Q0.2923 0.4419 0.29 0.4604Q0.2877 0.479 0.2849 0.4975Q0.2822 0.516 0.28 0.5309H0.2711Q0.2688 0.512 0.2659 0.4886Q0.263 0.4651 0.26 0.4424Q0.2571 0.4197 0.2536 0.4022Z"],B:[.527,"M0.0436 0V0.688H0.3217Q0.3755 0.688 0.4163 0.6687Q0.4571 0.6495 0.4799 0.6128Q0.5028 0.5762 0.5028 0.5217Q0.5028 0.4779 0.4895 0.4464Q0.4762 0.4148 0.4533 0.3937Q0.4304 0.3725 0.4012 0.359V0.355Q0.4327 0.3443 0.4582 0.3262Q0.4837 0.308 0.499 0.2766Q0.5143 0.2452 0.5143 0.1955Q0.5143 0.1361 0.4882 0.0919Q0.4621 0.0478 0.4162 0.0239Q0.3703 0 0.3116 0ZM0.227 0.16H0.2876Q0.3053 0.16 0.3166 0.176Q0.3279 0.192 0.3279 0.224Q0.3279 0.239 0.3227 0.2515Q0.3176 0.264 0.3083 0.271Q0.2991 0.278 0.2876 0.278H0.227ZM0.227 0.42H0.2806Q0.293 0.42 0.3022 0.4275Q0.3114 0.435 0.3161 0.449Q0.3208 0.463 0.3208 0.484Q0.3208 0.506 0.3094 0.5215Q0.298 0.537 0.2806 0.537H0.227Z"],C:[.541,"M0.2857 -0.012Q0.1973 -0.012 0.1411 0.0262Q0.0848 0.0644 0.0582 0.1435Q0.0316 0.2225 0.0316 0.3449Q0.0316 0.5272 0.0966 0.614Q0.1616 0.7009 0.2893 0.7009Q0.3615 0.7009 0.4114 0.6719Q0.4613 0.6428 0.4876 0.5777Q0.5138 0.5126 0.5138 0.405H0.3341Q0.3341 0.4495 0.3304 0.4803Q0.3267 0.5111 0.315 0.5266Q0.3032 0.5422 0.2802 0.5422Q0.2556 0.5422 0.2427 0.5275Q0.2299 0.5129 0.2258 0.4841Q0.2218 0.4552 0.2218 0.4118V0.2762Q0.2218 0.2319 0.2263 0.2031Q0.2309 0.1742 0.2437 0.16Q0.2565 0.1458 0.2809 0.1458Q0.3043 0.1458 0.3167 0.1608Q0.3291 0.1758 0.3338 0.2057Q0.3384 0.2355 0.3384 0.279H0.5138Q0.5138 0.1752 0.4878 0.1111Q0.4617 0.0469 0.411 0.0175Q0.3603 -0.012 0.2857 -0.012Z"],D:[.537,"M0.0436 0V0.688H0.2772Q0.3647 0.688 0.4143 0.6514Q0.4639 0.6149 0.4848 0.5398Q0.5057 0.4647 0.5057 0.3467Q0.5057 0.2297 0.4839 0.1527Q0.4621 0.0758 0.4116 0.0379Q0.3612 0 0.2736 0ZM0.2306 0.1587H0.2633Q0.2805 0.1587 0.2914 0.1656Q0.3022 0.1725 0.3071 0.1874Q0.3121 0.2024 0.3138 0.2255Q0.3155 0.2486 0.3155 0.28V0.3946Q0.3155 0.4269 0.3138 0.4518Q0.3121 0.4766 0.3071 0.4938Q0.3022 0.5111 0.2914 0.5202Q0.2805 0.5293 0.2633 0.5293H0.2306Z"],E:[.489,"M0.0439 0V0.688H0.46V0.5293H0.2309V0.428H0.4221V0.27H0.2309V0.1587H0.4652V0Z"],F:[.43,"M0.0436 0V0.688H0.4215V0.5293H0.2306V0.3996H0.3844V0.2398H0.2306V0Z"],G:[.574,"M0.2699 -0.012Q0.1561 -0.012 0.0938 0.0758Q0.0316 0.1635 0.0316 0.344Q0.0316 0.4665 0.0617 0.545Q0.0918 0.6236 0.1503 0.6618Q0.2088 0.7 0.2947 0.7Q0.3533 0.7 0.398 0.6839Q0.4427 0.6679 0.4733 0.6354Q0.504 0.6029 0.5198 0.5539Q0.5356 0.5049 0.5356 0.439H0.3559Q0.3559 0.4601 0.3535 0.4786Q0.351 0.497 0.3437 0.5113Q0.3365 0.5256 0.3242 0.5339Q0.3118 0.5422 0.2912 0.5422Q0.2692 0.5422 0.2553 0.5339Q0.2414 0.5256 0.234 0.5096Q0.2266 0.4935 0.2242 0.4689Q0.2218 0.4444 0.2218 0.4118V0.2762Q0.2218 0.2316 0.2272 0.2028Q0.2326 0.174 0.248 0.1599Q0.2634 0.1458 0.293 0.1458Q0.3182 0.1458 0.3325 0.159Q0.3467 0.1722 0.3531 0.1936Q0.3595 0.2149 0.3595 0.2391V0.244H0.2831V0.384H0.5356V0H0.4395L0.4282 0.0644Q0.4142 0.0429 0.3933 0.0258Q0.3724 0.0087 0.3423 -0.0017Q0.3122 -0.012 0.2699 -0.012Z"],H:[.547,"M0.0436 0V0.688H0.2306V0.4281H0.3161V0.688H0.5031V0H0.3161V0.2691H0.2306V0Z"],I:[.274,"M0.0436 0V0.688H0.2306V0Z"],J:[.476,"M0.2185 -0.012Q0.1564 -0.012 0.1085 0.0082Q0.0606 0.0284 0.0337 0.074Q0.0069 0.1197 0.0069 0.1952V0.2426H0.1871V0.2042Q0.1871 0.1768 0.1934 0.1613Q0.1998 0.1458 0.2205 0.1458Q0.2421 0.1458 0.2484 0.1613Q0.2548 0.1768 0.2548 0.2042V0.688H0.4418V0.1961Q0.4418 0.1206 0.4123 0.0745Q0.3827 0.0284 0.3322 0.0082Q0.2816 -0.012 0.2185 -0.012Z"],K:[.544,"M0.0436 0V0.688H0.2306V0.4092L0.3441 0.688H0.542L0.4077 0.3871L0.547 0H0.3406L0.2805 0.223L0.2306 0.1619V0Z"],L:[.457,"M0.0436 0V0.688H0.2306V0.1599H0.4458V0Z"],M:[.733,"M0.0436 0V0.688H0.3015L0.3412 0.4451Q0.3443 0.4258 0.3487 0.3967Q0.3531 0.3676 0.358 0.3376Q0.3629 0.3075 0.3663 0.2837H0.3761Q0.3793 0.3031 0.3837 0.3313Q0.3881 0.3596 0.3925 0.3893Q0.3969 0.4191 0.4002 0.4442L0.4382 0.688H0.6895V0H0.5125V0.2033Q0.5125 0.2558 0.5144 0.3005Q0.5162 0.3453 0.5181 0.3783Q0.5199 0.4114 0.5199 0.4266H0.511Q0.5089 0.4137 0.5056 0.3961Q0.5024 0.3785 0.4995 0.3623Q0.4966 0.3461 0.4942 0.3351L0.4365 0H0.2948L0.237 0.3351Q0.2356 0.3461 0.2322 0.3623Q0.2288 0.3785 0.2261 0.3961Q0.2233 0.4137 0.2211 0.4265H0.2122Q0.2141 0.4015 0.2156 0.3639Q0.217 0.3264 0.2179 0.2844Q0.2189 0.2424 0.2189 0.2033V0Z"],N:[.551,"M0.0436 0V0.688H0.2208L0.298 0.4768Q0.3016 0.4659 0.3063 0.4541Q0.311 0.4422 0.3158 0.429Q0.3205 0.4157 0.3241 0.4019L0.3291 0.4022Q0.329 0.4212 0.329 0.4402Q0.329 0.4592 0.329 0.4768V0.688H0.5076V0H0.3295L0.2505 0.2151Q0.2433 0.2351 0.2376 0.2556Q0.2318 0.2761 0.2262 0.2956L0.2212 0.2954Q0.2213 0.2755 0.2213 0.2547Q0.2213 0.2339 0.2213 0.2151V0Z"],O:[.583,"M0.2916 -0.012Q0.2042 -0.012 0.1467 0.0244Q0.0892 0.0608 0.0604 0.1394Q0.0316 0.2181 0.0316 0.344Q0.0316 0.4701 0.0604 0.5486Q0.0892 0.6272 0.1467 0.6636Q0.2042 0.7 0.2916 0.7Q0.3792 0.7 0.4372 0.6636Q0.4951 0.6272 0.5235 0.5486Q0.5518 0.4701 0.5518 0.344Q0.5518 0.2181 0.5235 0.1394Q0.4951 0.0608 0.4372 0.0244Q0.3792 -0.012 0.2916 -0.012ZM0.2916 0.1458Q0.3142 0.1458 0.3278 0.1551Q0.3415 0.1644 0.3488 0.1813Q0.3561 0.1983 0.3588 0.2224Q0.3616 0.2466 0.3616 0.2762V0.4118Q0.3616 0.4414 0.3588 0.4651Q0.3561 0.4888 0.3488 0.5062Q0.3415 0.5236 0.3278 0.5329Q0.3142 0.5422 0.2916 0.5422Q0.2691 0.5422 0.2554 0.5329Q0.2418 0.5236 0.2345 0.5062Q0.2273 0.4888 0.2245 0.4651Q0.2218 0.4414 0.2218 0.4118V0.2762Q0.2218 0.2466 0.2245 0.2224Q0.2273 0.1983 0.2345 0.1813Q0.2418 0.1644 0.2554 0.1551Q0.2691 0.1458 0.2916 0.1458Z"],P:[.51,"M0.0436 0V0.688H0.3198Q0.3848 0.688 0.4254 0.6594Q0.466 0.6308 0.4846 0.5788Q0.5032 0.5268 0.5032 0.4569Q0.5032 0.385 0.4832 0.3307Q0.4632 0.2764 0.4222 0.2456Q0.3812 0.2148 0.3172 0.2148H0.2306V0ZM0.2306 0.3651H0.2754Q0.2987 0.3651 0.3068 0.3898Q0.315 0.4145 0.315 0.4513Q0.315 0.4762 0.3119 0.4953Q0.3089 0.5144 0.3001 0.5251Q0.2913 0.5357 0.2754 0.5357H0.2306Z"],Q:[.583,"M0.3662 -0.131 0.2941 -0.0116Q0.2927 -0.0117 0.2913 -0.0117Q0.2898 -0.0118 0.2884 -0.0118Q0.2021 -0.0118 0.1453 0.0248Q0.0885 0.0614 0.0601 0.14Q0.0316 0.2186 0.0316 0.344Q0.0316 0.4701 0.0604 0.5486Q0.0892 0.6272 0.1467 0.6636Q0.2042 0.7 0.2916 0.7Q0.3792 0.7 0.4372 0.6636Q0.4951 0.6272 0.5235 0.5486Q0.5518 0.4701 0.5518 0.344Q0.5518 0.227 0.527 0.1516Q0.5023 0.0762 0.4525 0.0361L0.5567 -0.131ZM0.2916 0.1458Q0.3142 0.1458 0.3278 0.1551Q0.3415 0.1644 0.3488 0.1813Q0.3561 0.1983 0.3588 0.2224Q0.3616 0.2466 0.3616 0.2762V0.4118Q0.3616 0.4414 0.3588 0.4651Q0.3561 0.4888 0.3488 0.5062Q0.3415 0.5236 0.3278 0.5329Q0.3142 0.5422 0.2916 0.5422Q0.2691 0.5422 0.2554 0.5329Q0.2418 0.5236 0.2345 0.5062Q0.2273 0.4888 0.2245 0.4651Q0.2218 0.4414 0.2218 0.4118V0.2762Q0.2218 0.2466 0.2245 0.2224Q0.2273 0.1983 0.2345 0.1813Q0.2418 0.1644 0.2554 0.1551Q0.2691 0.1458 0.2916 0.1458Z"],R:[.537,"M0.0436 0V0.688H0.3117Q0.3887 0.688 0.4326 0.6597Q0.4765 0.6314 0.4949 0.5832Q0.5133 0.5349 0.5133 0.4761Q0.5133 0.4208 0.5002 0.3729Q0.4871 0.3249 0.4511 0.2904L0.5333 0H0.3381L0.285 0.231H0.2306V0ZM0.2306 0.3768H0.2845Q0.3087 0.3768 0.3173 0.4018Q0.3259 0.4268 0.3259 0.459Q0.3259 0.4809 0.3219 0.4982Q0.318 0.5156 0.3093 0.5264Q0.3007 0.5373 0.2845 0.5373H0.2306Z"],S:[.496,"M0.2568 -0.012Q0.2091 -0.012 0.1677 -0.0028Q0.1264 0.0063 0.0946 0.03Q0.0629 0.0537 0.0449 0.0961Q0.0269 0.1385 0.0269 0.2057Q0.0269 0.2077 0.0269 0.2148Q0.0269 0.2218 0.0279 0.2258H0.2056Q0.2055 0.2209 0.2055 0.2157Q0.2055 0.2104 0.2055 0.2056Q0.2055 0.1792 0.2114 0.1658Q0.2174 0.1525 0.2272 0.1479Q0.2371 0.1433 0.2494 0.1433Q0.2569 0.1433 0.2628 0.1452Q0.2687 0.147 0.2736 0.1508Q0.2785 0.1547 0.2818 0.1606Q0.2852 0.1665 0.2867 0.1745Q0.2882 0.1826 0.2882 0.192Q0.2882 0.211 0.2775 0.2238Q0.2667 0.2366 0.2489 0.2464Q0.2311 0.2562 0.2085 0.2654Q0.186 0.2746 0.1617 0.2855Q0.1375 0.2963 0.1149 0.3118Q0.0923 0.3272 0.0745 0.3503Q0.0567 0.3733 0.0459 0.4057Q0.0352 0.4381 0.0352 0.4827Q0.0352 0.5427 0.0531 0.5842Q0.0709 0.6258 0.1023 0.6513Q0.1337 0.6769 0.1731 0.6889Q0.2125 0.7009 0.2556 0.7009Q0.2988 0.7009 0.3368 0.6906Q0.3747 0.6804 0.4033 0.6579Q0.4319 0.6355 0.4483 0.5982Q0.4647 0.5609 0.4648 0.5068V0.4796H0.2891V0.4907Q0.2891 0.5078 0.2868 0.5198Q0.2845 0.5318 0.278 0.5382Q0.2715 0.5446 0.2574 0.5446Q0.2453 0.5446 0.2377 0.5395Q0.2302 0.5344 0.2274 0.5257Q0.2245 0.517 0.2245 0.505Q0.2245 0.4842 0.2353 0.4695Q0.246 0.4548 0.2643 0.4446Q0.2825 0.4344 0.3051 0.4251Q0.3277 0.4159 0.3515 0.4052Q0.3753 0.3944 0.3978 0.3795Q0.4204 0.3646 0.4387 0.3426Q0.457 0.3205 0.4677 0.2893Q0.4784 0.2581 0.4784 0.2146Q0.4784 0.1385 0.4515 0.0882Q0.4245 0.0379 0.3752 0.0129Q0.326 -0.012 0.2568 -0.012Z"],T:[.501,"M0.1577 0V0.5281H0.0158V0.688H0.4847V0.5281H0.3447V0Z"],U:[.538,"M0.2694 -0.012Q0.1981 -0.012 0.1462 0.0116Q0.0943 0.0351 0.0667 0.0893Q0.0391 0.1435 0.0391 0.2349V0.688H0.2261V0.2263Q0.2261 0.1892 0.2337 0.1671Q0.2414 0.1449 0.2675 0.1449Q0.2945 0.1449 0.3031 0.1671Q0.3116 0.1892 0.3116 0.2263V0.688H0.4986V0.2349Q0.4986 0.1435 0.4711 0.0893Q0.4436 0.0351 0.3926 0.0116Q0.3416 -0.012 0.2694 -0.012Z"],V:[.52,"M0.1322 0 0.0018 0.688H0.1993L0.2442 0.3405Q0.2464 0.323 0.249 0.298Q0.2515 0.273 0.2542 0.2481Q0.2568 0.2233 0.2584 0.2038H0.2673Q0.2697 0.2231 0.2719 0.2478Q0.2741 0.2726 0.2766 0.2976Q0.2792 0.3227 0.2814 0.3405L0.3264 0.688H0.5184L0.3882 0Z"],W:[.758,"M0.115 0 0.0023 0.688H0.1947L0.2198 0.3761Q0.2209 0.3681 0.2222 0.3498Q0.2234 0.3315 0.2251 0.3098Q0.2269 0.2881 0.2281 0.2694H0.2366Q0.2377 0.2828 0.2393 0.2985Q0.2409 0.3141 0.2425 0.3293Q0.2441 0.3446 0.2453 0.3571Q0.2464 0.3697 0.2466 0.3761L0.286 0.688H0.487L0.5195 0.3761Q0.5206 0.3661 0.5223 0.3473Q0.5241 0.3285 0.5258 0.3073Q0.5276 0.2862 0.5288 0.2694H0.5373Q0.5375 0.2812 0.5386 0.2963Q0.5398 0.3115 0.5405 0.3263Q0.5411 0.3411 0.5423 0.3541Q0.5434 0.367 0.5445 0.3761L0.5764 0.688H0.7552L0.6425 0H0.4326L0.3933 0.3148Q0.3922 0.3287 0.3904 0.348Q0.3886 0.3673 0.3869 0.3871Q0.3851 0.4069 0.3839 0.4217H0.3754Q0.3742 0.4052 0.3721 0.3841Q0.3699 0.3631 0.3677 0.3442Q0.3655 0.3254 0.3643 0.3148L0.3249 0Z"],X:[.529,"M-0.0067 0 0.1417 0.3631 0.0101 0.688H0.2118L0.2684 0.5057H0.2724L0.3291 0.688H0.5206L0.3897 0.363L0.5364 0H0.3337L0.2622 0.2203H0.2582L0.1858 0Z"],Y:[.512,"M0.1628 0V0.2625L-0.0118 0.688H0.1841L0.2552 0.4581H0.261L0.3366 0.688H0.5213L0.3498 0.2625V0Z"],Z:[.501,"M0.0159 0V0.071L0.2338 0.5293H0.0328V0.688H0.479V0.617L0.2611 0.1587H0.4843V0Z"],"0":[.467,"M0.232 -0.012Q0.1667 -0.012 0.1267 0.0122Q0.0867 0.0363 0.0653 0.0824Q0.0439 0.1285 0.0362 0.1945Q0.0285 0.2604 0.0285 0.344Q0.0285 0.4276 0.0367 0.4935Q0.0448 0.5595 0.0671 0.6056Q0.0894 0.6517 0.1303 0.6758Q0.1712 0.7 0.2365 0.7Q0.3019 0.7 0.3418 0.6758Q0.3818 0.6517 0.4027 0.6056Q0.4235 0.5595 0.4313 0.4935Q0.439 0.4276 0.439 0.344Q0.439 0.2604 0.4308 0.1945Q0.4226 0.1285 0.4004 0.0824Q0.3782 0.0363 0.3378 0.0122Q0.2974 -0.012 0.232 -0.012ZM0.2338 0.1212Q0.25 0.1212 0.2585 0.1334Q0.267 0.1456 0.2701 0.1764Q0.2733 0.2073 0.2733 0.2619V0.4271Q0.2733 0.4827 0.2701 0.5126Q0.267 0.5425 0.2585 0.5547Q0.25 0.5668 0.2338 0.5668Q0.2185 0.5668 0.2096 0.5547Q0.2006 0.5425 0.1974 0.5126Q0.1942 0.4827 0.1942 0.4271V0.2619Q0.1942 0.2073 0.1974 0.1764Q0.2006 0.1456 0.2096 0.1334Q0.2185 0.1212 0.2338 0.1212Z"],"1":[.402,"M0.0298 0V0.1361H0.1284V0.4659H0.0298V0.5811Q0.0625 0.584 0.0999 0.6Q0.1373 0.616 0.1736 0.64Q0.2098 0.664 0.2363 0.689H0.2954V0.1361H0.3932V0Z"],"2":[.452,"M0.0275 0V0.048Q0.0275 0.0909 0.0388 0.1275Q0.0501 0.1641 0.069 0.1967Q0.0878 0.2293 0.111 0.2585Q0.1341 0.2876 0.157 0.3148Q0.1863 0.3493 0.2083 0.3783Q0.2303 0.4074 0.2434 0.4374Q0.2564 0.4674 0.2564 0.5039Q0.2564 0.522 0.2537 0.5358Q0.251 0.5496 0.2441 0.5579Q0.2372 0.5662 0.2223 0.5662Q0.2092 0.5662 0.2011 0.5577Q0.1931 0.5493 0.1892 0.5318Q0.1853 0.5144 0.1853 0.4865V0.445H0.0314Q0.0304 0.4528 0.03 0.4641Q0.0295 0.4754 0.0295 0.4831Q0.0295 0.5496 0.0522 0.5981Q0.0748 0.6465 0.1202 0.6732Q0.1656 0.7 0.2351 0.7Q0.2782 0.7 0.3124 0.6877Q0.3466 0.6755 0.3713 0.6511Q0.396 0.6267 0.4091 0.591Q0.4222 0.5552 0.4222 0.5091Q0.4222 0.464 0.4133 0.4274Q0.4043 0.3909 0.3876 0.3593Q0.371 0.3278 0.3462 0.2969Q0.3214 0.266 0.2896 0.2314Q0.2736 0.2154 0.2604 0.2Q0.2472 0.1846 0.2366 0.1697Q0.2261 0.1549 0.2178 0.1395H0.4275V0Z"],"3":[.464,"M0.2232 -0.012Q0.1527 -0.012 0.1078 0.0128Q0.0629 0.0375 0.0417 0.0821Q0.0205 0.1266 0.0205 0.1851V0.2052H0.1813V0.1889Q0.1813 0.1602 0.1903 0.1413Q0.1992 0.1223 0.2245 0.1223Q0.2512 0.1223 0.2598 0.1438Q0.2685 0.1654 0.2685 0.2107Q0.2685 0.2348 0.2644 0.2508Q0.2603 0.2667 0.251 0.2752Q0.2418 0.2836 0.2263 0.2836H0.1765V0.412H0.2201Q0.2347 0.412 0.2422 0.4213Q0.2496 0.4307 0.2524 0.4498Q0.2552 0.4689 0.2552 0.4992Q0.2552 0.5202 0.2528 0.5351Q0.2504 0.5499 0.2435 0.5583Q0.2365 0.5666 0.2227 0.5666Q0.2093 0.5666 0.2017 0.5589Q0.1942 0.5512 0.1911 0.5379Q0.1881 0.5247 0.1881 0.5077V0.4959H0.0354V0.5147Q0.0354 0.5685 0.058 0.6105Q0.0806 0.6526 0.1246 0.6763Q0.1687 0.7 0.2343 0.7Q0.297 0.7 0.3395 0.6763Q0.382 0.6526 0.4031 0.6114Q0.4243 0.5703 0.4243 0.5157Q0.4243 0.4727 0.4127 0.4422Q0.4011 0.4116 0.3844 0.3923Q0.3677 0.3729 0.3502 0.3628V0.357Q0.3884 0.339 0.4132 0.3003Q0.438 0.2616 0.438 0.1968Q0.4378 0.1365 0.4152 0.0892Q0.3927 0.042 0.3453 0.015Q0.298 -0.012 0.2232 -0.012Z"],"4":[.459,"M0.2292 0V0.1374H0.0114V0.2748Q0.0345 0.3228 0.0548 0.3883Q0.0751 0.4538 0.0911 0.533Q0.1071 0.6122 0.1148 0.7H0.2848Q0.2808 0.667 0.2696 0.6232Q0.2583 0.5794 0.242 0.5302Q0.2257 0.4809 0.2067 0.4332Q0.1877 0.3855 0.1678 0.3436Q0.1478 0.3018 0.1287 0.2728H0.2292V0.3415Q0.2386 0.3613 0.2518 0.3931Q0.2651 0.4249 0.2793 0.4637Q0.2935 0.5025 0.306 0.5426Q0.3184 0.5826 0.3252 0.617H0.3941V0.2728H0.4481V0.1374H0.3941V0Z"],"5":[.461,"M0.2347 -0.012Q0.1669 -0.012 0.1196 0.0126Q0.0722 0.0372 0.0476 0.0874Q0.0229 0.1377 0.0229 0.2148H0.1837Q0.1837 0.1897 0.1872 0.1686Q0.1907 0.1475 0.2004 0.1345Q0.2101 0.1215 0.2281 0.1215Q0.2461 0.1215 0.2552 0.1359Q0.2644 0.1503 0.2679 0.1742Q0.2714 0.1981 0.2714 0.228Q0.2714 0.258 0.2684 0.281Q0.2653 0.304 0.2566 0.3175Q0.2478 0.331 0.2299 0.331Q0.2157 0.331 0.207 0.3223Q0.1983 0.3137 0.1942 0.3022Q0.1901 0.2907 0.1876 0.2819L0.0475 0.303L0.0676 0.688H0.4013V0.5484H0.2014L0.1943 0.4292Q0.2023 0.4355 0.2144 0.4424Q0.2266 0.4494 0.2426 0.4542Q0.2586 0.459 0.2786 0.459Q0.3311 0.459 0.3662 0.435Q0.4014 0.4111 0.4192 0.3594Q0.4371 0.3078 0.4371 0.225Q0.4371 0.1537 0.4125 0.1002Q0.3878 0.0466 0.3427 0.0173Q0.2976 -0.012 0.2347 -0.012Z"],"6":[.468,"M0.2379 -0.012Q0.1853 -0.012 0.1458 0.0049Q0.1064 0.0218 0.0806 0.0611Q0.0547 0.1004 0.0416 0.1657Q0.0285 0.2311 0.0285 0.327Q0.0285 0.4342 0.0421 0.5061Q0.0556 0.5779 0.0823 0.6207Q0.1091 0.6634 0.1485 0.6817Q0.1879 0.7 0.2406 0.7Q0.2975 0.7 0.3393 0.6771Q0.3812 0.6542 0.4041 0.6031Q0.427 0.5521 0.427 0.468H0.2758Q0.2758 0.5055 0.272 0.527Q0.2681 0.5485 0.2591 0.5576Q0.2502 0.5668 0.2364 0.5668Q0.2188 0.5668 0.2093 0.551Q0.1998 0.5353 0.1968 0.4967Q0.1937 0.4581 0.1937 0.3888Q0.2031 0.4042 0.2183 0.4152Q0.2335 0.4262 0.2528 0.4326Q0.2721 0.439 0.2913 0.439Q0.3378 0.439 0.3718 0.4172Q0.4058 0.3955 0.4245 0.3498Q0.4431 0.3042 0.4431 0.2325Q0.4431 0.1438 0.4178 0.0899Q0.3926 0.0359 0.3468 0.012Q0.301 -0.012 0.2379 -0.012ZM0.2379 0.1212Q0.2556 0.1212 0.2655 0.1309Q0.2754 0.1405 0.2793 0.162Q0.2832 0.1835 0.2832 0.2199Q0.2832 0.2519 0.2793 0.2717Q0.2754 0.2914 0.266 0.3007Q0.2566 0.3101 0.2389 0.3101Q0.2213 0.3101 0.2114 0.3008Q0.2015 0.2915 0.1976 0.2723Q0.1937 0.253 0.1937 0.2219Q0.1937 0.1846 0.1971 0.1626Q0.2005 0.1406 0.2104 0.1309Q0.2203 0.1212 0.2379 0.1212Z"],"7":[.425,"M0.0748 0Q0.0748 0.0799 0.0868 0.1548Q0.0987 0.2296 0.1206 0.2991Q0.1425 0.3686 0.1713 0.4309Q0.2001 0.4932 0.2327 0.5482H0.0092V0.688H0.4156V0.597Q0.3893 0.55 0.364 0.5005Q0.3387 0.451 0.3171 0.3985Q0.2955 0.346 0.2796 0.291Q0.2637 0.236 0.2548 0.178Q0.2458 0.12 0.2458 0.059V0Z"],"8":[.457,"M0.2282 -0.012Q0.1634 -0.012 0.1162 0.0101Q0.0691 0.0322 0.0438 0.0772Q0.0186 0.1222 0.0186 0.1899Q0.0186 0.2519 0.0424 0.2914Q0.0661 0.3308 0.1017 0.349Q0.0633 0.3774 0.0454 0.417Q0.0275 0.4567 0.0275 0.4997Q0.0275 0.5684 0.0536 0.6129Q0.0797 0.6575 0.1255 0.6787Q0.1712 0.7 0.2282 0.7Q0.2861 0.7 0.3315 0.6787Q0.3768 0.6575 0.403 0.6129Q0.4291 0.5684 0.4291 0.4997Q0.4291 0.4565 0.4116 0.4168Q0.3941 0.3772 0.355 0.349Q0.3906 0.3308 0.4144 0.2914Q0.4381 0.2519 0.4381 0.1899Q0.4381 0.1222 0.4128 0.0772Q0.3875 0.0322 0.3403 0.0101Q0.2931 -0.012 0.2282 -0.012ZM0.2282 0.1194Q0.2549 0.1194 0.2622 0.1427Q0.2695 0.1659 0.2695 0.2059Q0.2695 0.2469 0.2621 0.2683Q0.2546 0.2897 0.2282 0.2897Q0.2019 0.2897 0.1946 0.2683Q0.1872 0.2469 0.1872 0.2059Q0.1872 0.1659 0.1944 0.1427Q0.2016 0.1194 0.2282 0.1194ZM0.2282 0.4113Q0.2528 0.4113 0.2603 0.4306Q0.2677 0.4499 0.2677 0.4899Q0.2677 0.5309 0.2604 0.5497Q0.2531 0.5686 0.2282 0.5686Q0.2034 0.5686 0.1962 0.5497Q0.189 0.5309 0.189 0.4899Q0.189 0.4499 0.1964 0.4306Q0.2037 0.4113 0.2282 0.4113Z"],"9":[.468,"M0.2269 -0.012Q0.1709 -0.012 0.1286 0.0109Q0.0863 0.0338 0.0634 0.0849Q0.0405 0.1359 0.0405 0.22H0.1916Q0.1916 0.1835 0.196 0.1615Q0.2003 0.1395 0.2088 0.1304Q0.2174 0.1212 0.2311 0.1212Q0.2497 0.1212 0.2587 0.137Q0.2676 0.1528 0.2707 0.1914Q0.2738 0.2299 0.2738 0.2992Q0.2654 0.2848 0.2497 0.2733Q0.234 0.2618 0.2148 0.2554Q0.1955 0.249 0.1762 0.249Q0.1306 0.249 0.0961 0.2708Q0.0616 0.2925 0.043 0.3387Q0.0244 0.3848 0.0244 0.4555Q0.0244 0.5451 0.0496 0.5986Q0.0749 0.6521 0.1212 0.676Q0.1674 0.7 0.2296 0.7Q0.2822 0.7 0.3217 0.6831Q0.3611 0.6662 0.3869 0.6269Q0.4127 0.5876 0.4259 0.5227Q0.439 0.4578 0.439 0.361Q0.439 0.2538 0.4254 0.1819Q0.4118 0.1101 0.3851 0.0673Q0.3584 0.0246 0.319 0.0063Q0.2795 -0.012 0.2269 -0.012ZM0.2285 0.3779Q0.2471 0.3779 0.2565 0.3872Q0.266 0.3964 0.2699 0.4156Q0.2738 0.4349 0.2738 0.4659Q0.2738 0.5033 0.2703 0.5253Q0.2669 0.5473 0.2575 0.557Q0.2481 0.5668 0.2295 0.5668Q0.2119 0.5668 0.202 0.5571Q0.1921 0.5474 0.1882 0.5259Q0.1843 0.5044 0.1843 0.4679Q0.1843 0.436 0.1881 0.4162Q0.1919 0.3965 0.2014 0.3872Q0.2109 0.3779 0.2285 0.3779Z"],".":[.234,"M0.0422 0V0.1811H0.1916V0Z"],",":[.234,"M0.0431 -0.192V-0.107Q0.0592 -0.105 0.0737 -0.0905Q0.0883 -0.076 0.0975 -0.052Q0.1067 -0.028 0.1067 0H0.0431V0.1811H0.1925V0.023Q0.1925 -0.045 0.1715 -0.091Q0.1505 -0.137 0.1167 -0.162Q0.083 -0.187 0.0431 -0.192Z"],"!":[.273,"M0.0871 0.2388 0.0425 0.688H0.2306L0.1843 0.2388ZM0.0626 0V0.1796H0.2105V0Z"],"?":[.444,"M0.1596 0.2388V0.2888Q0.1596 0.3086 0.1659 0.326Q0.1723 0.3433 0.1823 0.3597Q0.1924 0.376 0.204 0.3923Q0.2156 0.4087 0.2257 0.4255Q0.2357 0.4424 0.2421 0.4617Q0.2484 0.4809 0.2484 0.5027Q0.2484 0.5203 0.2462 0.5328Q0.244 0.5453 0.24 0.5531Q0.2361 0.5608 0.2304 0.5641Q0.2248 0.5674 0.2169 0.5674Q0.2066 0.5674 0.1998 0.5613Q0.193 0.5552 0.1891 0.5436Q0.1852 0.5321 0.1839 0.5153Q0.1827 0.4985 0.1827 0.478Q0.1827 0.471 0.1827 0.4645Q0.1827 0.458 0.1828 0.451H0.0239Q0.0229 0.4592 0.0223 0.4691Q0.0218 0.479 0.0218 0.489Q0.0218 0.528 0.0299 0.561Q0.0379 0.594 0.0548 0.6195Q0.0717 0.645 0.0959 0.663Q0.1201 0.681 0.1526 0.6905Q0.1852 0.7 0.2259 0.7Q0.2594 0.7 0.289 0.6918Q0.3187 0.6837 0.343 0.668Q0.3674 0.6523 0.3849 0.6295Q0.4024 0.6067 0.4117 0.5784Q0.4211 0.55 0.4211 0.5157Q0.4211 0.4781 0.4121 0.4485Q0.4032 0.4188 0.3891 0.3956Q0.375 0.3724 0.3588 0.3536Q0.3427 0.3349 0.3286 0.3191Q0.3144 0.3033 0.3055 0.289Q0.2966 0.2746 0.2966 0.2598V0.2388ZM0.1538 0V0.1796H0.3017V0Z"],"&":[.6,"M0.2628 -0.012Q0.1785 -0.012 0.1252 0.0154Q0.0719 0.0429 0.0466 0.0893Q0.0213 0.1358 0.0213 0.192Q0.0213 0.253 0.0488 0.296Q0.0764 0.339 0.1234 0.357V0.361Q0.0859 0.377 0.0605 0.4155Q0.0351 0.454 0.0351 0.503Q0.0351 0.556 0.0612 0.601Q0.0874 0.646 0.1396 0.673Q0.1919 0.7 0.2703 0.7Q0.344 0.7 0.3956 0.6758Q0.4473 0.6517 0.4747 0.6096Q0.5021 0.5676 0.5021 0.512V0.487H0.3519L0.3518 0.4992Q0.3517 0.5225 0.3433 0.5373Q0.335 0.5521 0.3198 0.5591Q0.3045 0.5662 0.2818 0.5662Q0.2611 0.5662 0.2468 0.5605Q0.2325 0.5548 0.2232 0.5442Q0.2139 0.5335 0.2095 0.519Q0.2051 0.5044 0.2051 0.4875Q0.2051 0.4664 0.211 0.4493Q0.217 0.4322 0.2308 0.4221Q0.2446 0.412 0.268 0.412H0.3013V0.289H0.2585Q0.2395 0.289 0.224 0.281Q0.2084 0.273 0.1994 0.2544Q0.1903 0.2357 0.1903 0.2045Q0.1903 0.1795 0.1994 0.1608Q0.2085 0.1422 0.2266 0.132Q0.2447 0.1218 0.2708 0.1218Q0.2994 0.1218 0.3171 0.1316Q0.3348 0.1414 0.3434 0.161Q0.3519 0.1806 0.3519 0.2091V0.412H0.5999V0.289H0.5041V0.222Q0.5041 0.1492 0.4805 0.0967Q0.4568 0.0441 0.404 0.0161Q0.3512 -0.012 0.2628 -0.012Z"],"\xB0":[.4,"M0.1995 0.4Q0.1587 0.4 0.1248 0.42Q0.091 0.44 0.071 0.4745Q0.051 0.509 0.05 0.55Q0.05 0.591 0.07 0.625Q0.09 0.659 0.1245 0.6795Q0.159 0.7 0.1997 0.7Q0.2415 0.7 0.2752 0.6795Q0.309 0.659 0.3295 0.6252Q0.35 0.5915 0.35 0.5497Q0.35 0.509 0.3295 0.4745Q0.309 0.44 0.2752 0.42Q0.2413 0.4 0.1995 0.4ZM0.1989 0.487Q0.225 0.487 0.243 0.5053Q0.261 0.5237 0.261 0.5489Q0.261 0.575 0.2425 0.593Q0.224 0.611 0.198 0.611Q0.174 0.611 0.1555 0.5931Q0.137 0.5752 0.137 0.5492Q0.137 0.524 0.1553 0.5055Q0.1737 0.487 0.1989 0.487Z"],"%":[.769,"M0.1895 0 0.4832 0.6879H0.5779L0.2853 0ZM0.1795 0.342Q0.1306 0.342 0.1 0.3623Q0.0693 0.3825 0.0552 0.4221Q0.0412 0.4616 0.0412 0.52Q0.0412 0.5785 0.0552 0.6185Q0.0693 0.6586 0.1 0.6793Q0.1306 0.7 0.1795 0.7Q0.2284 0.7 0.2586 0.6793Q0.2888 0.6586 0.3029 0.6185Q0.3169 0.5785 0.3169 0.52Q0.3169 0.4616 0.3029 0.4221Q0.2888 0.3825 0.2586 0.3623Q0.2284 0.342 0.1795 0.342ZM0.1795 0.418Q0.2036 0.418 0.2099 0.4381Q0.2162 0.4582 0.2162 0.4871V0.5549Q0.2162 0.5745 0.2138 0.59Q0.2114 0.6055 0.2038 0.6147Q0.1962 0.624 0.1795 0.624Q0.1556 0.624 0.1487 0.6044Q0.1419 0.5848 0.1419 0.5549V0.4871Q0.1419 0.4582 0.1487 0.4381Q0.1556 0.418 0.1795 0.418ZM0.5907 -0.012Q0.5418 -0.012 0.5112 0.0083Q0.4805 0.0285 0.4665 0.0681Q0.4524 0.1076 0.4524 0.166Q0.4524 0.2245 0.4665 0.2645Q0.4805 0.3046 0.5112 0.3253Q0.5418 0.346 0.5907 0.346Q0.6396 0.346 0.6698 0.3253Q0.7001 0.3046 0.7141 0.2645Q0.7281 0.2245 0.7281 0.166Q0.7281 0.1076 0.7141 0.0681Q0.7001 0.0285 0.6698 0.0083Q0.6396 -0.012 0.5907 -0.012ZM0.5907 0.064Q0.6148 0.064 0.6211 0.0841Q0.6274 0.1042 0.6274 0.1331V0.2009Q0.6274 0.2205 0.625 0.236Q0.6226 0.2515 0.615 0.2607Q0.6074 0.27 0.5907 0.27Q0.5668 0.27 0.56 0.2504Q0.5531 0.2308 0.5531 0.2009V0.1331Q0.5531 0.1042 0.56 0.0841Q0.5668 0.064 0.5907 0.064Z"],"-":[.25,"M0.0311 0.2049V0.3451H0.2187V0.2049Z"],"+":[.542,"M0.2049 0.0179V0.198H0.0427V0.33H0.2049V0.5101H0.3369V0.33H0.4992V0.198H0.3369V0.0179Z"],"/":[.281,"M0 -0.048 0.1599 0.736H0.2809L0.1219 -0.048Z"]},cap:.686};var kp=26,Hp=100,qr=12,Gu="varying vec2 vUv;void main(){vUv=position.xy*.5+.5;gl_Position=vec4(position.xy,0.,1.);}",q_=i=>new re(i),Y_=`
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
}`,Z_=`
precision highp float;varying vec2 vUv;uniform sampler2D src;uniform vec2 res;uniform float t,dpr;
uniform vec4 g[${qr}],h[${qr}];uniform int n;uniform vec4 shock;
float box(vec2 p,vec2 b,float r){vec2 q=abs(p)-b+r;return min(max(q.x,q.y),0.)+length(max(q,0.))-r;}
float smin(float a,float b,float k){float x=max(k-abs(a-b),0.)/k;return min(a,b)-x*x*k*.25;}
float field(vec2 p){float d=1e5;for(int i=0;i<${qr};i++){if(i>=n)break;d=smin(d,box(p-g[i].xy,g[i].zw,h[i].x),34.*dpr);}return d;}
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
    for(int i=0;i<${qr};i++){if(i>=n)break;float di=box(p-g[i].xy,g[i].zw,h[i].x);float w=exp(-max(di,0.)/(9.*dpr)-(di<0.?0.:.0));look+=h[i].yzw*w;sum+=w;if(w>bw){bw=w;c0=g[i].xy;bev=clamp(min(g[i].z,g[i].w)*.62,9.*dpr,34.*dpr);}}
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
}`,$_="varying vec3 vN,vP;varying vec4 vC;void main(){vN=normalize(normalMatrix*normal);vec4 m=modelViewMatrix*vec4(position,1.);vP=position;vC=projectionMatrix*m;gl_Position=vC;}",K_=`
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
}`,Ps="g",J_={},j_={},zp=i=>J_[Ps+i]??=(()=>{let t=C0[Ps][i]?.[1];if(!t)return[];let e=[];for(let n of new al().parse(`<svg xmlns="http://www.w3.org/2000/svg"><path d="${t}"/></svg>`).paths)e.push(...al.createShapes(n));return e})(),Xu=i=>j_[Ps+i]??=new Gn(zp(i),14),Is=i=>i===" "?.24:C0[Ps][i]?.[0]??.5,tx=-.035,or=C0.cap,zi=(i,t,e,n,s=190,r=15)=>{i.v[t]+=((e-i[t])*s-i.v[t]*r)*n,i[t]+=i.v[t]*n},ll={x:0,y:0,r:0,sx:1,sy:1},I0=class{constructor(t,e="#fff"){this.stage=t,this.root=new sn,this.mat=new on({color:e,depthTest:!1,depthWrite:!1,side:jn}),this.letters=[],this.text=null,this.state="off",this.shift=0,this.opt={},this.order=-500,t.words.add(this.root),this.root.visible=!1,t.wordList.push(this)}set(t,e=this.opt){this.opt={w:.94,h:.5,x:0,y:0,...e},this.text=t,this.root.clear(),this.letters=[];for(let n of t){if(n===" "){this.letters.push({gap:!0,ch:n});continue}let s=new Yt(Xu(n),this.mat);s.renderOrder=this.order,s.frustumCulled=!1,this.root.add(s),this.letters.push({ch:n,m:s,x:0,y:0,r:0,sx:1,sy:1,v:{x:0,y:0,r:0,sx:0,sy:0},to:{...ll},wait:0,press:0})}return this.layout(),this}layout(){if(!this.letters.length)return;let{asp:t}=this.stage,e=this.opt,n=0;this.letters.forEach((o,a)=>{o.ax=n,n+=Is(o.ch)+(a<this.letters.length-1?tx:0)}),this.em=Math.min(e.w/n,e.h/t/or),this.width=n*this.em;let s=(e.x||0)-this.width/2,r=(e.y||0)/t-or*this.em/2;for(let o of this.letters)o.gap||(o.bx=s+(o.ax+Is(o.ch)/2)*this.em,o.by=r)}color(t){return this.mat.color.set(t),this}enter(t="rise",e=.045){this.state="on",this.root.visible=!0;let n=1/this.stage.asp;return this.letters.filter(s=>!s.gap).forEach((s,r,o)=>{let a={...ll},l=Math.random()-.5,c=r-(o.length-1)/2;t==="rise"&&(a.y=-n*1.1,a.r=l*.8),t==="drop"&&(a.y=n*1.2,a.r=l*1.4),t==="squash"&&(a.sy=0,a.sx=1.5),t==="slam"&&(a.x=c<0?-1.2:1.2,a.sx=1.6),t==="wide"&&(a.sx=0),(t==="fromRight"||t==="fromLeft")&&(a.x=t==="fromRight"?1.25:-1.25,a.sx=1.25),Object.assign(s,a,{v:{x:0,y:0,r:0,sx:0,sy:0},to:{...ll},wait:r*e})}),this}leave(t=1){if(this.state!=="on")return;this.state="out";let e=1/this.stage.asp;this.letters.forEach((n,s)=>{!n.gap&&typeof t=="string"?(n.wait=(t==="left"?s:this.letters.length-1-s)*.03,n.to={...ll,x:t==="left"?-1.5:1.5,sx:1.2}):n.gap||(n.wait=s*.02,n.to={...ll,y:t*e*1.25,r:(Math.random()-.5)*.9})})}hide(){this.state="off",this.root.visible=!1}kick(t,e,n=1){for(let s of this.letters)if(!s.gap){let r=s.bx-t,o=s.by-e,a=Math.hypot(r,o)+.12;s.v.x+=r/a*n*1.1/(.5+a),s.v.y+=(.5+Math.random()*.8)*n*1.5,s.v.r+=(Math.random()-.5)*n*26,s.v.sy+=(Math.random()-.5)*8*n}}step(t,e){if(this.state==="off")return;let n=!0,s=this.em;for(let r of this.letters){if(r.gap)continue;if(r.wait>0)r.wait-=t,n=!1;else{let f=e&&this.state==="on"?Math.max(0,1-Math.hypot(e.x-r.bx,(e.y-r.by-this.shift-or*s*.5)*.8)/(s*.75)):0;r.press+=(f-r.press)*Math.min(1,t*12),zi(r,"x",r.to.x,t),zi(r,"y",r.to.y,t),zi(r,"r",r.to.r,t,150,11),zi(r,"sx",r.to.sx+r.press*.05,t,320,17),zi(r,"sy",r.to.sy-r.press*.2,t,320,15),this.state==="out"&&Math.abs(r.y)+Math.abs(r.x)<(Math.abs(r.to.y)+Math.abs(r.to.x))*.9&&(n=!1)}let o=r.m,a=Is(r.ch),l=Math.cos(r.r),c=Math.sin(r.r),h=-a/2*s*r.sx,u=-or*s/2*Math.max(.2,r.sy);o.position.set(r.bx+r.x+h*l-u*c,r.by+r.y+this.shift+or*s/2*Math.max(.2,r.sy)+h*c+u*l,0),o.rotation.z=r.r,o.scale.set(s*r.sx,s*Math.max(1e-4,r.sy),1)}this.state==="out"&&n&&this.hide()}},Wu=class{constructor(t,e){this.stage=t,this.root=new sn,this.text=e,this.open=0,t.glass.add(this.root),this.build()}build(){let t=this.stage.letterU;this.cut=Ps,this.root.clear(),this.letters=[],[...this.text].forEach((e,n)=>{let s=new js(zp(e),{depth:.1,bevelEnabled:!0,bevelThickness:.075,bevelSize:.034,bevelOffset:-.02,bevelSegments:9,curveSegments:16});s.translate(-Is(e)/2,-or/2,-.05),s=Bp(s,.7);let r=new wn({vertexShader:$_,fragmentShader:K_,uniforms:{...t,seed:{value:n},press:{value:0}}}),o=new Yt(s,r);o.frustumCulled=!1,this.root.add(o),this.letters.push({ch:e,m:o,x:0,y:-1,z:0,rx:0,ry:0,r:0,p:0,v:{x:0,y:0,z:0,rx:0,ry:0,r:0,p:0},wait:.25+n*.07})})}layout(t){this.cut!==Ps&&this.build(),this.o=t;let{asp:e}=this.stage,n=0;this.letters.forEach((s,r)=>{s.ax=n,n+=Is(s.ch)+(r<this.letters.length-1?.015:0)}),this.em=Math.min(t.w/n,t.h/e/or);for(let s of this.letters)s.bx=(s.ax+Is(s.ch)/2-n/2)*this.em,s.by=t.y/e}hit(t){for(let[e,n]of this.letters.entries())if(Math.abs(t.x-n.bx)<Is(n.ch)*this.em*.5&&Math.abs(t.y-n.by)<or*this.em*.6)return e;return-1}tap(t){this.letters.forEach((e,n)=>{let s=Math.abs(t-n);setTimeout(()=>{e.v.z-=1.5/(1+s*.5),e.v.rx+=(n===t?9:5)/(1+s*.4)},s*55)})}step(t,e,n){let s=this.letters.length,r=this.open,o=this.em;this.letters.forEach((a,l)=>{if(a.wait>0){a.wait-=t,a.m.visible=!1;return}a.m.visible=!0;let c=n?Math.max(0,1-Math.hypot(n.x-a.bx,n.y-a.by)/(o*.95)):0,h=(l-(s-1)/2)/(s/2),u=n?(n.x-a.bx)/o:0,f=n?(n.y-a.by)/o:0;zi(a,"x",h*r*.75,t,120,13),zi(a,"y",Math.sin(e*.8+l*.7)*.004-Math.abs(h)*r*.12-r*.1,t,130,12),zi(a,"z",-c*.085+r*.35,t,260,13),zi(a,"rx",f*c*.55+r*.5*(l%2?1:-1),t,200,11),zi(a,"ry",-u*c*.6-h*r*1.2+Math.sin(e*.5+l)*.035,t,200,11),zi(a,"r",h*r*-.7,t,120,12),a.p+=(c-a.p)*Math.min(1,t*10),a.m.material.uniforms.press.value=a.p,a.m.position.set(a.bx+a.x,a.by+a.y,a.z),a.m.rotation.set(a.rx,a.ry,a.r),a.m.scale.setScalar(o)})}},P0=class{constructor(t){let e=this.r=new E0({canvas:t,antialias:!1,alpha:!1,powerPreference:"high-performance",stencil:!1});e.toneMapping=ki,e.autoClear=!1,e.info.autoReset=!1,this.scene=new Ts,this.glass=new Ts,this.post=new Ts,this.cam=new In(kp,1,10,260),this.cam.position.z=Hp,this.flatCam=new Pr,this.scene.environment=new Vo(e).fromScene(new R0,.04).texture,this.scene.environmentIntensity=.62;let n=this.key=new Oo(16777215,1.5);n.position.set(-30,50,45);let s=this.rim=new Oo(16777215,1.2);s.position.set(40,12,-40),this.scene.add(n,s),this.words=new sn,this.scene.add(this.words),this.wordList=[];let r=()=>({value:[0,0,0,0].map(()=>new re(0))});this.f={a:r(),b:r(),c:r(),la:{value:1},lb:{value:1},lc:{value:1},wipe:{value:0},t:{value:0},asp:{value:1},dim:{value:1},ring:{value:new Q},ptr:{value:new _t(.5,.5)}};let o=new tn;o.setAttribute("position",new rn(new Float32Array([-1,-1,0,3,-1,0,-1,3,0]),3));let a=new Yt(o,new wn({vertexShader:Gu,fragmentShader:Y_,uniforms:this.f,depthTest:!1,depthWrite:!1}));a.frustumCulled=!1,a.renderOrder=-1e3,this.scene.add(a);let l=u=>new Mi(4,4,{type:ir,samples:u,generateMipmaps:!0,minFilter:is});this.A=l(4),this.B=l(4),this.u={src:{value:null},res:{value:new _t},t:{value:0},dpr:{value:1},n:{value:0},shock:{value:new Re},g:{value:Array.from({length:qr},()=>new Re)},h:{value:Array.from({length:qr},()=>new Re)}};let c=new Yt(o,new wn({vertexShader:Gu,fragmentShader:Z_,uniforms:this.u,depthTest:!1,depthWrite:!1}));c.frustumCulled=!1,this.post.add(c),this.letterU={src:{value:this.A.texture},t:this.f.t,res:this.u.res};let h=new Yt(o,new wn({vertexShader:Gu,fragmentShader:"varying vec2 vUv;uniform sampler2D src;void main(){gl_FragColor=textureLod(src,vUv,0.);}",uniforms:{src:{value:this.A.texture}},depthTest:!1,depthWrite:!1}));h.frustumCulled=!1,h.renderOrder=-1,this.glass.add(h),this.title=new Wu(this,"TACTILE"),this.quality=1,this.slow=0}floor(t,e,n=1){e.forEach((s,r)=>this.f[t].value[r].copy(q_(s))),this.f["l"+t].value=n}resize(){let t=this.w=document.documentElement.clientWidth,e=this.h=innerHeight,n=this.dpr=Math.min(devicePixelRatio||1,2)*this.quality;this.r.setPixelRatio(n),this.r.setSize(t,e,!0);let s=Math.floor(t*n),r=Math.floor(e*n);this.A.setSize(s,r),this.B.setSize(s,r),this.asp=t/e;let o=Ps;Ps=this.asp<.8?"n":"g",this.cam.aspect=this.asp,this.cam.updateProjectionMatrix(),this.cam.updateMatrixWorld(),this.vh=2*Hp*Math.tan(Su.degToRad(kp/2)),this.vw=this.vh*this.asp,this.words.scale.setScalar(this.vw),this.title.root.scale.setScalar(this.vw),this.u.res.value.set(s,r),this.u.dpr.value=n,this.f.asp.value=this.asp,this.wordList.forEach(a=>{a.text&&(o!==Ps?a.set(a.text):a.layout())})}size(t){return t*Math.min(this.vw,this.vh*1.62)/31.26}shapes(t){let e=this.dpr,n=Math.min(t.length,qr);this.u.n.value=n;for(let s=0;s<n;s++){let r=t[s];this.u.g.value[s].set((r.x+r.w/2)*e,(this.h-r.y-r.h/2)*e,r.w/2*e,r.h/2*e),this.u.h.value[s].set(Math.min(r.r,r.w/2,r.h/2)*e,r.tint||0,r.frost??1,r.zoom||0)}}project(t){return t.project(this.cam),{x:(t.x*.5+.5)*this.w,y:(.5-t.y*.5)*this.h}}render(t,e){this.f.t.value=t,this.u.t.value=t;let n=this.r;n.setRenderTarget(this.A),n.clear(),n.render(this.scene,this.cam),e&&(n.setRenderTarget(this.B),n.clear(),n.render(this.glass,this.cam)),this.u.src.value=(e?this.B:this.A).texture,n.setRenderTarget(null),n.render(this.post,this.flatCam),n.info.reset()}};var Tn={W:31.26,D:22.12,T:1.02,LH:21.67,SW:30.52,SH:19.82,CHIN:1.32};function Wp(){return{alu:new Dr({color:12172480,metalness:1,roughness:.3,clearcoat:.3,clearcoatRoughness:.35}),well:new En({color:328966,metalness:0,roughness:.85,envMapIntensity:.1}),pad:new Dr({color:13027789,metalness:1,roughness:.24,clearcoat:.6,clearcoatRoughness:.2}),key:new En({color:16777215,metalness:0,roughness:.7,envMapIntensity:.12}),hinge:new En({color:5593182,metalness:.9,roughness:.4}),glass:new Dr({color:263173,metalness:0,roughness:.1,clearcoat:1,clearcoatRoughness:.04}),lens:new En({color:1318970,metalness:.6,roughness:.15}),port:new En({color:789518,roughness:.6}),mirror:new En({color:16777215,metalness:1,roughness:.03}),cut:new En({color:5067095,metalness:.9,roughness:.55}),feet:new En({color:1710620,roughness:.9})}}function Ti(i,t,e,n=0,s=0,r=e){let o=new Vn,a=n-i/2,l=s-t/2;return e=Math.max(e,.001),r=Math.max(r,.001),o.moveTo(a+r,l),o.lineTo(a+i-r,l),o.absarc(a+i-r,l+r,r,-Math.PI/2,0),o.lineTo(a+i,l+t-e),o.absarc(a+i-e,l+t-e,e,0,Math.PI/2),o.lineTo(a+e,l+t),o.absarc(a+e,l+t-e,e,Math.PI/2,Math.PI),o.lineTo(a,l+r),o.absarc(a+r,l+r,r,Math.PI,Math.PI*1.5),o}function ex(i,t,e,n=e){let s=new Gn(Ti(i,t,e,0,0,n),12),r=s.attributes.position,o=s.attributes.uv;for(let a=0;a<r.count;a++)o.setXY(a,r.getX(a)/i+.5,r.getY(a)/t+.5);return o.needsUpdate=!0,s}var nx=["\u263C","\u2600","\u25A4","\u2315","\u25C9","\u263E","\u25C0\u25C0","\u25B6\u2016","\u25B6\u25B6","\u25C1","\u25C1)","\u25C1))"],ix=[[[1.5,{text:"esc"}],...nx.map((i,t)=>[1,{ic:i,fn:`F${t+1}`}]),[1,{touch:!0}]],[[1,{t:"~",b:"`"}],..."1!2@3#4$5%6^7&8*9(0)".match(/../g).map(i=>[1,{t:i[1],b:i[0]}]),[1,{t:"_",b:"-"}],[1,{t:"+",b:"="}],[1.5,{r:"del"}]],[[1.5,{l:"tab"}],..."QWERTYUIOP".split("").map(i=>[1,{c:i}]),[1,{t:"{",b:"["}],[1,{t:"}",b:"]"}],[1,{t:"|",b:"\\"}]],[[1.8,{l:"caps",led:!0}],..."ASDFGHJKL".split("").map(i=>[1,{c:i}]),[1,{t:":",b:";"}],[1,{t:'"',b:"'"}],[1.7,{r:"ret"}]],[[2.3,{l:"shift"}],..."ZXCVBNM".split("").map(i=>[1,{c:i}]),[1,{t:"<",b:","}],[1,{t:">",b:"."}],[1,{t:"?",b:"/"}],[2.2,{r:"shift"}]],[[1,{globe:!0}],[1,{sign:"\u2303",word:"control"}],[1,{sign:"\u2325",word:"option"}],[1.25,{sign:"\u2318",word:"command"}],[5,{}],[1.25,{sign:"\u2318",word:"command",end:!0}],[1,{sign:"\u2325",word:"option",end:!0}],[3,{arrows:!0}]]],Wn=1.88,di=.2,Xp=Wn,L0=.2,Ei=14.5*Wn+L0*2-di,ti=Xp+5*Wn+L0*2-di;function sx(){let i=[],t=L0;return ix.forEach((e,n)=>{let s=n===0?Xp:Wn,r=s-di,o=L0;for(let[a,l]of e){if(l.arrows){let c=(r-.08)/2;i.push({x:o+Wn/2-di/2,z:t+r-c/2,w:Wn-di,d:c,lg:{c:"\u25C0",small:!0}}),i.push({x:o+Wn*1.5-di/2,z:t+c/2,w:Wn-di,d:c,lg:{c:"\u25B2",small:!0}}),i.push({x:o+Wn*1.5-di/2,z:t+r-c/2,w:Wn-di,d:c,lg:{c:"\u25BC",small:!0}}),i.push({x:o+Wn*2.5-di/2,z:t+r-c/2,w:Wn-di,d:c,lg:{c:"\u25B6",small:!0}})}else i.push({x:o+(a*Wn-di)/2,z:t+r/2,w:a*Wn-di,d:r,lg:l});o+=a*Wn}t+=s}),i}var rx={tab:"M2 12h16.500M12 5.500L18.500 12 12 18.500M21.500 5.500v13",shift:"M12 3.500L3.500 12.500H8V20h8v-7.500h4.500z",caps:"M12 2L3.500 10.500H8V16h8v-5.500h4.500zM8 19h8v3H8z",ret:"M20.500 5.500v5a3 3 0 0 1-3 3H4M8.500 8.500l-5 5 5 5",del:"M8 5.500h14v13H8L2 12zM12 9l6 6M18 9l-6 6",dim:"M12 8.700a3.300 3.300 0 1 0 .01 0zM12 3.500v.6M12 19.900v.6M3.500 12h.6M19.900 12h.6M6 6l.4.4M17.600 17.600l.4.4M18 6l-.4.4M6.400 17.600l-.4.4",bright:"M12 8a4 4 0 1 0 .01 0zM12 2v2.500M12 19.500V22M2 12h2.500M19.500 12H22M5 5l1.700 1.700M17.300 17.300L19 19M19 5l-1.700 1.700M6.700 17.300L5 19",mission:"M2 5h9v6H2zM2 14h9v5H2zM14.500 5H22v14h-7.500z",search:"M10 3.500a6.500 6.500 0 1 0 .01 0zM15 15l6 6",mic:"M12 2.500a3 3 0 0 1 3 3v6a3 3 0 0 1-6 0v-6a3 3 0 0 1 3-3zM5.500 11a6.500 6.500 0 0 0 13 0M12 17.500V22M8.500 22h7",moon:"M9 3.500A9 9 0 1 0 20.500 15 8 8 0 0 1 9 3.500z",rew:"M12 6v12L2.500 12zM22 6v12l-9.500-6z",play:"M2.500 5.500v13L13 12zM16.500 5.500v13M21 5.500v13",ff:"M12 6v12l9.500-6zM2 6v12l9.500-6z",mute:"M3 9.500h4L12 5v14l-5-4.500H3zM3 3l18 18",low:"M5 9.500h4L14 5v14l-5-4.500H5zM17.500 9.500a4 4 0 0 1 0 5",loud:"M1.500 9.500h4L10.500 5v14l-5-4.500h-4zM14 9.500a4 4 0 0 1 0 5M17 7.500a7.500 7.500 0 0 1 0 9M20 5.500a11 11 0 0 1 0 13"},ox=["dim","bright","mission","search","mic","moon","rew","play","ff","mute","low","loud"];function ax(i){let e=document.createElement("canvas");e.width=Math.round(Ei*80),e.height=Math.round(ti*80);let n=e.getContext("2d");n.fillStyle=n.strokeStyle="#fff",n.textBaseline="middle",n.lineJoin=n.lineCap="round";let s=(l,c,h,u,f=500,p="center")=>{n.font=`${f} ${u}px -apple-system, "SF Pro Text", "Helvetica Neue", Arial, sans-serif`,n.textAlign=p,n.fillText(l,c,h)},r=(l,c,h,u=34,f=2)=>{n.save(),n.translate(c-u/2,h-u/2),n.scale(u/24,u/24),n.lineWidth=f,n.stroke(new Path2D(rx[l])),n.restore()},o=0;for(let{x:l,z:c,w:h,d:u,lg:f}of i){let p=l*80,g=c*80,_=h*80/2,m=u*80/2,d=p-_+13,A=p+_-13;if(f.c&&f.small){let[v,M]={"\u25C0":[-1,0],"\u25B2":[0,-1],"\u25BC":[0,1],"\u25B6":[1,0]}[f.c],R=9;n.beginPath(),n.moveTo(p+v*R,g+M*R),n.lineTo(p-v*R+M*R,g-M*R+v*R),n.lineTo(p-v*R-M*R,g-M*R-v*R),n.fill()}else f.c&&s(f.c,p,g+2,43,400);if(f.t){let v=/[0-9`]/.test(f.b);s(f.t,p,g-(v?32:28),v?31:35,480),s(f.b,p,g+(v?20:26),v?41:35,450)}if(f.word){s(f.word,p,g+33,33,560);let v=n.measureText(f.word).width/2,M=38,R=f.end?p+v-M/2:p-v+M/2;if(n.lineWidth=2.6,n.save(),n.translate(R,g-32),n.scale(1.36,1.36),n.translate(-R,32-g),f.sign==="\u2303")n.beginPath(),n.moveTo(R-10,g-27),n.lineTo(R,g-38),n.lineTo(R+10,g-27),n.stroke();else if(f.sign==="\u2325")n.beginPath(),n.moveTo(R-14,g-43),n.lineTo(R-5,g-43),n.lineTo(R+5,g-22),n.lineTo(R+14,g-22),n.moveTo(R+4,g-43),n.lineTo(R+14,g-43),n.stroke();else{let P=g-32;n.beginPath(),n.rect(R-5,P-5,10,10);for(let[y,x]of[[-1,-1],[1,-1],[1,1],[-1,1]])n.moveTo(R+y*5,P+x*5),n.lineTo(R+y*5,P+x*9),n.arc(R+y*9,P+x*9,4,y<0?0:Math.PI,(y<0?0:Math.PI)+y*x*-1.5*Math.PI*-1,!(y*x>0)),n.lineTo(R+y*5,P+x*5);n.stroke()}n.restore()}if(f.text&&s(f.text,d,g+31,34,560,"left"),f.l&&r(f.l,d+20,g+28,43,2.1),f.r&&r(f.r,A-20,g+28,43,2.1),f.led&&(n.beginPath(),n.arc(d+5,g-34,5,0,7),n.fill()),f.fn&&(r(ox[o++],p,g-22,48,2),s(f.fn,p,g+33,26,650)),f.globe){let v=p-34,M=g+30,R=18;s("fn",p+27,g+32,34,560),n.lineWidth=2.2,n.beginPath(),n.arc(v,M,R,0,Math.PI*2),n.stroke(),n.beginPath(),n.ellipse(v,M,R*.45,R,0,0,Math.PI*2),n.moveTo(v-R,M),n.lineTo(v+R,M),n.moveTo(v,M-R),n.lineTo(v,M+R),n.moveTo(v-13,M-7),n.lineTo(v+13,M-7),n.moveTo(v-13,M+7),n.lineTo(v+13,M+7),n.stroke()}f.touch&&(n.lineWidth=2,n.globalAlpha=.35,n.beginPath(),n.arc(p,g,Math.min(_,m)-.12*80,0,Math.PI*2),n.stroke(),n.globalAlpha=1)}let a=new hi(e);return a.colorSpace=nn,a.anisotropy=8,a}function lx(i,t){let e=document.createElement("canvas");e.width=Math.round(i/.125)*8,e.height=Math.round(t/.125)*8;let n=e.getContext("2d");n.fillStyle="#000";for(let r=4;r<e.height;r+=8)for(let o=4;o<e.width-2;o+=8)n.beginPath(),n.arc(o,r,2,0,Math.PI*2),n.fill();let s=new hi(e);return s.anisotropy=16,s}function Vp(i,t,e,n,s,r=.045,o=null){let a=Ti(i-r*2,t-r*2,e-r,0,0,n-r);o&&a.holes.push(o);let l=new js(a,{depth:s-r*2,bevelEnabled:!0,bevelThickness:r,bevelSize:r,bevelSegments:3,curveSegments:20});return l.translate(0,0,r),l}var Qp=.006,Gp=-.15,cx=.15,os="Escape F1 F2 F3 F4 F5 F6 F7 F8 F9 F10 F11 F12 Power Backquote Digit1 Digit2 Digit3 Digit4 Digit5 Digit6 Digit7 Digit8 Digit9 Digit0 Minus Equal Backspace Tab KeyQ KeyW KeyE KeyR KeyT KeyY KeyU KeyI KeyO KeyP BracketLeft BracketRight Backslash CapsLock KeyA KeyS KeyD KeyF KeyG KeyH KeyJ KeyK KeyL Semicolon Quote Enter ShiftLeft KeyZ KeyX KeyC KeyV KeyB KeyN KeyM Comma Period Slash ShiftRight Fn ControlLeft AltLeft MetaLeft Space MetaRight AltRight ArrowLeft ArrowUp ArrowDown ArrowRight".split(" ");function hx(){let i=h=>h-276,t=h=>268-h,e=Math.PI,n=new Vn,s=i(362),r=t(172),o=36;n.moveTo(i(116),t(116)),n.lineTo(i(310.6),t(116)),n.absarc(s,r,76,Math.atan2(56,-51.4),Math.atan2(-62,-44)+2*e,!1),n.lineTo(i(318),t(384)),n.absarc(i(282),t(384),o,0,-e/2,!0),n.lineTo(i(230),t(420)),n.absarc(i(230),t(384),o,-e/2,-e,!0),n.lineTo(i(194),t(232)),n.lineTo(i(116),t(232)),n.absarc(i(116),t(196),o,-e/2,-e,!0),n.lineTo(i(80),t(152)),n.absarc(i(116),t(152),o,e,e/2,!0);let a=new Vn;a.absarc(s,r,52,0,2*e,!1);let l=.96,c=new Vn;return c.absarc(s,r,110,-l,l,!1),c.absarc(s+98*Math.cos(l),r+98*Math.sin(l),12,l,l+e,!1),c.absarc(s,r,86,l,-l,!0),c.absarc(s+98*Math.cos(l),r-98*Math.sin(l),12,e-l,2*e-l,!1),[n,a,c]}function qp(i,t){let{W:e,D:n,T:s,LH:r,SW:o,SH:a,CHIN:l}=Tn,c=new sn,h=s+.003,u=-n/2+1+ti/2,f=.36,p=.06,_=Vp(e,n,1,1,s,.045,new fi(Ti(Ei+p*2,ti+p*2,.4).getPoints(10).map(q=>new _t(q.x,q.y-u)).reverse()));_.rotateX(-Math.PI/2);let m=new Yt(_,i.alu);c.add(m);let d=(q,nt,O,F,ct=s*.5)=>{let C=new Yt(new Cs(.04,F,O,2,Math.min(F,O)*.45),i.port);C.position.set(q*(e/2+.003),ct,nt),c.add(C)};d(-1,-8.4,1.6,.3),d(-1,-6.4,.86,.28),d(-1,-5.1,.86,.28),d(-1,-3.7,.36,.36),d(1,-8.4,1.45,.36),d(1,-6.4,.86,.28),d(1,-4,2.3,.12);let A=new Yt(new Gn(Ti(6.2,.34,.17),8),i.well);A.position.set(0,s-.2,n/2+.003),A.material=i.hinge,c.add(A);for(let q of[-1,1])for(let nt of[-1,1]){let O=new Yt(new Fo(.62,.62,.1,28),i.feet);O.position.set(q*(e/2-2),-.05,nt*(n/2-2)),c.add(O)}let v=new Gn(Ti(Ei+p*2,ti+p*2,.4),8),M=new Yt(v,i.well);M.rotation.x=-Math.PI/2,M.position.set(0,s,u),M.visible=!1;let R=new Yt(v,i.well);R.rotation.x=-Math.PI/2,R.position.set(0,s-f,u);let T=new Yt(new js((()=>{let q=Ti(Ei+p*2+.2,ti+p*2+.2,.5);return q.holes.push(new fi(Ti(Ei+.02,ti+.02,.36).getPoints(10).reverse())),q})(),{depth:f-.07,bevelEnabled:!1,curveSegments:10}),i.well);T.rotation.x=-Math.PI/2,T.position.set(0,s-f,u);let w=new Yt(new Gn(Ti(Ei+p*2+.01,ti+p*2+.01,.4),10),i.alu);w.rotation.x=Math.PI/2,w.position.set(0,-.001,u),c.add(M,R,T,w);let P=sx(),y=new Da(new Cs(1,.3,1,2,.05),i.key,P.length),x=new hn;P.forEach((q,nt)=>{x.position.set(q.x-Ei/2,s+Gp,u-ti/2+q.z),x.scale.set(q.w,1,q.d),x.updateMatrix(),y.setMatrixAt(nt,x.matrix)}),c.add(y);let N=new Float32Array(P.length*12),z=new Float32Array(P.length*8),Z=[];P.forEach((q,nt)=>{[[-1,-1],[1,-1],[1,1],[-1,1]].forEach(([O,F],ct)=>{let C=q.x+O*q.w/2,b=q.z+F*q.d/2;N.set([C-Ei/2,h+Qp,u-ti/2+b],nt*12+ct*3),z.set([C/Ei,1-b/ti],nt*8+ct*2)}),Z.push(nt*4,nt*4+2,nt*4+1,nt*4,nt*4+3,nt*4+2)});let $=new tn;$.setAttribute("position",new rn(N,3)),$.setAttribute("uv",new rn(z,2)),$.setIndex(Z);let ot=new Yt($,new on({map:ax(P),color:15921908,transparent:!0,depthWrite:!1,toneMapped:!1}));ot.frustumCulled=!1,c.add(ot);let j=Ei/2+p+.14,ut=e/2-.3,G=ti+p*2,Mt=lx(ut-j,G);for(let q of[-1,1]){let nt=new Yt(new Jn(ut-j,G),new on({map:Mt,transparent:!0,opacity:.55,depthWrite:!1}));nt.rotation.x=-Math.PI/2,nt.position.set(q*(j+ut)/2,h+.012,u),c.add(nt)}let At=u+ti/2+.5+4.25,Ct=new Yt(new Gn(Ti(15.06,8.56,.58),8),i.hinge);Ct.rotation.x=-Math.PI/2,Ct.position.set(0,h,At),c.add(Ct);let Zt=new Yt(new Gn(Ti(15,8.5,.55),8),i.pad);Zt.rotation.x=-Math.PI/2,Zt.position.set(0,h+.015,At),c.add(Zt);let ee=new Yt(new Fo(.36,.36,e-6,24),i.hinge);ee.rotation.z=Math.PI/2,ee.position.set(0,s-.3,-n/2+.12),c.add(ee);let k=new sn;k.position.set(0,s+.02,-n/2+.45),k.rotation.x=-.2;let B=Vp(e,n,1,1,.48,.035);B.translate(0,n/2-.45,-.48),k.add(new Yt(B,i.alu));let D=new Yt(new Gn(Ti(e-.12,r-.12,.9,0,0,.26),12),i.glass);D.position.set(0,r/2,.01),k.add(D);let E=new Yt(ex(o,a,.55,.08),t);E.position.set(0,l+a/2,.03),k.add(E);let at=new Yt(new Gn(Ti(2.6,.62,0,0,0,.16),6),new on({color:0}));at.position.set(0,l+a-.18,.05),k.add(at);let tt=new Yt(new Ha(.075,20),i.lens);tt.position.set(0,l+a-.1,.06),k.add(tt),c.add(k);let H=new Yt(new Gn(hx(),24),i.mirror);H.scale.setScalar(.0135),H.rotation.y=Math.PI,H.position.set(0,n/2-.45,-.492);let it=new Yt(H.geometry,i.port);it.scale.copy(H.scale),it.rotation.copy(H.rotation),it.position.set(.025,H.position.y+.05,-.489),k.add(H,it);let W=new Float32Array(P.length),V=new hn,S=(q,nt)=>{if(W[q]===nt)return;W[q]=nt;let O=P[q],F=-nt*cx;V.position.set(O.x-Ei/2,s+Gp+F,u-ti/2+O.z),V.scale.set(O.w*(1-nt*.05),1,O.d*(1-nt*.05)),V.updateMatrix(),y.setMatrixAt(q,V.matrix),y.instanceMatrix.needsUpdate=!0;for(let ct=0;ct<4;ct++)N[q*12+ct*3+1]=h+Qp+F;$.attributes.position.needsUpdate=!0},et=(q,nt)=>P.findIndex(O=>Math.abs(q-O.x+Ei/2)<O.w/2+.1&&Math.abs(nt-u+ti/2-O.z)<O.d/2+.1);return Object.assign(c.userData,{well:M,setKey:S,keyAt:et,lid:k,screen:E,pad:Zt,keys:y,caps:P,padZ:At,padY:h+.015,padW:15,padD:8.5}),c}var Yr='-apple-system,"SF Pro Text","Helvetica Neue",Arial,sans-serif',Yp=["#ff5a1f","#ffb020","#ffe7c4","#6cc4ff"];function qu(i,t,e,n=Yp,s=0){i.fillStyle=n[0],i.fillRect(0,0,t,e);let r=(o,a,l,c,h=1,u=0)=>{i.save(),i.translate(o*t,a*e),i.rotate(u),i.scale(h,1);let f=i.createRadialGradient(0,0,0,0,0,l*t);f.addColorStop(0,c),f.addColorStop(.55,c+"b0"),f.addColorStop(1,c+"00"),i.fillStyle=f,i.fillRect(-t*2,-e*2,t*4,e*4),i.restore()};r(.9,.02,.42,n[3],1.5,-.5),r(.72,.3,.3,n[2],1.9,-.6),r(.2,.92,.5,n[1],1.7,-.35),r(.46,.55,.16,n[2],3.2,-.62),r(.02,.1,.4,n[0],1.2,.3)}var lr=class{constructor(t=1536,e=998){let n=this.c=document.createElement("canvas");n.width=t,n.height=e,this.x=n.getContext("2d"),this.W=t,this.H=e,this.tex=new hi(n),this.tex.colorSpace=nn,this.tex.anisotropy=8,this.mat=new on({map:this.tex}),this.key=null,this.bg=null}wall(t=Yp){let e=t.join();this.wk!==e&&(this.wk=e,this.bg=document.createElement("canvas"),this.bg.width=this.W,this.bg.height=this.H,qu(this.bg.getContext("2d"),this.W,this.H,t)),this.x.drawImage(this.bg,0,0)}draw(t,e){this.key!==t&&(this.key=t,this.x.save(),e(this.x,this.W,this.H),this.x.restore(),this.tex.needsUpdate=!0)}bar(t,e,n="Finder",s=!0){let r=e/1512;t.fillStyle="rgba(255,255,255,.96)",t.textBaseline="middle",t.textAlign="left";let o=24*r;for(let[a,l]of[n,"File","Edit","View","Window"].entries())t.font=`${a?500:700} ${15*r}px ${Yr}`,t.fillText(l,o,18*r),o+=t.measureText(l).width+22*r;s&&(t.textAlign="right",t.font=`600 ${15*r}px ${Yr}`,t.fillText(new Date().toLocaleTimeString([],{hour:"numeric",minute:"2-digit"}),e-22*r,18*r),t.textAlign="left")}},Wo=(i,t,e,n,s,r)=>{i.beginPath(),i.roundRect(t,e,n,s,r)},D0={play:i=>{i.beginPath(),i.moveTo(-15,-14),i.lineTo(4,0),i.lineTo(-15,14),i.closePath(),i.fill(),i.fillRect(8,-14,5,28),i.fillRect(17,-14,5,28)},mission:i=>{i.strokeRect(-20,-15,17,13),i.strokeRect(3,-15,17,13),i.strokeRect(-20,4,17,13),i.strokeRect(3,4,17,13)},shot:i=>{i.beginPath();for(let[t,e]of[[-1,-1],[1,-1],[1,1],[-1,1]])i.moveTo(t*18,e*8),i.lineTo(t*18,e*16),i.lineTo(t*9,e*16);i.stroke(),i.beginPath(),i.arc(0,0,6,0,7),i.stroke()},mute:i=>{i.beginPath(),i.moveTo(-18,-6),i.lineTo(-10,-6),i.lineTo(0,-14),i.lineTo(0,14),i.lineTo(-10,6),i.lineTo(-18,6),i.closePath(),i.fill(),i.beginPath(),i.moveTo(8,-6),i.lineTo(20,6),i.moveTo(20,-6),i.lineTo(8,6),i.stroke()},desk:i=>{i.strokeRect(-19,-14,38,25),i.fillRect(-10,16,20,3)},grid:i=>{for(let t=-1;t<2;t++)for(let e=-1;e<2;e++)i.fillRect(t*13-4,e*13-4,8,8)}},N0=[["play","Play"],["mission","Mission Control"],["shot","Screenshot"],["mute","Mute"],["desk","Desktop"],["grid","Apps"]],An=.115,yn=.18,U0={top:["Track",.5,yn/2],left:["Brightness",An/2,.5],right:["Volume",1-An/2,.5],bottom:["Seek",.5,1-yn/2]},F0=(i,t)=>{let e=[["left",i/An],["right",(1-i)/An],["top",t/yn],["bottom",(1-t)/yn]].sort((n,s)=>n[1]-s[1])[0];return e[1]<1?e[0]:null},Ai=i=>[An+(i%3+.5)/3*(1-2*An),yn+((i/3|0)+.5)/2*(1-2*yn)],O0=(i,t)=>{let e=(n,s)=>Math.min(s-1,Math.max(0,n*s|0));return e((t-yn)/(1-2*yn),2)*3+e((i-An)/(1-2*An),3)},ar={sun:i=>{i.beginPath(),i.arc(0,0,6,0,7),i.fill(),i.beginPath();for(let t=0;t<8;t++){let e=t*Math.PI/4;i.moveTo(Math.cos(e)*10,Math.sin(e)*10),i.lineTo(Math.cos(e)*14,Math.sin(e)*14)}i.stroke()},vol:i=>{i.beginPath(),i.moveTo(-13,-5),i.lineTo(-7,-5),i.lineTo(1,-11),i.lineTo(1,11),i.lineTo(-7,5),i.lineTo(-13,5),i.closePath(),i.fill(),i.beginPath(),i.arc(1,0,8,-.9,.9),i.stroke(),i.beginPath(),i.arc(1,0,14,-.9,.9),i.stroke()},skip:(i,t)=>{i.save(),i.scale(t,1),i.beginPath(),i.moveTo(-12,-9),i.lineTo(0,0),i.lineTo(-12,9),i.closePath(),i.moveTo(0,-9),i.lineTo(12,0),i.lineTo(0,9),i.closePath(),i.fill(),i.fillRect(12,-9,3,18),i.restore()}};function cl(i,t,e,n,s,r){let o=n/1044,a=7*o,l="#0b0c0d",c="#1a0d05",h=n*(1-2*An)/3,u=s*(1-2*yn)/2;i.textBaseline="middle",i.lineJoin=i.lineCap="round",N0.forEach(([R,T],w)=>{let P=r.hot===w&&!r.edge,y=r.tapped===w?.93:1,[x,N]=Ai(w),z=t+x*n,Z=e+N*s,$=(h-a*2)*y,ot=(u-a*2)*y;Wo(i,z-$/2,Z-ot/2,$,ot,36*o),i.fillStyle=P?l:"rgba(255,255,255,.40)",i.fill(),i.save(),i.translate(z,Z-18*o),i.scale(1.7*o,1.7*o),i.fillStyle=i.strokeStyle=P?"#ffb020":c,i.lineWidth=3,D0[R](i),i.restore(),i.fillStyle=P?"#fff":c,i.font=`650 ${23*o}px ${Yr}`,i.textAlign="center",i.fillText(T,z,Z+46*o)});let f=(R,T,w,P,y,x)=>{let N=r.edge===R;return i.save(),Wo(i,T,w,P,y,Math.min(P,y)/2),i.clip(),i.fillStyle=N?l:"rgba(11,12,13,.24)",i.fillRect(T,w,P,y),x!=null&&(i.fillStyle=N?"#ff5a1f":"rgba(255,255,255,.72)",y>P?i.fillRect(T,w+y*(1-x),P,y):i.fillRect(T,w,P*x,y)),i.restore(),N},p=a*1.7,g=An*n-p*2,_=s*(1-2*yn)-a*2,m=n*(1-2*An)-a*2,d=yn*s-p*2,A=e+yn*s+a,v=t+An*n+a,M=(R,T,w,P,y)=>{i.save(),i.translate(R,T),i.scale(w*o,w*o),i.fillStyle=i.strokeStyle=P,i.lineWidth=3,y(i),i.restore()};for(let[R,T,w,P]of[["left",t+p,r.light,ar.sun],["right",t+n-p-g,r.vol,ar.vol]]){let y=f(R,T,A,g,_,w),x=T+g/2;M(x,A+_-40*o,1.5,y?"#fff":c,P),i.textAlign="center",i.fillStyle=y||w<.88?"#fff":c,i.font=`850 ${(y?36:26)*o}px Archivo,${Yr}`,i.fillText(String(Math.round(w*100)),x,A+36*o)}{let R=e+p,T=f("top",v,R,m,d),w=T?"#fff":c,P=R+d/2;M(v+46*o,P,1.35,w,y=>ar.skip(y,-1)),M(v+m-46*o,P,1.35,T?"#ffb020":w,y=>ar.skip(y,1)),i.textAlign="center",i.fillStyle=w,i.font=`700 ${25*o}px ${Yr}`,i.fillText(r.song||"Dawn",v+m/2,P)}{let R=e+s-p-d,T=f("bottom",v,R,m,d,r.seek),w=R+d/2,P=Math.round(r.seek*214),y=x=>`${x/60|0}:${String(x%60).padStart(2,"0")}`;i.fillStyle=T?"#fff":c,i.font=`700 ${25*o}px ${Yr}`,i.textAlign="left",i.fillText(y(P),v+34*o,w),i.textAlign="right",i.fillStyle=T||r.seek<.86?"#fff":c,i.fillText("-"+y(214-P),v+m-34*o,w)}}function Zp(i,t){let e=["pad",t.act,t.hot,t.edge,t.tapped,Math.round(t.vol*60),Math.round(t.light*60),Math.round(t.seek*90),t.song,t.trail.length,t.done,t.x?.toFixed(2),t.y?.toFixed(2)].join("|");i.draw(e,(n,s,r)=>{i.wall(),t.tapped,i.bar(n,s);let o=s*.68,a=o*.567,l=(s-o)/2,c=(r-a)/2+16;n.save(),n.shadowColor="rgba(80,20,0,.35)",n.shadowBlur=70,n.shadowOffsetY=26,Wo(n,l,c,o,a,60),n.fillStyle="rgba(255,255,255,.30)",n.fill(),n.restore(),Wo(n,l,c,o,a,60);let h=n.createLinearGradient(0,c,0,c+a);h.addColorStop(0,"rgba(255,255,255,.42)"),h.addColorStop(1,"rgba(255,255,255,.12)"),n.fillStyle=h,n.fill(),n.lineWidth=3,n.strokeStyle="rgba(255,255,255,.75)",n.stroke();let u=p=>l+p*o,f=p=>c+p*a;if(t.act===0&&cl(n,l,c,o,a,t),t.light<1&&(n.fillStyle=`rgba(0,0,0,${(1-t.light)*.5})`,n.fillRect(0,0,s,r)),t.act===1&&t.trail.length>1){n.lineJoin=n.lineCap="round";let p=()=>{n.beginPath(),t.trail.forEach(([g,_],m)=>m?n.lineTo(u(g),f(_)):n.moveTo(u(g),f(_)))};p(),n.lineWidth=34,n.strokeStyle="#0b0c0d",n.stroke(),p(),n.lineWidth=12,n.strokeStyle="#ffb020",n.stroke(),t.done&&(n.save(),n.translate(l+o/2,c+a/2),n.scale(3,3),n.fillStyle=n.strokeStyle="#0b0c0d",n.lineWidth=3.4,D0.shot(n),n.restore())}t.x!=null&&t.act!==1&&(n.beginPath(),n.arc(u(t.x),f(t.y),15,0,7),n.fillStyle="#fff",n.fill(),n.lineWidth=5,n.strokeStyle="#0b0c0d",n.stroke()),t.done&&t.act===1&&t.flash>0&&(n.fillStyle=`rgba(255,255,255,${t.flash})`,n.fillRect(0,0,s,r))})}function $p(i,t){let e=[t.act,t.hot,t.edge,t.tapped,Math.round(t.vol*40),Math.round(t.light*40),Math.round(t.seek*60),t.trail.length,t.done].join("|");i.draw(e,(n,s,r)=>{let o=n.createLinearGradient(0,0,s,r);o.addColorStop(0,"#e2a25c"),o.addColorStop(.5,"#d68f48"),o.addColorStop(1,"#cb803c"),n.fillStyle=o,n.fillRect(0,0,s,r),n.lineJoin=n.lineCap="round",n.textAlign="center",n.textBaseline="middle";let a="#fffaf0",l="rgba(255,240,214,.34)",c=7,h=s*(1-2*An)/3,u=r*(1-2*yn)/2,f=T=>{n.shadowColor=T?"#fff2d0":"transparent",n.shadowBlur=T?44:0};if(t.act===1){n.fillStyle="rgba(255,240,214,.4)";for(let T=1;T<16;T++)for(let w=1;w<9;w++)n.beginPath(),n.arc(T*s/16,w*r/9,4,0,7),n.fill();t.trail.length>1&&(f(!0),n.strokeStyle=a,n.lineWidth=26,n.beginPath(),t.trail.forEach(([T,w],P)=>P?n.lineTo(T*s,w*r):n.moveTo(T*s,w*r)),n.stroke(),t.done&&(n.save(),n.translate(s/2,r/2),n.scale(4,4),n.lineWidth=3.4,n.fillStyle=a,D0.shot(n),n.restore()));return}N0.forEach(([T,w],P)=>{let y=t.hot===P&&!t.edge,[x,N]=Ai(P),z=x*s,Z=N*r,$=t.tapped===P?.92:1,ot=(h-c*2)*$,j=(u-c*2)*$;f(y),Wo(n,z-ot/2,Z-j/2,ot,j,40),n.fillStyle=y?a:l,n.fill(),f(!1),n.fillStyle=n.strokeStyle=y?"#ff4a12":"#fff8ea",n.save(),n.translate(z,Z-22),n.scale(2.2,2.2),n.lineWidth=3.2,D0[T](n),n.restore(),n.font=`750 30px ${Yr}`,n.fillText(w.split(" ")[0],z,Z+56)});let p=c*1.7,g=An*s-p*2,_=r*(1-2*yn)-c*2,m=s*(1-2*An)-c*2,d=yn*r-p*2,A=yn*r+c,v=An*s+c,M=(T,w,P,y,x,N)=>{let z=t.edge===T;f(z),Wo(n,w,P,y,x,Math.min(y,x)/2),n.fillStyle=z?"rgba(255,240,214,.5)":"rgba(255,240,214,.24)",n.fill(),f(!1),N!=null&&(n.save(),n.clip(),n.fillStyle=z?a:"rgba(255,244,224,.62)",x>y?n.fillRect(w,P+x*(1-N),y,x):n.fillRect(w,P,y*N,x),n.restore())},R=(T,w,P,y)=>{n.save(),n.translate(T,w),n.scale(1.9,1.9),n.lineWidth=3,n.fillStyle=n.strokeStyle=P,y(n),n.restore()};M("left",p,A,g,_,t.light),M("right",s-p-g,A,g,_,t.vol),M("top",v,p,m,d,null),M("bottom",v,r-p-d,m,d,t.seek),R(p+g/2,A+_-46,"#ff4a12",ar.sun),R(s-p-g/2,A+_-46,"#ff4a12",ar.vol),R(v+64,p+d/2,"#fff8ea",T=>ar.skip(T,-1)),R(v+m-64,p+d/2,"#fff8ea",T=>ar.skip(T,1))})}var B0="#ff5a1f",hl="#f59a00",ul="#2a9df0",k0="#26292c",Yu="#7d868d",Zu="#e8321c",un=[["TOUCH","Your trackpad is a control pad",B0,"M4 5h16v14H4zM9 5v14M15 5v14M4 12h16"],["NOTCH","It finally does something",k0,"M3 5h18v14H3zM8 5v3.500h8V5"],["SLAP","Slap it. Things happen",Zu,"M7 12V6.500a1.500 1.500 0 0 1 3 0V11M10 10V4.500a1.500 1.500 0 0 1 3 0V11M13 10V6a1.500 1.500 0 0 1 3 0v6M16 10a1.500 1.500 0 0 1 3 0v4a6 6 0 0 1-6 6c-4 0-5.500-2-8-6.500 1-1 2.300-.8 3 .5"],["KNOCK","A secret rhythm runs an action",hl,"M5 12h.01M10 12h.01M17 12h.01M5 7v-.01M5 17v.01M10 7v-.01M10 17v.01M17 7v-.01M17 17v.01"],["HINGE","The lid is a dial",ul,"M4 19h16M5 19L9 5h11"],["CLEAN","Swipe big files away",B0,"M4 13h16v6H4zM6 13l2-8h8l2 8M16.500 16.200h.01"],["SNAP","Windows that know their place",ul,"M4 5h16v14H4zM12 5v14M12 12h8"],["SCROLL","Your mouse, your direction",Yu,"M7 8a5 5 0 0 1 10 0v8a5 5 0 0 1-10 0zM12 7v4"],["COPY","Every copy, remembered",B0,"M8 8h11v12H8zM5 16V4h11"],["STATS","CPU, memory and more, up top",k0,"M4 20V12M9 20V5M14 20v-9M19 20V8"],["WIDGETS","Forty-three of them, on your desktop",hl,"M4 4h7v7H4zM13 4h7v7h-7zM4 13h16v7H4z"],["AWAKE","Lid shut, still working",hl,"M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2M8 3v2.500M12 3v2.500"],["QUICK","macOS without the waiting",Zu,"M13 3L5 13.500h6L10 21l8-11h-6z"],["ALARM","Move it and it screams",Zu,"M6 16V11a6 6 0 0 1 12 0v5l2 2H4zM10 21h4"],["LIGHT","It knows when the room goes dark",hl,"M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8zM12 2.500v2M12 19.500v2M2.500 12h2M19.500 12h2M5.300 5.300l1.400 1.400M17.300 17.300l1.400 1.400M18.700 5.300l-1.400 1.400M6.700 17.300l-1.400 1.400"],["WEIGH","Your trackpad is a scale",Yu,"M4 9h16l-1.500 11h-13zM12 9V4M8 4h8"],["CLAP","Two claps, one command",B0,"M3 12h2M7 8v8M11 4v16M15 8v8M19 10v4"],["WAVE","A palm to the camera is enough",ul,"M4 7h11v10H4zM15 11l5-3v8l-5-3z"],["TICK","Time you can feel",k0,"M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16zM12 8v4.500l3 2"],["PORTS","Every cable, from above",ul,"M9 3v5M15 3v5M6.500 8h11v4a5.500 5.500 0 0 1-11 0zM12 17.500V21"],["POWER","Watts, heat and battery",hl,"M3 8h15v8H3zM21 11v2M10.500 9.500L8.500 12h3l-2 2.500"],["PODS","Left, right and case",Yu,"M7 4a3.500 3.500 0 0 1 3.500 3.500V20M17 4a3.500 3.500 0 0 0-3.500 3.500V20M7 4a3.500 3.500 0 0 0 0 7M17 4a3.500 3.500 0 0 1 0 7"],["WI-FI","Walk around, find the best spot",ul,"M3 9.500a13 13 0 0 1 18 0M6 13a8.500 8.500 0 0 1 12 0M9 16.300a4.300 4.300 0 0 1 6 0M12 20h.01"],["DISKS","See every read and write",k0,"M4 6h16v12H4zM4 14h16M16.500 16.200h.01"]];var q0=matchMedia("(hover: none), (pointer: coarse)").matches,$t,Xo,Ls,V0,Ku,jp,H0,qo,Ju,tm,Zr=0,z0=0,Ns=!1,cr=!0,ux=0,fl=0,Ri=i=>440*Math.pow(2,(i-69)/12),Ds=Math.random,Q0=[{name:"Dawn",by:"Tactile",beat:.62,chords:[[50,57,61,66],[47,54,62,66],[43,55,59,66],[45,57,61,64]],c:["#ff5a1f","#ffe0ae","#2f9df2"]},{name:"Clear Glass",by:"Tactile",beat:.5,chords:[[52,59,63,68],[49,56,64,68],[45,57,61,68],[47,59,63,66]],c:["#2596ee","#eaf8ff","#ffb020"]},{name:"Lid Shut",by:"Tactile",beat:.8,chords:[[45,52,60,64],[41,53,57,64],[48,55,60,64],[43,55,59,62]],c:["#0d1a25","#ff5a1f","#ffb020"]}],Y0=96,G0=0,W0=(i,t,e,n,s)=>{i.gain.setValueAtTime(1e-4,t),i.gain.exponentialRampToValueAtTime(Math.max(n,2e-4),t+e),i.gain.exponentialRampToValueAtTime(1e-4,t+e+s)};function Yo(){if($t)return;$t=new AudioContext,Xo=$t.createDynamicsCompressor();let i=Yo.m=$t.createGain();i.gain.value=Ns?0:1,Xo.connect(i).connect($t.destination),Ls=$t.createGain(),Ls.gain.value=1e-4,qo=$t.createAnalyser(),qo.fftSize=256,qo.smoothingTimeConstant=.78,Ju=new Uint8Array(qo.frequencyBinCount),Ls.connect(qo),Ls.connect(Xo),V0=$t.createGain(),V0.connect(Xo);let t=Yo.dl=$t.createDelay(1),e=$t.createGain(),n=$t.createBiquadFilter();t.delayTime.value=.41,e.gain.value=.42,n.type="lowpass",n.frequency.value=1700,t.connect(n).connect(e).connect(t),n.connect(Ls),H0=$t.createBuffer(1,$t.sampleRate*3,$t.sampleRate);let s=H0.getChannelData(0),r=0;for(let l=0;l<s.length;l++){let c=Ds()*2-1;r=(r+.02*c)/1.02,s[l]=r*2.6+c*.12}let o=(l,c,h,u)=>{let f=$t.createBufferSource(),p=$t.createBiquadFilter(),g=$t.createGain();return f.buffer=H0,f.loop=!0,p.type=u,p.frequency.value=c,p.Q.value=h,g.gain.value=l,f.connect(p).connect(g),f.start(0,Ds()*2),[g,p]},[a]=o(q0?.02:.05,620,.2,"lowpass");a.connect(Xo),[Ku,jp]=o(0,500,.9,"bandpass"),Ku.connect(Xo),Ls.gain.setTargetAtTime(cr?.5:0,$t.currentTime,1.4),Zr=$t.currentTime+.1,ux=performance.now(),tm=setInterval(fx,200)}function fx(){if($t.state!=="running"||document.hidden)return;if(!cr){Zr=$t.currentTime+.1;return}let i=Q0[G0];for(Zr<$t.currentTime-1&&(Zr=$t.currentTime+.05),fl+=.2,fl>Y0&&em(1);Zr<$t.currentTime+.5;){let t=i.chords[(z0/8|0)%i.chords.length],e=Zr,n=z0%8;if(n===0&&t.forEach((s,r)=>[-5,6].forEach(o=>{let a=$t.createOscillator(),l=$t.createBiquadFilter(),c=$t.createGain();a.type=r?"triangle":"sine",a.frequency.value=Ri(s),a.detune.value=o,l.type="lowpass",l.frequency.setValueAtTime(320,e),l.frequency.linearRampToValueAtTime(900,e+i.beat*4),l.frequency.linearRampToValueAtTime(320,e+i.beat*9),W0(c,e,i.beat*2.5,r?.034:.07,i.beat*7),a.connect(l).connect(c).connect(Ls),a.start(e),a.stop(e+i.beat*10)})),[0,3,5,6].includes(n)&&Ds()<.72){let s=t[1+(Ds()*3|0)]+(Ds()<.5?12:24),r=$t.createOscillator(),o=$t.createGain();r.frequency.value=Ri(s),W0(o,e,.012,.045,1.5),r.connect(o),o.connect(Ls),o.connect(Yo.dl),r.start(e),r.stop(e+1.7)}Zr+=i.beat,z0++}}var Vi={get track(){return Q0[G0]},get pos(){return fl},get playing(){return cr&&!Ns},get on(){return!!$t},toggle(){Yo(),Ns?($0(!1),cr=!0):cr=!cr,Ls.gain.setTargetAtTime(cr?.5:0,$t.currentTime,.25)},skip:em,seek(i){fl=i*Y0}};function em(i){G0=(G0+i+Q0.length)%Q0.length,fl=0,z0=0}function Z0(i){return!$t||Ns||!cr||$t.state!=="running"?null:(qo.getByteFrequencyData(Ju),Array.from({length:i},(t,e)=>Math.min(1,Ju[1+Math.floor(e/i*9)]/255*(.8+e/i*1.1))))}function $0(i){Ns=i,$t&&Yo.m.gain.setTargetAtTime(i?0:1,$t.currentTime,.05),dl()}var K0=()=>Ns;function nm(i){if(!$t||q0)return;let t=$t.currentTime;Ku.gain.setTargetAtTime(i*i*.5,t,.08),jp.frequency.setTargetAtTime(260+i*1500,t,.1)}var Kp=()=>$t&&!Ns&&!document.documentElement.classList.contains("boot")&&$t.state==="running"&&!document.hidden,Jp={},Ln=(i,t,e,n,s="sine",r=0,o=.004)=>{let a=$t.createOscillator(),l=$t.createGain(),c=$t.currentTime+r;a.type=s,a.frequency.setValueAtTime(i,c),a.frequency.exponentialRampToValueAtTime(t,c+e),W0(l,c,o,n,e),a.connect(l).connect(V0),a.start(c),a.stop(c+e+.05)},vn=(i,t,e,n,s=1,r="bandpass",o=0,a=.004)=>{let l=$t.createBufferSource(),c=$t.createBiquadFilter(),h=$t.createGain(),u=$t.currentTime+o;l.buffer=H0,c.type=r,c.Q.value=s,c.frequency.setValueAtTime(i,u),c.frequency.exponentialRampToValueAtTime(t,u+a+e),W0(h,u,a,n,e),l.connect(c).connect(h).connect(V0),l.start(u,Ds()*2),l.stop(u+a+e+.05)},dx=[0,2,4,7,9],px={key:()=>{let i=.92+Ds()*.16;vn(3400*i,1800,.035,.9,1.1),vn(900*i,500,.05,.6,1.4),Ln(170*i,82,.06,.16)},up:()=>{vn(4300,3e3,.022,.42,1.4),Ln(300,210,.025,.03)},space:()=>{vn(1500,700,.07,1.1,.9),Ln(120,58,.11,.3)},cog:(i=1)=>{let t=.9+.1*i;vn(9500,8200,.004,.5,1.6,"bandpass",0,4e-4);for(let[e,n,s]of[[4300,.022,.05],[6870,.016,.034],[10400,.01,.018]])Ln(e*t,e*t*.985,n,s,"sine",0,5e-4)},tick:()=>vn(5200,3800,.014,.35,2),hover:()=>{vn(2600,4200,.05,.16,1.2)},pop:()=>Ln(330+Ds()*90,760,.07,.09),snap:()=>{vn(900,260,.12,.6,.8),Ln(210,74,.13,.3),Ln(1240,1240,.2,.018,"triangle",.03)},whoosh:()=>vn(240,1500,.42,.55,.8,"bandpass",0,.28),sink:()=>vn(1400,180,.5,.5,.8,"bandpass",0,.2),word:()=>{q0||vn(380,1100,.16,.34,.8,"bandpass",0,.07),Ln(96,52,.2,.2,"sine",.1)},plug:()=>{Ln(Ri(69),Ri(69),.35,.09,"triangle"),Ln(Ri(76),Ri(76),.7,.09,"triangle",.13)},pods:()=>[62,69,74,78].forEach((i,t)=>Ln(Ri(i+12),Ri(i+12),.6,.05,"sine",t*.07)),lid:()=>{[[0,1,.9],[.13,.8,1.25]].forEach(([i,t,e])=>{vn(5200*t,2400*t,.012,1.5*e,2.2,"bandpass",i,.001),vn(1900*t,900*t,.03,1.1*e,1.6,"bandpass",i+.004,.001),Ln(1500*t,620*t,.022,.16*e,"triangle",i),Ln(230*t,90*t,.05,.26*e,"sine",i)}),Ln(96,40,.16,.34,"sine",.135)},on:()=>[50,57,66,74].forEach((i,t)=>Ln(Ri(i),Ri(i),1.5,.06,"triangle",t*.035)),smack:()=>{vn(2600,300,.2,2.2,.5,"lowpass"),Ln(190,38,.34,.8)},shutter:()=>{vn(4200,2400,.03,.9,1),vn(2600,1600,.05,.7,1,"bandpass",.075)},paper:()=>vn(1900+Ds()*1500,900,.09,.36,.7),riffle:()=>{for(let i=0;i<9;i++)vn(2100+i*180,1200,.05,.3,.8,"bandpass",i*.038)}},mx={word:160,whoosh:500,sink:500,tick:24,cog:34,pop:60,snap:90,hover:80,lid:600,on:900};function ce(i,t){if(q0&&(i==="whoosh"||i==="sink"))return;if($t&&!Ns&&$t.state!=="running"&&!document.hidden){let n=performance.now();$t.resume()?.then?.(()=>performance.now()-n<250&&Kp()&&ce(i,t),()=>{});return}if(!Kp())return;let e=performance.now();if(!(e-(Jp[i]||-1e4)<(mx[i]||0)))if(Jp[i]=e,i==="note"){let n=69+dx[t%5]+12*(t/5|0)-12;Ln(Ri(n),Ri(n),.42,.07,"triangle"),vn(3800,2600,.02,.3,1.4)}else px[i](t)}var im=!1,ju=-1,$u=0,dl=()=>{},tf=()=>!!$t&&$t.state==="running"&&!Ns,sm=()=>im,rm=i=>{dl=i,i()},X0=()=>{!$t||document.hidden||$t.state==="running"||$t.resume()?.then?.(()=>dl(),()=>{})};function gx(i){if((i.type==="pointerdown"||i.type==="keydown")&&(im=tf()),$t&&$t.state==="running"){let t=performance.now();ju===$t.currentTime&&t-$u>400?(clearInterval(tm),$t.close(),$t=null):t-$u>400&&(ju=$t.currentTime,$u=t)}$t||(Yo(),$t.onstatechange=()=>{dl(),X0()}),X0(),dl()}["pointerdown","pointerup","mousedown","mouseup","touchend","click","keydown"].forEach(i=>addEventListener(i,gx,{capture:!0,passive:!0}));document.addEventListener("visibilitychange",()=>{$t&&(ju=-1,document.hidden?$t.suspend():X0())});["focus","pageshow"].forEach(i=>addEventListener(i,X0));var Xe=(i,t=document)=>t.querySelector(i),pl=(i,t=document)=>[...t.querySelectorAll(i)],Zo=i=>`<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${i}"/></svg>`,$o={home:"M4 11l8-7 8 7v9h-5v-6H9v6H4z",shelf:"M4 13l3-8h10l3 8v6H4zM4 13h5l1 3h4l1-3h5",mirror:"M12 4a6 6 0 1 0 0 12 6 6 0 0 0 0-12zM8 20h8",tools:"M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z",prev:"M18 5v14L8 12zM6 5v14",next:"M6 5v14l10-7zM18 5v14",play:"M7 4v16l13-8z",pause:"M8 5v14M16 5v14",bolt:"M13 3L5 13.500h6L10 21l8-11h-6z",vol:"M4 9.500v5h3.500L12 18.500v-13L7.500 9.500zM15.500 9a4 4 0 0 1 0 6M18.200 6.500a7.500 7.500 0 0 1 0 11",pad:"M4 5h16v14H4zM9.300 5v14M14.700 5v14M4 12h16",draw:"M12 4a8 8 0 1 0 0 16 8 8 0 0 0 0-16z",snap:"M4 5h16v14H4zM12 5v14M12 12h8",lid:"M4 19h16M5 19L9 5h11",cup:"M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2",hand:"M7 12V6.500a1.500 1.500 0 0 1 3 0V11M10 10V4.500a1.500 1.500 0 0 1 3 0V11M13 10V6a1.500 1.500 0 0 1 3 0v6M16 10a1.500 1.500 0 0 1 3 0v4a6 6 0 0 1-6 6c-4 0-5.500-2-8-6.500 1-1 2.300-.8 3 .5",copy:"M8 8h11v12H8zM5 16V4h11",grid:"M5 5h5v5H5zM14 5h5v5h-5zM5 14h5v5H5zM14 14h5v5h-5z",screen:"M3 5h18v11H3zM9 20h6M12 16v4",file:"M6 3h8l4 4v14H6zM14 3v4h4"},yx=i=>`${i/60|0}:${String((i|0)%60).padStart(2,"0")}`;function om({chapters:i,live:t,mirror:e}){let n=Xe("#notch"),s=Xe("#n-min"),r=Xe("#n-open");s.innerHTML=`<span class="s-l"><i class="art"></i><i class="ic"></i><b class="s-t"></b></span><span class="s-r"><em class="mini">${"<u></u>".repeat(5)}</em><b class="s-v"></b><em class="mt"><u></u></em></span>`,r.innerHTML=`<div class="n-top"><div class="tabs" role="tablist" aria-label="Notch">${["home","shelf","mirror","tools"].map(w=>`<button role="tab" type="button" data-t="${w}" aria-label="${w[0].toUpperCase()+w.slice(1)}">${Zo($o[w])}</button>`).join("")}</div><span class="n-st"><span id="n-ang"></span><b id="n-bat"></b><i class="bat"><u></u></i></span></div>
  <div class="tab" data-p="home"><div class="pl"><i class="art big-art"></i><div class="pl-r"><b id="p-t"></b><span id="p-a"></span><button type="button" class="seek" aria-label="Skip ahead or back in the tune"><u></u></button><div class="ctl"><button type="button" data-c="prev" aria-label="Previous">${Zo($o.prev)}</button><button type="button" data-c="play" aria-label="Play or pause"></button><button type="button" data-c="next" aria-label="Next">${Zo($o.next)}</button><em class="mini">${"<u></u>".repeat(5)}</em></div></div></div><nav class="ch" aria-label="Chapters">${i.map(([w,P])=>`<a href="#${w}">${P}</a>`).join("")}</nav></div>
  <div class="tab" data-p="shelf"><a class="fl" data-dl href="https://github.com/RaksaOC/Tactile/releases/latest"><img src="/assets/mark-light.svg" alt="" width="69" height="60"><b>Tactile.dmg</b></a><a class="fl" href="https://github.com/RaksaOC/Tactile"><i>${Zo($o.file)}</i><b>Source code</b></a><p>Files wait here.<br>Take one.</p></div>
  <div class="tab" data-p="mirror"><canvas width="460" height="220" aria-hidden="true"></canvas><p>This page, mirrored.<br>On your Mac, it's you.</p></div>
  <div class="tab" data-p="tools"><div class="tm"><button type="button" id="tm" aria-label="Start or stop the timer"><svg viewBox="0 0 100 100"><circle cx="50" cy="50" r="43"/><circle class="v" cx="50" cy="50" r="43" pathLength="100" stroke-dasharray="100 100" transform="rotate(-90 50 50)"/></svg><b>Timer</b></button></div><dl id="n-live"></dl></div>`;let o=pl("[role=tab]",r),a=pl(".tab",r),l=pl(".art",n),c=pl(".mini",n),h=Xe("canvas",r),u=h.getContext("2d"),f="home",p=!1,g=null,_="",m="",d=w=>{f=w,o.forEach(P=>P.setAttribute("aria-selected",P.dataset.t===w)),a.forEach(P=>{let y=P.dataset.p===w;P.classList.toggle("on",y),P.inert=!y})};d("home"),o.forEach(w=>w.addEventListener("click",()=>{d(w.dataset.t),ce("tick")}));let A=w=>{w!==p&&(p=w,n.classList.toggle("open",w),s.setAttribute("aria-expanded",w),s.inert=w,r.inert=!w,ce(w?"pop":"hover"))};pl("[data-c]",r).forEach(w=>w.addEventListener("click",()=>{let P=w.dataset.c;P==="play"?Vi.toggle():Vi.skip(P==="next"?1:-1),Xe("#mute").setAttribute("aria-pressed",K0())})),Xe(".seek",r).addEventListener("click",w=>{let P=w.currentTarget.getBoundingClientRect();Vi.seek(Math.max(0,Math.min(1,(w.clientX-P.left)/P.width)))});let v=0,M=60,R=Xe("#tm");R.addEventListener("click",()=>{v=v?0:performance.now()+M*1e3,ce("snap")});let T=null;return navigator.getBattery?.().then(w=>T=w).catch(()=>{}),{set:A,get open(){return p},get busy(){return!!g},status(w){let P=w?w.k:"";if(P!==_&&(_=P,n.classList.toggle("st",!!w),w&&(Xe(".ic",s).innerHTML=Zo($o[w.ic]),s.classList.remove("sw"),s.offsetWidth,s.classList.add("sw"))),g=w,!w)return;let y=Xe(".s-t",s),x=Xe(".s-v",s),N=String(w.v??"");y.textContent!==w.t&&(y.textContent=w.t),x.textContent!==N&&(x.textContent=N),s.style.setProperty("--c",w.c||"#ffb020"),Xe(".mt",s).style.display=w.m==null?"none":"",w.m!=null&&(Xe(".mt u",s).style.transform=`scaleX(${w.m.toFixed(3)})`)},step(w,P,y){let x=Vi.track;l[0]._t!==x&&(l.forEach(ot=>{ot._t=x,ot.style.background=`radial-gradient(circle at 78% 18%,${x.c[2]},transparent 55%),radial-gradient(circle at 60% 55%,${x.c[1]},transparent 48%),${x.c[0]}`}),Xe("#p-t").textContent=x.name,Xe("#p-a").textContent=x.by);let N=Z0(5);if(c.forEach(ot=>[...ot.children].forEach((j,ut)=>{let G=N?.2+N[ut]*.95:.16;j._v=(j._v||0)+(G-(j._v||0))*Math.min(1,P*16),j.style.transform=`scaleY(${j._v.toFixed(3)})`})),v){let ot=(v-w)/1e3;ot<=0&&(v=0,ce("pods")),Xe("b",R).textContent=yx(Math.max(0,ot)),Xe(".v",R).setAttribute("stroke-dasharray",`${Math.max(0,ot/M)*100} 100`)}else Xe("b",R).textContent!=="1:00"&&(Xe("b",R).textContent="1:00",Xe(".v",R).setAttribute("stroke-dasharray","100 100"));if(!p)return;let z=Vi.playing&&Vi.on?"pause":"play";z!==m&&(m=z,Xe("[data-c=play]",r).innerHTML=Zo($o[z])),Xe(".seek u",r).style.transform=`scaleX(${(Vi.pos/Y0).toFixed(4)})`;let Z=t();Xe("#n-ang").textContent=Z[0][1];let $=T?T.level:.86;if(Xe("#n-bat").textContent=Math.round($*100)+"%",Xe(".bat u",r).style.width=$*100+"%",f==="tools"){let ot=Z.map(([ut,G,Mt])=>`<div><dt>${ut}</dt><dd>${G}</dd><i><u style="width:${Math.round(Mt*100)}%"></u></i></div>`).join(""),j=Xe("#n-live");j._h!==ot&&(j._h=ot,j.innerHTML=ot)}if(f==="mirror"&&e()){u.save(),u.translate(460,0),u.scale(-1,1);let ot=Math.max(460/y.width,220/y.height),j=y.width*ot,ut=y.height*ot;u.drawImage(y,(460-j)/2,(220-ut)/2,j,ut),u.restore()}}}}var vl='-apple-system,"SF Pro Text","Helvetica Neue",Arial,sans-serif',vx=`Archivo,${vl}`,Ve="#0b0c0d",Be="#ff5a1f",ke="#ffb020",Ci="#ffe7c4",Xn="#6cc4ff",as="#a6aaae",cs=2048,am=1331,He=1024,ls=Math.PI*2,mi=(i,t=0,e=1)=>Math.min(e,Math.max(t,i)),we=(i,t,e)=>mi((i-t)/(e-t)),pi=(i,t,e)=>i+(t-i)*e,Fs=i=>i*i*(3-2*i),Us=i=>1-Math.pow(1-i,4),$r=i=>1+2.4*Math.pow(i-1,3)+1.4*Math.pow(i-1,2),U,hs=(i,t,e,n,s)=>{U.beginPath(),U.roundRect(i,t,e,n,s)},oe=(i,t,e,n,s,r)=>{hs(i,t,e,n,s),U.fillStyle=r,U.fill()},qe=(i,t,e,n,s="rgba(11,12,13,.93)",r=56)=>{U.save(),U.shadowColor="rgba(0,20,40,.42)",U.shadowBlur=80,U.shadowOffsetY=32,oe(i,t,e,n,r,s),U.restore()},de=(i,t,e,n,s="#fff",r="left",o=vx,a=850)=>{U.font=`${a} ${n}px ${o}`,U.fillStyle=s,U.textAlign=r,U.textBaseline="middle",U.fillText(i,t,e)},_n=(i,t,e,n,s=as,r="left")=>de(i,t,e,n,s,r,vl,600),ei=(i,t,e,n)=>{U.beginPath(),U.arc(i,t,Math.max(0,e),0,ls),U.fillStyle=n,U.fill()},Ko=(i,t,e,n,s,r=1,o="#26282b")=>{U.lineCap="round",U.lineWidth=n,o&&(U.beginPath(),U.arc(i,t,e,0,ls),U.strokeStyle=o,U.stroke()),r>.002&&(U.beginPath(),U.arc(i,t,e,-Math.PI/2,-Math.PI/2+ls*r),U.strokeStyle=s,U.stroke())},yl=(i,t,e,n,s,r=1.9)=>{let o=un.find(a=>a[0]===i);U.save(),U.translate(t-n/2,e-n/2),U.scale(n/24,n/24),U.strokeStyle=s,U.lineWidth=r,U.lineJoin=U.lineCap="round",U.stroke(new Path2D(o[3])),U.restore()},ur=(i,t,e,n,s=22,r=0)=>{U.save(),hs(i,t,e,n,s),U.clip();let o=U.createLinearGradient(0,t,0,t+n);(r?["#0f2f57","#3f9bea","#bfe6ff","#fff3d6"]:[Xn,Ci,ke,Be]).forEach((a,l)=>o.addColorStop([0,.5,.72,1][l],a)),U.fillStyle=o,U.fillRect(i,t,e,n),ei(i+e*.36,t+n*.44,n*.12,"#fff6dd"),U.fillStyle="#0b2b3d",U.beginPath(),U.ellipse(i+e*.4,t+n*1.1,e*.62,n*.34,0,0,ls),U.fill(),U.restore()},ml=(i,t,e,n,s,r)=>{qe(i,t,e,n,"#fbfaf7",28),U.save(),hs(i,t,e,n,28),U.clip(),U.fillStyle="#efece5",U.fillRect(i,t,e,60),["#ff5f57","#febc2e","#28c840"].forEach((o,a)=>ei(i+36+a*32,t+30,10,o)),_n(s,i+e/2,t+31,24,"#5b5f63","center"),r?.(i,t+60,e,n-60),U.restore()},gl=(i,t,e,n,s="#d9d5cb",r=46)=>{for(let o=0;o<n;o++)oe(i,t+o*r,e*[1,.86,.94,.6][o%4],18,9,s)},lm=(i,t,e,n,s=5,r=ke,o=.15)=>{for(let a=0;a<s;a++){let l=.2+.8*Math.abs(Math.sin(n*(3.4+a%4*1.3)+a*2));oe(i+a*e*o*1.8,t-e*l/2,e*o,e*l,e*o*.5,r)}},_x=(i,t,e)=>oe(He-i/2,-60,i,t+60,e,"#000");var hr=(i,t)=>i%t,xx={TOUCH(i){let t=hr(i,4.8),e=[[0,...Ai(1)],[1,...Ai(5)],[1.9,...Ai(0)],[2.7,.943,.66],[3.5,.943,.26],[4.3,...Ai(1)],[9,...Ai(1)]],n=e.findIndex(g=>g[0]>t),s=e[n-1],r=e[n],o=Fs(mi((t-s[0])/(r[0]-s[0]-.3))),a=pi(s[1],r[1],o),l=pi(s[2],r[2],o),c=a>.89?"right":null,h=1380,u=h*.567,f=He-h/2,p=690-u/2;qe(f,p,h,u,"rgba(255,240,220,.62)",76),cl(U,f,p,h,u,{hot:c?-1:[1,5,0,1,1,1][[0,1,1.9,2.7,3.5,4.3].findLastIndex(g=>t>g+.35)]??1,edge:c,tapped:-1,vol:c?mi(1.05-l*.95):.4,light:.8,seek:.3,song:"Dawn"}),ei(f+a*h,p+l*u,24,"#fff"),U.lineWidth=8,U.strokeStyle=Ve,U.stroke()},NOTCH(i){let t=$r(we(i,.1,.6)),e=pi(230,1420,t),n=pi(50,500,t);if(_x(e,n,pi(24,84,mi(t))),t<.7)return;U.globalAlpha=we(i,.35,.7);let s=He-640,r=U.createLinearGradient(s,120,s+300,420);r.addColorStop(0,Be),r.addColorStop(1,ke),oe(s,118,310,310,56,r),de("Dawn",s+362,168,66),_n("Tactile",s+362,230,36),oe(s+362,290,420,14,7,"#333"),oe(s+362,290,420*mi(.3+i*.03),14,7,"#fff"),U.fillStyle="#fff";for(let[o,a]of[[s+400,-1],[s+616,1]])U.beginPath(),U.moveTo(o-20*a,350),U.lineTo(o+20*a,376),U.lineTo(o-20*a,402),U.fill();oe(s+486,350,15,52,5,"#fff"),oe(s+514,350,15,52,5,"#fff"),[[Xn,.56],[Ci,.45],[Be,.63]].forEach(([o,a],l)=>{let c=s+900+l*160;Ko(c,230,58,17,o,a*Us(we(i,.5,1.3))),de(Math.round(a*100),c,232,42,"#fff","center")}),lm(s+860,376,74,i,13,ke,.18),U.globalAlpha=1},SLAP(i){let t=hr(i,2.6),e=t>.5,n=we(t,.5,1.5);if(e)for(let o=0;o<3;o++)U.beginPath(),U.arc(1560,700,Us(mi(n-o*.1))*1300,0,ls),U.lineWidth=50*(1-n),U.strokeStyle=[ke,Be,Ci][o],U.globalAlpha=1-n,U.stroke(),U.globalAlpha=1;qe(440,470,1168,430);let s=U.createLinearGradient(500,530,810,840);s.addColorStop(0,Be),s.addColorStop(1,ke),oe(496,526,318,318,50,s),de(e?"Paused":"Dawn",872,606,92),_n(e?"One slap, 1.9 g":"Tactile",874,694,42),e?(oe(874,756,26,76,8,ke),oe(918,756,26,76,8,ke)):lm(874,794,80,i,14,ke,.2);let r=Math.sin(we(t,.38,.7)*Math.PI);U.save(),U.translate(1700-r*170,690),U.rotate(-.35-r*.3),yl("SLAP",0,0,330,"#fff",1.6),U.restore()},KNOCK(i){let t=hr(i,3.4),e=[.2,.45,.9,1.15,1.6],n=e.filter(r=>t>r).length,s=t>1.95;qe(424,410,1200,540),e.forEach((r,o)=>{let a=o<n,l=we(t,r,r+.4),c=584+[0,160,440,600,880][o];a&&l<1&&(U.globalAlpha=1-l,Ko(c,600,46+l*90,10,ke,1,null),U.globalAlpha=1),ei(c,600,46,a?s?"#35d07f":ke:"#2b2e31")}),de(s?"Unlocked":"Knock, knock",He,800,96,"#fff","center")},HINGE(i,t){let e=t.lid,n=e*Math.PI/180,s=760,r=960;U.beginPath(),U.moveTo(s,r),U.arc(s,r,470,0,-n,!0),U.closePath();let o=U.createRadialGradient(s,r,40,s,r,480);o.addColorStop(0,"rgba(255,176,32,.95)"),o.addColorStop(1,"rgba(255,90,31,.55)"),U.fillStyle=o,U.fill(),U.lineCap="round",U.lineWidth=46,U.strokeStyle="#fff",U.beginPath(),U.moveTo(s+600,r),U.lineTo(s,r),U.lineTo(s+Math.cos(n)*600,r-Math.sin(n)*600),U.stroke(),de(Math.round(e)+"\xB0",1130,620,330),_n("Volume follows the lid",1150,830,42,Ci)},CLEAN(i){let t=[["Old backup.zip",47,Be],["Everything old.zip",44,ke],["Installer (7).dmg",22,Xn],["Windows.iso",6,Ci]],e=hr(i,5.2),n=Math.min(3,e/1.3|0),s=Fs(we(e%1.3,.6,1.2)),r=240+t.slice(0,n).reduce((o,a)=>o+a[1],0)+Math.round(t[n][1]*s);for(let o=Math.min(3,n+2);o>=n;o--){let a=o-n-(o>n?s:0),l=o===n?s:0;U.save(),U.translate(He+330-l*1500,700+Math.max(0,a)*30),U.rotate(-l*.35+Math.max(0,a)*.04*(o%2?1:-1)),U.scale(1-Math.max(0,a)*.05,1-Math.max(0,a)*.05),qe(-280,-350,560,700,"#fffaf0",60),U.save(),hs(-280,-350,560,700,60),U.clip(),U.fillStyle=t[o][2],U.fillRect(-280,-350,560,350),U.restore(),oe(-75,-270,150,195,22,"rgba(255,255,255,.92)"),de(t[o][1],-230,118,170,Ve);let c=U.measureText(t[o][1]).width;de("GB",-212+c,152,60,Ve),_n(t[o][0],-228,256,42,Ve),l>.05&&(U.globalAlpha=mi(l*4),oe(40,-310,200,88,44,Ve),de("BIN",140,-264,44,"#fff","center")),U.restore()}de(r,250,610,300),de("GB free",262,800,92,Ci)},SNAP(i){let t=hr(i,3.8),e=$r(we(t,1,1.45)),n=$r(we(t,1.5,1.95)),s=(l,c,h)=>l.map((u,f)=>pi(u,c[f],h)),r=s([360,330,860,640],[20,74,996,1230],e),o=s([960,480,800,620],[1032,74,996,1230],n);ml(...o,"Photos",(l,c,h,u)=>{let p=(h-72)/2;for(let g=0;g<6;g++)g%3===1?oe(l+24+g%2*(p+24),c+24+(g/2|0)*(p*.68+24),p,p*.68,22,[ke,Ve,Xn][g/2|0]):ur(l+24+g%2*(p+24),c+24+(g/2|0)*(p*.68+24),p,p*.68)}),ml(...r,"Notes",(l,c,h)=>{de("Weekend",l+56,c+90,78,Ve),gl(l+56,c+180,h-140,9)});let a=Mx(t);if(a>0){qe(He-480,70-260*(1-Us(a)),960,210,"rgba(11,12,13,.92)",44);for(let l=0;l<4;l++){let c=He-440+l*226,h=104-260*(1-Us(a)),u=l===1;if(l===0&&oe(c,h,200,142,20,"#3a3d41"),l===1&&(oe(c,h,96,142,18,Be),oe(c+104,h,96,142,18,"#3a3d41")),l===2&&(oe(c,h,128,142,18,"#3a3d41"),oe(c+136,h,64,142,18,"#3a3d41")),l===3)for(let f=0;f<4;f++)oe(c+f%2*104,h+(f>>1)*75,96,67,16,"#3a3d41")}}},SCROLL(i){let t=(Math.sin(i*1.3)*.5+.5)*900,e=Math.cos(i*1.3);ml(300,170,900,1020,"Reading",(s,r,o)=>{U.save(),U.translate(0,-t),ur(s+50,r+50,o-100,420),de("Long read",s+50,r+560,84,Ve),gl(s+50,r+650,o-100,9),ur(s+50,r+1100,o-100,420,22,1),gl(s+50,r+1580,o-100,9),U.restore(),oe(s+o-26,r+30+t*.62,12,240,6,"#b9b5aa")}),qe(1390,330,380,660,"#f6f4ef",190),U.lineWidth=8,U.strokeStyle="#d9d5cb",U.beginPath(),U.moveTo(1580,340),U.lineTo(1580,620),U.stroke(),oe(1546,420,68,160,34,Ve),oe(1558,480+Math.sin(i*9)*26*Math.abs(e),44,40,14,Be),U.fillStyle=Be;let n=e>0?1:-1;U.beginPath(),U.moveTo(1580,800+60*n),U.lineTo(1530,800-10*n),U.lineTo(1630,800-10*n),U.fill()},COPY(i){let t=[["photo","Sunset","Image, just now"],[ke,"#FFB020","Colour, 1 min"],[Xn,"github.com/Tactile","Link, 4 min"],["#7d868d","Meeting moved to 3:30","Text, 9 min"],[Be,"Two files","Finder, 12 min"]],e=(i/.75|0)%5;qe(484,150,1080,1060),_n("Search clipboard",560,226,42),oe(520,280,1008,3,1,"#2b2e31"),t.forEach(([n,s,r],o)=>{let a=306+o*174;o===e&&oe(512,a,1024,162,40,Be),n==="photo"?ur(542,a+21,176,120,24):oe(542,a+21,176,120,24,o===e&&n===Be?Ve:n),de(s,760,a+60,48,"#fff","left",vl,720),_n(r,760,a+114,34,o===e?"#ffe2d2":as),_n("\u2318"+(o+1),1496,a+82,36,o===e?"#fff":"#6b7075","right")})},STATS(i){let t=e=>.3+.22*Math.sin(e*.5)+.2*Math.sin(e*.19+1)+.12*Math.sin(e*1.3);qe(300,210,920,420),qe(1260,210,490,420),qe(300,670,460,420),qe(800,670,950,420),de("CPU",360,280,46,ke),de(Math.round(t(i*5+24)*60)+"%",1160,282,70,"#fff","right");for(let e=0;e<26;e++){let n=t(i*5+e)*240;oe(360+e*31,590-n,20,n,10,e>22?Be:ke)}Ko(1505,440,120,38,Xn,.62),de("18",1505,430,84,"#fff","center"),_n("GB used",1505,492,30,as,"center"),de("48\xB0",530,860,170,"#fff","center"),_n("Cool and quiet",530,990,38,as,"center"),de("Network",860,742,46,Xn),[[Xn,1.7,0],[Be,2.3,60]].forEach(([e,n,s])=>{U.beginPath();for(let r=0;r<=60;r++){let o=950+s-Math.abs(Math.sin(r*.21*n+i*2)*Math.sin(r*.07+i))*130;r?U.lineTo(860+r*13.8,o):U.moveTo(860,o)}U.lineWidth=9,U.lineJoin="round",U.strokeStyle=e,U.stroke()})},WIDGETS(i,t){let e=t.widgets.filter(o=>o.complete&&o.naturalWidth),n=e.filter(o=>o.naturalWidth>500),s=e.filter(o=>o.naturalWidth<=500);[[n[0],236,150],[s[0],996,150],[s[1],1376,150],[s[2],236,520],[n[1],616,520],[s[3],1376,520],[s[4],236,890],[s[5],616,890],[n[2],996,890]].forEach(([o,a,l],c)=>{if(!o)return;let h=$r(we(i,c*.09,c*.09+.45)),u=o.naturalWidth>500?720:340;h<=0||(U.save(),U.translate(a+u/2,l+170),U.scale(h,h),U.drawImage(o,-u/2,-170,u,340),U.restore())})},AWAKE(i){let t=5040-(i|0),e=n=>String(n).padStart(2,"0");qe(424,330,1200,700,Ci,90),U.save(),U.translate(660,700),oe(-150,-90,270,250,70,Ve),U.lineWidth=38,U.strokeStyle=Ve,U.beginPath(),U.arc(130,20,62,-1.4,1.4),U.stroke(),U.lineWidth=20,U.lineCap="round";for(let n=0;n<3;n++){U.globalAlpha=.35+.35*Math.sin(i*2+n),U.strokeStyle=Be,U.beginPath();for(let s=0;s<12;s++)U.lineTo(-90+n*74+Math.sin(s*.6+i*3+n)*14,-130-s*13);U.stroke()}U.restore(),de(`${t/3600|0}:${e((t/60|0)%60)}:${e(t%60)}`,900,650,140,Ve),_n("left awake, lid shut",918,778,46,"#6b5a40")},QUICK(i){let t=hr(i,2.4),e=Us(we(t,.3,.42)),n=Fs(we(t,.3,1.5));[[200,e,"Tactile",Be],[1064,n,"Before","#7d868d"]].forEach(([s,r,o,a])=>{oe(s,220,784,780,44,"rgba(255,255,255,.16)"),r>0&&(U.save(),U.translate(s+392,610),U.scale(pi(.3,1,r),pi(.3,1,r)),U.globalAlpha=r,ml(-340,-330,680,660,"Window",(l,c,h)=>{ur(l+40,c+40,h-80,290),gl(l+40,c+380,h-80,4)}),U.restore()),oe(s+40,1050,704,26,13,"rgba(255,255,255,.25)"),oe(s+40,1050,704*r,26,13,a),de(o,s+40,1130,62)})},ALARM(i){let t=Math.sin(i*11)>0;U.fillStyle=t?"#ff2d14":"#8c0f04",U.fillRect(0,0,cs,am);for(let e=0;e<4;e++){let n=(i*.8+e/4)%1;U.globalAlpha=1-n,Ko(He,560,150+n*700,18,"#fff",1,null)}U.globalAlpha=1,U.save(),U.translate(He,540),U.rotate(Math.sin(i*30)*.18),yl("ALARM",0,0,430,"#fff",1.9),U.restore(),de("DON\u2019T TOUCH",He,1010,190,"#fff","center")},LIGHT(i){let t=Fs(.5+.5*Math.sin(i*1.1+1));U.fillStyle=`rgba(4,8,20,${.88*(1-t)})`,U.fillRect(0,0,cs,am);let e=200;U.save(),U.translate(He,560),U.rotate(i*.3);for(let n=0;n<12;n++)U.rotate(ls/12),oe(-16,-e-60-90*t,32,20+90*t,16,ke);U.restore(),ei(He,560,e,t>.35?ke:Ci),t<.98&&(U.save(),U.beginPath(),U.arc(He,560,e,0,ls),U.clip(),ei(He+95+t*420,500,e*.94,"#0a1a30"),U.restore()),de(Math.round(3+t*t*640)+" lux",He,1e3,170,"#fff","center")},WEIGH(i){let t=1-Math.exp(-i*3)*Math.cos(i*9),e=700-420*(1-Math.min(1,we(i,0,.35)**2));qe(474,830,1100,220,"#f3f5f7",70),de((184.2*mi(t,0,1.2)).toFixed(1),1080,942,150,Ve,"right"),de("g",1110,962,90,"#7d868d");let n=U.createRadialGradient(960,e-110,20,He,e-40,190);n.addColorStop(0,"#ffd27a"),n.addColorStop(1,"#ff7a1a"),ei(He,e-50+4,180,n),U.save(),U.translate(He+10,e-226),U.rotate(-.5),U.beginPath(),U.ellipse(60,0,74,30,0,0,ls),U.fillStyle="#2f8f4e",U.fill(),U.restore()},CLAP(i){let t=hr(i,3),e=62;qe(264,330,1520,700);for(let s=0;s<e;s++){let r=s/e,o=we(t,0,1.6),a=Math.exp(-((r-.35)**2)*900)+Math.exp(-((r-.55)**2)*900),l=20+(r<o?a*340+20*Math.abs(Math.sin(s*2.1)):0);oe(330+s*22.6,620-l/2,13,l,6,a>.2&&r<o?Be:"#5b5f63")}let n=t>1.7;de(n?"Two claps. Lights off.":"Listening",He,910,82,n?ke:as,"center")},WAVE(i){let t=hr(i,2.8),e=Fs(we(t,.7,1.5));U.save(),hs(300,190,1448,960,60),U.clip(),ur(300-e*1448,190,1448,960,0),ur(1748-e*1448,190,1448,960,0,1),U.restore(),U.lineWidth=12,U.strokeStyle="#fff",hs(300,190,1448,960,60),U.stroke();let n=pi(1500,560,Fs(we(t,.5,1.5)));U.save(),U.globalAlpha=1-we(t,1.5,1.9),U.translate(n,720),U.rotate(Math.sin(t*5)*.12),ei(0,0,200,"rgba(11,12,13,.55)"),yl("SLAP",0,0,260,"#fff",1.7),U.restore()},TICK(i){let t=1500-(i*1|0),e=t/1500,n=i%1;Ko(He,690,400,62,Be,e,"rgba(255,255,255,.22)");for(let s=0;s<60;s++)U.save(),U.translate(He,690),U.rotate(s/60*ls),oe(-4,-318,8,s%5?22:44,4,"rgba(255,255,255,.6)"),U.restore();U.save(),U.translate(He,690),U.rotate(t%60/60*-ls+(1-Us(n))*.1),oe(-7,-318,14,90,7,ke),U.restore(),de(`${t/60|0}:${String(t%60).padStart(2,"0")}`,He,700,210,"#fff","center")},PORTS(i){qe(624,330,800,560,"#c9ced3",44),oe(694,370,660,280,24,"#15171a"),oe(864,680,320,180,22,"#b4bac0"),[[0,90,Be,"Charger","140 W"],[0,330,Xn,"Fast disk","40 Gb/s"],[1,110,ke,"Display","4K, 60 Hz"],[1,370,Ci,"Camera card","128 GB"]].forEach(([n,s,r,o,a],l)=>{let c=Us(we(i,.2+l*.22,.7+l*.22)),h=330+s,u=n?1424:624,f=n?1:-1,p=u+f*pi(320,60,c);if(c<=0)return;U.globalAlpha=c,U.lineWidth=22,U.lineCap="butt",U.strokeStyle=r,U.beginPath(),U.moveTo(u+f*170,h),U.lineTo(p-f*40,h),U.stroke(),ei(u+f*(170-i*120%150),h,10,"#fff"),oe(n?u-6:u-64,h-24,70,48,14,"#f4f4f2"),qe(n?u+150:u-530,h-84,380,168,void 0,40);let g=n?u+190:u-490;de(o,g,h-28,46,"#fff","left",vl,720),_n(a,g,h+32,38,r===Ci?Ci:r),U.globalAlpha=1})},POWER(i){let t=Us(we(i,.1,1.4));qe(264,220,900,860),qe(1204,220,580,410,Be),qe(1204,670,580,410),_n("Battery",330,292,44,as),de(Math.round(pi(20,80,t))+"%",324,400,170),U.beginPath(),U.moveTo(330,1010);let e=Math.floor(60*t);for(let s=0;s<=e;s++)U.lineTo(330+s*12.8,980-400*(1-Math.exp(-s/24)));U.lineTo(330+e*12.8,1010),U.closePath();let n=U.createLinearGradient(0,560,0,1010);n.addColorStop(0,ke),n.addColorStop(1,"rgba(255,176,32,.12)"),U.fillStyle=n,U.fill(),de(Math.round(140*t)+" W",1494,420,190,Ve,"center"),_n("from the wall",1494,540,42,Ve,"center"),de("48\xB0",1494,860,170,"#fff","center"),_n("Fans at 1,510",1494,985,42,as,"center")},PODS(i){qe(204,330,1640,720,"#000",110),[["Left",56,Xn],["Case",45,Ci],["Right",63,Be]].forEach(([t,e,n],s)=>{let r=520+s*504,o=Us(we(i,.1+s*.12,1+s*.12));Ko(r,640,168,52,n,e/100*o,"#1d1f21"),de(Math.round(e*o),r,646,130,"#fff","center"),_n(t,r,920,48,as,"center")})},"WI-FI"(i){let t=i*.7,e=830+Math.cos(t)*470,n=690+Math.sin(t*1.6)*300,s=Math.hypot(e-480,n-400),r=-Math.round(38+s*.045);qe(224,170,1200,1020,"#eef4f8",50),U.save(),hs(224,170,1200,1020,50),U.clip(),[[760,Xn],[540,"#ffd98f"],[330,ke],[160,Be]].forEach(([o,a],l)=>{U.globalAlpha=.55,ei(480,400,o+Math.sin(i*2-l)*12,a)}),U.globalAlpha=1,U.lineWidth=14,U.strokeStyle=Ve;for(let[o,a,l,c]of[[830,170,830,560],[830,760,830,1190],[224,760,620,760],[1040,760,1424,760]])U.beginPath(),U.moveTo(o,a),U.lineTo(l,c),U.stroke();U.restore(),ei(480,400,30,Ve),ei(e,n,46+Math.sin(i*6)*6,"rgba(11,12,13,.25)"),ei(e,n,30,"#fff"),U.lineWidth=10,U.strokeStyle=Ve,U.stroke(),qe(1464,420,400,520);for(let o=0;o<4;o++)oe(1530+o*70,620-(o+1)*34,50,(o+1)*34,12,o<(r>-52?4:r>-62?3:2)?ke:"#333");de(r,1664,740,150,"#fff","center"),_n("dBm here",1664,860,42,as,"center")},DISKS(i){qe(264,260,1520,800),[["Read",Be,1,2840],["Write",Xn,.6,1210]].forEach(([t,e,n,s],r)=>{let o=460+r*370,a=Math.sin(i*(17+r*6))>0;ei(344,o-80,22,a?e:"#2b2e31"),de(t,390,o-78,56),de(Math.round(s*(.8+.2*Math.sin(i*3+r))).toLocaleString("en")+" MB/s",1710,o-78,60,e,"right");for(let l=0;l<56;l++){let c=14+150*n*Math.abs(Math.sin(l*.4-i*6)*Math.sin(l*.13+r+i));oe(330+l*24.8,o+150-c,15,c,7,e)}})}},Mx=i=>Math.min(we(i,.3,.55),1-we(i,1.05,1.3));function cm(i,t,e,n,s){i.key=null,i.draw("tool",(r,o)=>{U=r,U.setTransform(o/cs,0,0,o/cs,0,0),U.save(),U.setTransform(1,0,0,1,0,0),i.wall(n),U.restore(),i.bar(U,cs,"Tactile"),U.save();let a=Sx(e);U.translate(He,690),U.scale(a,a),U.translate(-He,-690),un[t][0]==="NOTCH"&&U.setTransform(o/cs,0,0,o/cs,0,0),xx[un[t][0]](e,s),U.restore()})}var _l=[.03,.13,.23,.33],Os=[[.58,0],[.71,2],[.84,1]],fr=.105;function hm(i,t,e,n){i.key=null,i.draw("copy",(s,r)=>{if(U=s,i.wall(t),U.setTransform(r/cs,0,0,r/cs,0,0),i.bar(U,cs),n<=0)return;let o=80,a=110,l=1130,c=1130,h=a+60,u=[{n:"Sunset",k:"Picture",src:[o+50,h+50,1030,430],dst:[o+50,h+50,1030,430],d:(y,x,N,z)=>ur(y,x,N,z,Math.min(24,z*.16))},{n:"Meet at 9, platform 4",k:"Text",src:[o+50,h+640,760,84],dst:[o+50,h+690,760,84],d:(y,x,N,z,Z)=>Z?de("Aa",y+N/2,x+z/2,z*.52,Ve,"center"):de("Meet at 9, platform 4",y,x+z/2,z*.74,Ve)},{n:"#FF5A1F",k:"Colour",src:[o+310,h+780,230,120],dst:[o+50,h+530,1030,130],d:(y,x,N,z)=>oe(y,x,N,z,Math.min(26,z*.22),Be)},{n:"Train tickets",k:"Link",src:[o+50,h+945,520,90],dst:null,d:(y,x,N,z,Z)=>{oe(y,x,N,z,z*.3,Xn),Z?yl("PORTS",y+N/2,x+z/2,z*.6,Ve):de("Train tickets",y+N/2,x+z/2,z*.44,Ve,"center")}}],f=_l.map(y=>we(e,y,y+fr)),p=Os.map(([y])=>we(e,y,y+fr)),g=Fs(we(e,.45,.55)),_=$r(mi(n));U.save(),U.translate(He,690),U.scale(.9+.1*_,.9+.1*_),U.translate(-He,-690),U.globalAlpha=mi(n*1.6);let m=p.map(y=>we(y,.78,.86)),d=(y,x,N)=>{Math.abs(y)>=1||(U.save(),U.translate(y*1500,0),ml(o,a,l,c,x,N),U.restore())};d(-g,"Weekend",()=>{de("Weekend",o+50,h+560,92,Ve),u.forEach(y=>y.d(...y.src)),[ke,null,Xn,Ve].forEach((y,x)=>y&&oe(o+50+x*260,h+780,230,120,26,y)),u.forEach((y,x)=>{let N=f[x],z=we(N,.12,.3)*(1-we(N,.75,1));if(z>0){let[Z,$,ot,j]=y.src;U.globalAlpha=z,U.lineWidth=12,U.strokeStyle=Be,hs(Z-14,$-14,ot+28,j+28,34),U.stroke(),U.fillStyle="rgba(255,90,31,.14)",U.fill(),U.globalAlpha=mi(n*1.6)}})}),d(1-g<1?-(1-g):1,"Invitation",()=>{u.forEach((y,x)=>{if(!y.dst)return;let N=Os.findIndex(j=>j[1]===x),[z,Z,$,ot]=y.dst;if(m[N]<1&&(U.setLineDash([16,16]),U.lineWidth=5,U.strokeStyle="#d3cec2",hs(z,Z,$,ot,24),U.stroke(),U.setLineDash([])),m[N]>0){U.save();let j=1+.05*Math.sin(m[N]*Math.PI);U.translate(z+$/2,Z+ot/2),U.scale(j,j),y.d(-$/2,-ot/2,$,ot),U.restore()}}),de("Come along",o+90,h+597,84,m[1]>0?"#fff":Ve),gl(o+50,h+830,900,4,"#e3dfd5",50)});let A=1270,v=700,M=f.map(y=>$r(we(y,.72,1))),R=M.reduce((y,x)=>y+mi(x),0);qe(A,a,v,c,"rgba(11,12,13,.95)",60),yl("COPY",A+82,a+80,56,ke,2.1),de("History",A+130,a+82,58),de(String(f.filter(y=>y>.72).length),A+v-60,a+82,58,ke,"right");let T=y=>a+150+M.slice(y+1).reduce((x,N)=>x+N,0)*238,w=-1;if(e>.52&&(w=Os[0][1],Os.forEach(([y,x])=>e>y+.02&&(w=x))),R<.05&&_n("Copy something",A+v/2,a+610,46,"#5b5f63","center"),e>.52){let y=a+150;Os.forEach(([N,z],Z)=>{let $=Z?Fs(we(e,N-.02,N+.02)):1;y=pi(y,T(z),$)});let x=we(e,.52,.56);U.globalAlpha=x,oe(A+24,y-4,v-48,222,44,Be),U.globalAlpha=1}u.forEach((y,x)=>{let N=M[x];if(f[x]<.7)return;let z=T(x),Z=w===x;U.save(),U.globalAlpha=mi(N),oe(A+50,z+22,210,170,28,x===1?"#fff":x===0?"#333":x===2?Be:Xn),x===2&&Z&&(U.lineWidth=6,U.strokeStyle="#fff",hs(A+50,z+22,210,170,28),U.stroke()),y.d(A+50,z+22,210,170,1),de(y.n.split(",")[0],A+292,z+82,50,"#fff","left",vl,720),_n(y.k,A+292,z+140,38,Z?"#ffe2d2":as),U.restore()});let P=(y,x,N,z,Z)=>{let $=Fs(z),ot=x.map((j,ut)=>pi(j,N[ut],$));ot[1]-=Math.sin($*Math.PI)*130,U.save(),U.shadowColor="rgba(0,20,40,.45)",U.shadowBlur=60,U.shadowOffsetY=26,y===u[1]&&oe(ot[0]-14,ot[1]-6,ot[2]+28,ot[3]+12,24,"#fff"),y.d(...ot,Z),U.restore()};u.forEach((y,x)=>{let N=we(f[x],.32,.74);N>0&&N<1&&P(y,y.src,[A+50,a+172,210,170],N,N>.6?1:0)}),Os.forEach(([,y],x)=>{let N=we(p[x],.36,.8);N>0&&N<1&&P(u[y],[A+50,T(y)+22,210,170],u[y].dst,N,N<.4?1:0)}),U.restore()})}var Sx=i=>.94+.06*$r(we(i,0,.35));var xn='-apple-system,"SF Pro Text","Helvetica Neue",Arial,sans-serif',um=(i,t=0,e=1)=>Math.min(e,Math.max(t,i)),fn=(i,t,e)=>um((i-t)/(e-t)),Ii=(i,t,e)=>i+(t-i)*e,xl=i=>i<.5?4*i*i*i:1-Math.pow(-2*i+2,3)/2,Kr=i=>1-Math.pow(1-i,4),Jr=i=>1+2.4*Math.pow(i-1,3)+1.4*Math.pow(i-1,2),Qi=(i,t,e,n=.28)=>Math.min(fn(i,t,t+n),1-fn(i,e-n,e)),fm=21.5,dr="#0b0c0d",nf=[["MetaLeft",5.7,6.1],["KeyC",5.8,6.05],["ShiftLeft",7,7.6],["MetaLeft",7,7.6],["KeyV",7.15,7.5],["AltRight",9.9,13.3]],Ze={drop:3.05,fill:3.55,copy:5.85,open:7.2,paste:8.5,play:12.9,next:16.4,bin1:18.75,bin2:19.6},sf=[[0,"Snap it."],[5.1,"Copy. Paste anything."],[9.7,"Touch it."],[13.8,"Ask the notch."],[17.9,"Swipe it clean."]],bx=[[0,1330,760],[.5,1330,760],[1.15,640,395],[2.1,900,70],[2.75,700,172],[3.1,700,172],[4.2,1240,560],[5.4,1480,560],[6.1,1480,560],[6.9,560,760],[7.5,640,720],[8.2,700,806],[8.7,700,806],[9.6,1010,1010],[13.8,1010,1010],[14.6,1024,30],[15.4,1010,215],[16.2,905,262],[17.2,905,262],[17.95,1150,640],[18.35,1150,640],[18.85,560,700],[19.2,1150,640],[19.7,560,700],[20.3,900,760],[21.5,1330,760]],dm=(i,t)=>{let e=i.findIndex(o=>o[0]>t);if(e<1)return i.at(-1).slice(1);let n=i[e-1],s=i[e],r=xl(fn(t,n[0],s[0]));return n.slice(1).map((o,a)=>Ii(o,s[a+1],r))},Jo=[330,370,800,640],wx=[960,250,820,700],ef=[14,58,1003,1180],Ex=[1031,58,1003,1180],pr;function rf(i){let t=[[10,.5,.5],[10.5,.943,.62],[11.1,.943,.26],[11.5,.36,.91],[12.2,.66,.91],[12.7,.243,.34],[13.4,.243,.34]],[e,n]=dm(t,i),s=i>Ze.play&&i<Ze.play+.16,r=F0(e,n);return{k:Qi(i,10,13.3),x:e,y:n,act:0,trail:[],done:!1,hot:r?-1:O0(e,n),edge:r,tapped:s?0:-1,vol:i<10.5?.35:Ii(.35,.86,xl(fn(i,10.5,11.1))),light:.8,seek:Ii(.3,.7,xl(fn(i,11.5,12.2))),song:"Dawn"}}function pm(i,t,e,n){i.key=null,i.draw("film",(s,r,o)=>{let a=r/2048;s.scale(a,a);let l=2048,c=o/a;pr||(pr=document.createElement("canvas"),pr.width=1024,pr.height=Math.round(c/2),qu(pr.getContext("2d"),pr.width,pr.height,e)),s.drawImage(pr,0,0,l,c);{let tt=s.createLinearGradient(0,0,0,300);tt.addColorStop(0,"#0b2d50"),tt.addColorStop(.17,"#0b2d50"),tt.addColorStop(1,"rgba(11,45,80,0)"),s.fillStyle=tt,s.fillRect(0,0,l,300)}let h=(tt,H,it,W,V)=>{s.beginPath(),s.roundRect(tt,H,it,W,V)},u=(tt,H,it,W,V,S="left")=>{s.font=W,s.fillStyle=V,s.textAlign=S,s.textBaseline="middle",s.fillText(tt,H,it)},f=(tt,H,it,W,V=18)=>{s.save(),h(tt,H,it,W,V),s.clip();let S=s.createLinearGradient(0,H,0,H+W);S.addColorStop(0,"#6cc4ff"),S.addColorStop(.5,"#ffe7c4"),S.addColorStop(.72,"#ffb020"),S.addColorStop(1,"#ff5a1f"),s.fillStyle=S,s.fillRect(tt,H,it,W),s.fillStyle="#fff6dd",s.beginPath(),s.arc(tt+it*.36,H+W*.46,W*.13,0,7),s.fill(),s.fillStyle="#134b63",s.beginPath(),s.ellipse(tt+it*.82,H+W*1.05,it*.4,W*.36,0,0,7),s.fill(),s.fillStyle="#0b2b3d",s.beginPath(),s.ellipse(tt+it*.36,H+W*1.1,it*.62,W*.32,0,0,7),s.fill(),s.restore()},p=xl(fn(t,20.6,21.4)),[g,_]=dm(bx,t),m=t>1.2&&t<Ze.drop,d=Jo,A=0;if(m){let[tt,H]=[640,395],it=1-.28*fn(t,1.6,2.4);d=[g-(tt-Jo[0])*it,_-(H-Jo[1])*it,Jo[2]*it,Jo[3]*it],A=Math.sin(t*7)*.012}else if(t>=Ze.drop){let tt=Jr(fn(t,Ze.drop,Ze.drop+.45));d=[700-310*.72,172-25*.72,800*.72,640*.72].map((it,W)=>Ii(it,ef[W],tt))}p&&(d=ef.map((tt,H)=>Ii(tt,Jo[H],p)));let v=Jr(fn(t,Ze.fill,Ze.fill+.45)),M=wx.map((tt,H)=>Ii(Ii(tt,Ex[H],v),tt,p)),R=(tt,H,it,W=0)=>{let[V,S,et,q]=tt;s.save(),s.translate(V+et/2,S+q/2),s.rotate(W),s.translate(-V-et/2,-S-q/2),s.save(),s.shadowColor="rgba(0,20,40,.45)",s.shadowBlur=60,s.shadowOffsetY=26,h(V,S,et,q,24),s.fillStyle="#fbfaf7",s.fill(),s.restore(),h(V,S,et,q,24),s.save(),s.clip(),s.fillStyle="#efece5",s.fillRect(V,S,et,50),["#ff5f57","#febc2e","#28c840"].forEach((nt,O)=>{s.fillStyle=nt,s.beginPath(),s.arc(V+30+O*27,S+25,8.5,0,7),s.fill()}),u(H,V+et/2,S+26,`650 20px ${xn}`,"#5b5f63","center"),it(V,S+50,et,q-50),s.restore(),s.restore()},T=()=>R(M,"Photos",(tt,H,it,W)=>{let S=(it-60)/2,et=Math.min(S*.68,(W-80)/3);for(let q=0;q<6;q++){let nt=tt+20+q%2*(S+20),O=H+20+(q/2|0)*(et+20);s.save(),s.filter="none",q===2||q===0||q===5?f(nt,O,S,et):(h(nt,O,S,et,18),s.fillStyle=["","#ffb020","","#101416","#6cc4ff"][q],s.fill()),q===2&&t>5.4&&t<9.6&&(h(nt-5,O-5,S+10,et+10,23),s.lineWidth=7,s.strokeStyle="#ff5a1f",s.stroke()),s.restore()}}),w=Jr(fn(t,Ze.paste,Ze.paste+.4))*(1-p),P=()=>R(d,"Notes",(tt,H,it,W)=>{let V=it/1003;u("Weekend",tt+56*V,H+78*V,`850 ${66*V}px Archivo,${xn}`,dr),["Book the boat","Call Mum","Bring the good camera"].forEach((et,q)=>{let nt=H+(168+q*58)*V;s.beginPath(),s.arc(tt+72*V,nt,13*V,0,7),s.lineWidth=3*V,s.strokeStyle="#ff5a1f",q?s.stroke():(s.fillStyle="#ff5a1f",s.fill()),u(et,tt+104*V,nt+1,`500 ${32*V}px ${xn}`,q?dr:"#9a9da1")});let S=H+356*V;if(w>.01){let et=620*V*Math.min(1.04,w),q=et*.62;f(tt+56*V,S,et,q,20*V)}else t%1<.55&&(s.fillStyle="#ff5a1f",s.fillRect(tt+56*V,S,4*V,40*V))},A);t<Ze.drop+.3||t>20.6?(T(),P()):(P(),T());let y=34;for(let[tt,H]of["Tactile","File","Edit","View","Window"].entries())u(H,y,23,`${tt?500:750} 21px ${xn}`,"#fff"),y+=s.measureText(H).width+30;u(new Date().toLocaleTimeString([],{hour:"numeric",minute:"2-digit"}),l-34,23,`600 21px ${xn}`,"#fff","right"),u("CPU 12%",l-160,23,`600 21px ${xn}`,"#fff","right");let x=["#ff5a1f","#0b0c0d","#ffb020","#2a9df0","#ffe7c4","#7d868d","#e8321c"],N=78,z=x.length*(N+14)+14,Z=l/2-z/2,$=c-112+130*fn(t,3.4,3.8)*(1-p);h(Z,$,z,102,30),s.fillStyle="rgba(255,255,255,.32)",s.fill(),s.lineWidth=2,s.strokeStyle="rgba(255,255,255,.6)",s.stroke(),x.forEach((tt,H)=>{!H&&n?.complete&&n.naturalWidth?s.drawImage(n,Z+12,$+15,83,72):(h(Z+14+H*(N+14),$+12,N,N,20),s.fillStyle=tt,s.fill())});let ot=Qi(t,1.85,3.25);if(ot>0){let tt=Kr(ot),H=860,it=1024-H/2,W=62-160*(1-tt),V=[[[0,0,1,1]],[[0,0,.5,1],[.5,0,.5,1]],[[0,0,.66,1],[.66,0,.34,1]],[[0,0,.5,.5],[.5,0,.5,.5],[0,.5,.5,.5],[.5,.5,.5,.5]]];s.save(),s.shadowColor="rgba(0,20,40,.4)",s.shadowBlur=50,s.shadowOffsetY=20,h(it,W,H,180,40),s.fillStyle="rgba(11,12,13,.90)",s.fill(),s.restore(),V.forEach((S,et)=>S.forEach(([q,nt,O,F],ct)=>{let C=it+30+et*204,b=et===1&&ct===0&&t>2.55;h(C+q*188+3,W+30+nt*120+3,O*188-6,F*120-6,13),s.fillStyle=b?"#ff5a1f":"rgba(255,255,255,.24)",s.fill()})),t>2.55&&(h(...ef,26),s.globalAlpha=fn(t,2.55,2.75)*(1-fn(t,3.05,3.2)),s.fillStyle="rgba(255,90,31,.20)",s.fill(),s.lineWidth=6,s.strokeStyle="#ff5a1f",s.stroke(),s.globalAlpha=1)}let j=Qi(t,Ze.open,Ze.paste+.2,.2);if(j>0){let tt=Kr(j),H=560,it=470,W=470,V=610+40*(1-tt);s.save(),s.globalAlpha=tt,s.shadowColor="rgba(0,20,40,.5)",s.shadowBlur=70,s.shadowOffsetY=30,h(W,V,H,it,34),s.fillStyle="rgba(11,12,13,.95)",s.fill(),s.shadowColor="transparent",[["photo","Image"],["photo","Image, just now"],["#FF5A1F","Colour"],["4 pm Friday","Text"],["invoice.pdf","File"]].slice(1).forEach(([et,q],nt)=>{let O=V+20+nt*108,F=t>7.9?nt===1&&!1:!1;(t<7.9&&nt===0||t>=7.9&&nt===0)&&(h(W+14,O,H-28,100,24),s.fillStyle="#ff5a1f",s.fill()),et==="photo"?f(W+32,O+14,112,72,13):(h(W+32,O+14,112,72,13),s.fillStyle=et[0]==="#"?"#ffb020":"rgba(255,255,255,.14)",s.fill(),u(et[0]==="#"?"":et.includes(".")?"PDF":"Aa",W+88,O+51,`800 28px ${xn}`,"#fff","center")),u(et==="photo"?"Sunset":et,W+170,O+36,`700 27px ${xn}`,"#fff"),u(q,W+170,O+68,`500 21px ${xn}`,"rgba(255,255,255,.66)")}),s.restore()}let ut=Qi(t,10,13.3);if(ut>0){let tt=Jr(ut),H=1120*(.9+.1*tt),it=H*.567,W=1024-H/2,V=660-it/2,S=rf(t),et=S.x,q=S.y,nt=S.edge,O=S.tapped>=0;s.save(),s.globalAlpha=Math.min(1,ut*1.4),s.shadowColor="rgba(0,20,40,.5)",s.shadowBlur=90,s.shadowOffsetY=34,h(W,V,H,it,64),s.fillStyle="rgba(214,232,246,.92)",s.fill(),s.shadowColor="transparent",cl(s,W,V,H,it,S),s.beginPath(),s.arc(W+et*H,V+q*it,17,0,7),s.fillStyle="#fff",s.fill(),s.lineWidth=6,s.strokeStyle=dr,s.stroke(),s.restore()}let G=Qi(t,17.75,20.5,.3);if(G>0){let tt=Jr(G),H=560,it=640,W=1024,V=690+(1-tt)*700;[["Portfolio.pdf",1,"#6cc4ff",9e9],["Everything old.zip",44,"#ffb020",19.2],["Old backup.zip",47,"#ff5a1f",18.35]].forEach(([S,et,q,nt],O)=>{let F=fn(t,nt,nt+.5),ct=xl(F)*-590-Kr(fn(t,nt+.42,nt+.9))*1500,C=Math.max(0,2-O-Kr(fn(t,18.75,19.15))-Kr(fn(t,19.6,20)));if(ct<-1900)return;s.save(),s.translate(W+ct,V+C*26),s.rotate(ct*32e-5+C*.035*(O%2?1:-1)),s.scale(1-C*.05,1-C*.05),s.shadowColor="rgba(0,20,40,.4)",s.shadowBlur=60,s.shadowOffsetY=26,h(-H/2,-it/2,H,it,54),s.fillStyle="#fffaf0",s.fill(),s.shadowColor="transparent",s.save(),s.clip(),s.fillStyle=q,s.fillRect(-H/2,-it/2,H,330),s.restore(),h(-74,-it/2+70,148,190,20),s.fillStyle="rgba(255,255,255,.92)",s.fill(),s.fillStyle=q;for(let rt=0;rt<4;rt++)s.fillRect(-42,-it/2+112+rt*30,rt===3?48:84,10);u(String(et),-H/2+44,108,`900 150px Archivo,${xn}`,dr);let b=s.measureText(String(et)).width;u("GB",-H/2+60+b,138,`850 52px Archivo,${xn}`,dr),u(S,-H/2+46,228,`650 36px ${xn}`,dr),ct<-40&&(s.globalAlpha=um(-ct/260),h(H/2-206,-it/2+36,170,76,38),s.fillStyle=dr,s.fill(),u("BIN",H/2-121,-it/2+75,`900 36px Archivo,${xn}`,"#fff","center")),s.restore()})}let Mt=t>Ze.play&&t<20.6,At=Mt,Ct=Qi(t,14.45,17.6,.34),Zt=Qi(t,Ze.copy,Ze.copy+1,.2)?["Copied","Sunset",Ze.copy,1]:Qi(t,3.6,4.8,.2)?["Snapped","Halves",3.6,1.2]:Qi(t,18.8,20.4,.2)?["Storage",t>Ze.bin2?"+91 GB":"+47 GB",18.8,1.6]:Qi(t,10.7,12.3,.2)?["Volume","",10.7,1.6]:null,ee=Zt?Qi(t,Zt[2],Zt[2]+Zt[3],.2):0,k=Mt?400:190,B=Ii(Ii(k,520,Kr(ee)),980,Ct?Jr(Ct):0),D=Ii(44,330,Ct?Jr(Ct):0);s.fillStyle="#000",h(1024-B/2,-40,B,D+40,Ii(20,54,Ct)),s.fill();let E=(tt,H,it,W)=>{let V=t>Ze.next&&t<20.6,S=s.createLinearGradient(tt,H,tt+it,H+it);S.addColorStop(0,V?"#6cc4ff":"#ff5a1f"),S.addColorStop(1,V?"#eaf8ff":"#ffb020"),h(tt,H,it,it,W),s.fillStyle=S,s.fill()},at=(tt,H,it)=>{for(let W=0;W<5;W++){let V=At?.25+.75*Math.abs(Math.sin(t*(4+W*1.3)+W*2)):.16;s.fillStyle="#ffb020",h(tt+W*it*.27,H-it*V/2,it*.15,it*V,4),s.fill()}};if(ee>.4&&Ct<.2?(u(Zt[0],1024-B/2+26,22,`700 21px ${xn}`,"#fff"),Zt[1]?u(Zt[1],1024+B/2-26,22,`700 21px ${xn}`,"#ffb020","right"):(h(1024+B/2-130,17,104,10,5),s.fillStyle="#333",s.fill(),h(1024+B/2-130,17,104*Ii(.4,.85,fn(t,10.8,11.7)),10,5),s.fillStyle="#fff",s.fill())):Mt&&Ct<.2&&(E(1024-B/2+14,8,29,8),at(1024+B/2-58,22,26)),Ct>.25){s.save(),s.globalAlpha=fn(Ct,.25,.8);let tt=564;E(tt+14,84,206,38),u(t>Ze.next?"Clear Glass":"Dawn",tt+254,116,`750 38px ${xn}`,"#fff"),u("Tactile",tt+254,156,`500 26px ${xn}`,"#a6aaae"),h(tt+254,192,300,8,4),s.fillStyle="#333",s.fill(),h(tt+254,192,300*(t>Ze.next?.02+(t-Ze.next)*.02:.3+(t-13)*.02),8,4),s.fillStyle="#fff",s.fill();let H=(it,W)=>{s.beginPath(),s.moveTo(it-13*W,247),s.lineTo(it+13*W,262),s.lineTo(it-13*W,277),s.fill()};s.fillStyle="#fff",H(tt+278,-1),s.fillRect(tt+318,246,9,32),s.fillRect(tt+336,246,9,32),t>16.3&&t<16.6&&(h(tt+364,234,56,56,16),s.fillStyle="#ff5a1f",s.fill(),s.fillStyle="#fff"),H(tt+392,1),at(tt+500,262,40),[["L",56],["R",63],["Case",45]].forEach(([it,W],V)=>{let S=tt+664+V*96,et=160;s.lineWidth=10,s.lineCap="round",s.beginPath(),s.arc(S,et,34,0,7),s.strokeStyle="#26282b",s.stroke(),s.beginPath(),s.arc(S,et,34,-1.57,-1.57+6.283*(W/100)*Kr(fn(t,14.8,15.8))),s.strokeStyle=["#6cc4ff","#ffe7c4","#ff5a1f"][V],s.stroke(),u(String(W),S,et+1,`750 24px ${xn}`,"#fff","center"),u(it,S,et+66,`600 20px ${xn}`,"#a6aaae","center")}),s.restore()}if(!(t>10&&t<13.4)){let tt=m||t>5.3&&t<5.5||t>8.35&&t<8.6||t>16.3&&t<16.55||t>18.35&&t<18.85||t>19.2&&t<19.7;s.save(),s.translate(g,_),s.scale(tt?2:2.3,tt?2:2.3),s.beginPath(),s.moveTo(0,0),s.lineTo(0,20),s.lineTo(4.6,15.8),s.lineTo(7.8,22.8),s.lineTo(11,21.4),s.lineTo(7.9,14.6),s.lineTo(14,14.2),s.closePath(),s.shadowColor="rgba(0,0,0,.4)",s.shadowBlur=8,s.fillStyle=dr,s.fill(),s.shadowColor="transparent",s.lineWidth=1.7,s.lineJoin="round",s.strokeStyle="#fff",s.stroke(),s.restore()}})}var pe=(i,t=document)=>t.querySelector(i),an=(i,t=document)=>[...t.querySelectorAll(i)],Me=(i,t=0,e=1)=>Math.min(e,Math.max(t,i)),xe=(i,t,e)=>i+(t-i)*e,of=Math.PI/2,Mn=i=>i*i*(3-2*i),ge=(i,t,e)=>Me((i-t)/(e-t)),us=i=>i<.5?4*i*i*i:1-Math.pow(-2*i+2,3)/2,Pi=matchMedia("(prefers-reduced-motion: reduce)").matches,mr=matchMedia("(hover:hover) and (pointer:fine)").matches,ni="#0b0c0d",J0="#ffe7c4";{let i=pe("#mute");rm(()=>{let t=tf();i.setAttribute("aria-pressed",!t),i.setAttribute("aria-label",t?"Turn the sounds off":"Turn the sounds on"),i.classList.toggle("ask",!t&&!K0())}),i.addEventListener("click",()=>{sm()?$0(!0):($0(!1),Vi.playing||Vi.toggle())})}an("a,button").forEach(i=>mr&&i.addEventListener("pointerenter",()=>ce("hover")));var j0={dawn:[["#ff4a12","#ff8a1c","#ffe0ae","#2f9df2"],1],ink:[["#0b0c0d","#14110e","#2c1407","#b8390c"],.85],sky:[["#74caff","#a5e0ff","#eaf8ff","#2596ee"],1],amber:[["#ffb929","#ffcb52","#fff0c4","#ff9612"],1],alu:[["#d9dee2","#eef1f3","#c6cdd3","#ffffff"],.9],tang:[["#ff4c14","#ff6822","#ff8b38","#f23a06"],1],night:[["#090c0f","#0d1a25","#10405f","#2596ee"],.9]},Ml=["tang","amber","sky","alu"],jo=0,af=(i,t)=>["dawn","ink","sky",t<.5?"amber":"alu","alu",Ml[jo],"amber","tang","sky","night","dawn"][i],Tx=new Set(["ink","night","tang"]);fetch("https://api.github.com/repos/RaksaOC/Tactile/releases/latest").then(i=>i.ok?i.json():null).then(i=>{let t=i?.assets?.find(e=>e.name.endsWith(".dmg"));t&&(an("[data-dl],#dl-go").forEach(e=>e.href=t.browser_download_url),pe("#ver").textContent=`${i.tag_name.replace("v","Version ")}, macOS 14+, Apple silicon`)}).catch(()=>{});var mm=pe("#eq");for(let i=0;i<26;i++)mm.append(document.createElement("i"));var Ax=an("i",mm);pe("#rings").innerHTML=[["56","#6cc4ff"],["45","#ffe7c4"],["63","#ff5a1f"]].map(([i,t])=>`<svg viewBox="0 0 100 100"><circle cx="50" cy="50" r="42" stroke="#1d1f21"/><circle class="v" cx="50" cy="50" r="42" stroke="${t}" pathLength="100" stroke-dasharray="0 100" data-v="${i}" transform="rotate(-90 50 50)"/><text x="50" y="61">${i}</text></svg>`).join("");an(".c-photo").forEach((i,t)=>t&&(i.style.filter="hue-rotate(150deg) saturate(.8)"));var Sl=pe("#dock");Sl.innerHTML=un.map(([i,,t,e])=>`<button type="button" style="--b:${t}" aria-label="${i}"><svg viewBox="0 0 24 24"><path d="${e}"/></svg></button>`).join("");var jr=an("button",Sl),Ht;try{Ht=new P0(pe("#stage"))}catch(i){console.warn(i),document.documentElement.classList.add("nogl")}Ht?Rx():window.__open?.();function Rx(){let i=document.documentElement.clientWidth,t=innerHeight,e=Wp(),n=new lr(2048,1331),s=new lr(1408,915),r=Object.assign(new Image,{src:"/assets/mark.svg"}),o=qp(e,n.mat),a=o.userData;o.position.set(0,-7,2);let l=new sn,c=new sn;l.add(o),c.add(l),Ht.scene.add(c);let h=new re("#0a0a0c"),u=new re("#ff9a52"),f=a.caps.map((L,X)=>L.lg.word==="option"?X:-1).filter(L=>L>=0).pop(),p=a.caps.findIndex(L=>L.w>8);a.caps.forEach((L,X)=>a.keys.setColorAt(X,h)),e.mirror.envMap=Ht.scene.environment,e.mirror.envMapIntensity=.85;let g=new sn;{let L=0,X=3.1;for(let bt of"TACTILE"){let xt=new Yt(Xu(bt),e.cut);xt.position.x=L,L+=Is(bt)-.02,g.add(xt)}g.scale.setScalar(X),g.rotation.x=Math.PI/2,g.position.set(-L*X/2,-.004,-X*.34),o.add(g)}let _=["#0a2a48","#1b7fd6","#a9e0ff","#ff7a2a"],m=new sn,d=new lr(2880,1620),A=58,v=32.6,M=(L,X,bt,xt,Y,ht,Rt,wt)=>{let Pt=new Yt(new Cs(L,X,bt,6,xt),Y);return Pt.position.set(ht,Rt,wt),m.add(Pt),Pt},R=e.alu.clone();R.envMap=Ht.scene.environment,R.envMapIntensity=.42,M(A+2.2,v+2.2,2.4,1.1,R,0,0,-1.2);let T=e.glass.clone();T.envMap=Ht.scene.environment,T.envMapIntensity=.5,M(A+1.8,v+1.8,.3,.14,T,0,0,.02);let w=new Yt(new Jn(A,v),d.mat);w.position.z=.19;let P=document.createElement("canvas");P.width=256,P.height=144;{let L=P.getContext("2d"),X=L.createLinearGradient(40,0,200,144);X.addColorStop(0,"rgba(255,255,255,.55)"),X.addColorStop(.42,"rgba(255,255,255,.22)"),X.addColorStop(.425,"rgba(255,255,255,0)"),L.fillStyle=X,L.fillRect(0,0,256,144)}let y=new Yt(new Jn(A,v),new on({map:new hi(P),transparent:!0,opacity:.045,blending:Or,depthWrite:!1}));y.position.z=.21,m.add(w,y);let x=-v/2-11;M(13,15,.9,.4,R,0,x+7.3,-3.4),M(22,.7,17,.34,R,0,x,1.5);let N=document.createElement("canvas");N.width=4,N.height=128;{let L=N.getContext("2d"),X=L.createLinearGradient(0,0,0,128);X.addColorStop(0,"#000"),X.addColorStop(.45,"#000"),X.addColorStop(1,"#8a8a8a"),L.fillStyle=X,L.fillRect(0,0,4,128)}let z=new Yt(new Jn(A,v),new on({map:d.tex,alphaMap:new hi(N),transparent:!0,opacity:.55,depthWrite:!1,side:jn}));z.scale.y=-1,z.position.set(0,2*x+.6,.1),m.add(z);let Z=document.createElement("canvas");Z.width=Z.height=256;{let L=Z.getContext("2d"),X=L.createRadialGradient(128,128,30,128,128,128);X.addColorStop(0,"rgba(255,140,50,.75)"),X.addColorStop(.5,"rgba(255,90,31,.24)"),X.addColorStop(1,"rgba(255,90,31,0)"),L.fillStyle=X,L.fillRect(0,0,256,256)}let $=new Yt(new Jn(150,96),new on({map:new hi(Z),transparent:!0,blending:Or,depthWrite:!1}));$.position.z=-9,m.add($);let ot=new Fr(16752720,0,0,1.6);ot.position.set(0,4,26),m.add(ot),Ht.scene.add(m);let j=()=>d.draw("m"+document.fonts.status,(L,X,bt)=>{d.wall(),d.bar(L,X,"Tactile"),L.fillStyle=ni,L.textAlign="center",L.textBaseline="middle",L.font="900 500px Archivo",L.letterSpacing="-20px",L.fillText("STILL ON.",X/2,bt/2+10,X*.9),L.letterSpacing="0px";let xt=["#ff5a1f","#0b0c0d","#ffb020","#2a9df0","#ffe7c4","#7d868d","#e8321c"],Y=92,ht=xt.length*(Y+16)+16,Rt=X/2-ht/2,wt=bt-146;L.beginPath(),L.roundRect(Rt,wt,ht,122,36),L.fillStyle="rgba(255,255,255,.34)",L.fill(),L.lineWidth=2.5,L.strokeStyle="rgba(255,255,255,.7)",L.stroke(),xt.forEach((Pt,Ut)=>{L.beginPath(),L.roundRect(Rt+16+Ut*(Y+16),wt+15,Y,Y,24);let Ot=L.createLinearGradient(0,wt,0,wt+Y);Ot.addColorStop(0,Pt),Ot.addColorStop(1,Pt),L.fillStyle=Ot,L.fill(),L.strokeStyle="rgba(255,255,255,.35)",L.stroke()})}),ut=Tn.T+.5,G=-1.02,Mt=new sn;m.add(Mt);let At=(L,X,bt,xt,Y,ht,Rt)=>{let wt=new Yt(new Cs(L,X,bt,5,xt),R);wt.position.set(Y,ht,Rt),Mt.add(wt)};At(17,.8,10,.38,0,.4,0);for(let L of[-1,1])At(14,5,1.1,.5,0,3,L*(ut/2+.62));let Ct=new hn;Ct.position.set(0,1+Tn.D/2,-ut/2),Ct.quaternion.setFromEuler(new Kn(of,0,0)).multiply(new $n().setFromEuler(new Kn(0,Math.PI,0))),Mt.add(Ct);let Zt=o.userData;o.userData={};let ee=o.clone();o.userData=Zt,ee.visible=!1,ee.children[o.children.indexOf(a.lid)].rotation.x=of,Ht.scene.add(ee);let k=new Yt(new Cs(2.2,.75,1.25,4,.3),new En({color:"#f4f4f2",roughness:.5}));k.position.set(-Tn.W/2-1.1,Tn.T*.5,-6.4),Ct.add(k);let B=document.createElement("canvas");B.width=256,B.height=1;{let L=B.getContext("2d"),X=L.createLinearGradient(0,0,256,0);X.addColorStop(0,"#c23a0c"),X.addColorStop(.62,"#ff5a1f"),X.addColorStop(.86,"#ffe7c4"),X.addColorStop(.92,"#ff8a3a"),X.addColorStop(1,"#c23a0c"),L.fillStyle=X,L.fillRect(0,0,256,1)}let D=new hi(B);D.wrapS=Ao,D.colorSpace=nn,D.repeat.x=2;let E=new Yt(new tn,new on({map:D}));m.add(E);let at=null,tt=L=>{if(at===L)return;at=L,Mt.position.set(L?19:42,x-.35,L?17:5),Mt.rotation.y=G,Mt.updateMatrix(),Ct.updateMatrix();let X=wt=>new Q(wt,Tn.T*.5,-6.4).applyMatrix4(Ct.matrix).applyMatrix4(Mt.matrix),bt=X(-Tn.W/2-2),xt=X(-Tn.W/2-4),Y=x+.05,ht=Mt.position.z,Rt=(...wt)=>new Q(...wt);E.geometry.dispose(),E.geometry=new Ga(new Uo([bt,xt,Rt(xt.x-.6,Y+.9,xt.z+1.6),Rt(xt.x-6,Y,xt.z+1.5),Rt(Mt.position.x-9,Y,ht+12),Rt(Mt.position.x-22,Y,ht+7),...L?[Rt(-14,Y,15),Rt(-15,Y,-3),Rt(-9.5,Y,-10.5),Rt(-5,Y+4,-11),Rt(-4,x+12,-7.5),Rt(-4,-8,-4)]:[Rt(16,Y,3),Rt(14.5,Y,-5.5),Rt(9.5,Y,-10.5),Rt(5,Y+4,-11),Rt(4,x+12,-7.5),Rt(4,-8,-4)]],!1,"centripetal"),220,.36,10)},H=new sn,it={t:{value:0},k:{value:0},f:{value:new _t(.5,.5)},tap:{value:0}},W=new lr(1200,680),V=11;H.visible=!1,H.position.set(0,a.padY,a.padZ),o.add(H);let S="varying vec2 u;void main(){u=uv;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}",et="float box(vec2 p,vec2 b,float r){vec2 q=abs(p)-b+r;return min(max(q.x,q.y),0.)+length(max(q,0.))-r;}",q=(L,X,bt,xt,Y,ht)=>{let Rt=new Yt(new Jn(L,X),new wn({uniforms:{...it,...xt},vertexShader:S,fragmentShader:`varying vec2 u;uniform float t,k,tap;uniform vec2 f;${et}${Y}`,transparent:!0,depthWrite:!1,blending:ht}));return Rt.rotation.x=-of,Rt.position.y=bt,H.add(Rt),Rt};q(a.padW,a.padD,.012,{map:{value:W.tex}},`uniform sampler2D map;void main(){vec2 p=(u-.5)*vec2(15.,8.5),d=p-(f-.5)*vec2(15.,8.5);float r=length(d),e=r-tap*13.,w=exp(-e*e*1.4)*(1.-tap)*step(.001,tap);
    vec3 c=texture2D(map,u-normalize(d+1e-4)*w*.012).rgb;c*=1.+.03*sin(t*1.7);c+=vec3(1.,.8,.56)*(exp(-r*r*.42)*.2+w*.3);float a=(1.-smoothstep(-.03,.03,box(p,vec2(7.5,4.25),.55)))*smoothstep(0.,2.2,k*20.-r);gl_FragColor=vec4(c,a*.66);}`,ws).renderOrder=4,q(a.padW+V*2,a.padD+V*2,.02,{},`void main(){vec2 p=(u-.5)*vec2(${(15+V*2).toFixed(1)},${(8.5+V*2).toFixed(1)});float d=box(p,vec2(7.5,4.25),.55),o=max(d,0.),fin=smoothstep(${V.toFixed(1)},${(V*.4).toFixed(1)},o);vec2 q=p-(f-.5)*vec2(15.,8.5);
    float g=(exp(-o*.62)*.62+exp(-o*2.6)*.7)*fin*step(0.,d+.02)*(.94+.06*sin(t*1.7))*(.75+.7*exp(-dot(q,q)*.03));gl_FragColor=vec4(mix(vec3(1.,.55,.16),vec3(1.,.24,.05),clamp(o/6.,0.,1.))*g*k*.3,1.);}`,Or).renderOrder=5;let nt={act:0,hot:1,tapped:-1,edge:null,vol:.4,light:.8,seek:.3,song:"Dawn",trail:[],x:.5,y:.3};function O(L,X){let bt=Kt===9&&L<19&&un[Yi]?.[0]==="TOUCH",xt=Mn(ge(L,1.55,1.95))*(1-Mn(ge(L,3,3.3)));O.k=xe(O.k||0,bt?1:0,Math.min(1,X*6));let Y=L<1.3||L>19.4,ht=Y?rf(ne):null,Rt=ht?Me(ht.k)*(L<1.3?1-ge(L,1.1,1.3):ge(L,19.4,19.55)):0,wt=Math.max(xt,L>16?O.k:0,Rt),Pt=ht&&Rt>.004?ht:L>16?nt:dt;if(H.visible=wt>.004,!!H.visible){if(bt){nt.hot=[1,5,0,3][((Ie-oa)/.9|0)%4];let[Ut,Ot]=Ai(nt.hot),he=Math.min(1,X*8);nt.x=xe(nt.x,Ut,he),nt.y=xe(nt.y,Ot,he)}$p(W,Pt),it.t.value=Ie,it.k.value=wt,it.f.value.set(Pt.x,1-Pt.y),Pt.tapped>=0&&!H.hit&&(it.tap.value=.01),H.hit=Pt.tapped>=0,it.tap.value>0&&(it.tap.value+=X*1.7,it.tap.value>=1&&(it.tap.value=0))}}let F=()=>Ht.asp<.8,ct=Math.PI,C=[[0,0,.075,.47,.3,-.44,.03,112],[.55,0,.05,.56,.5,.1,0,112],[1,0,-.06,.52,.8,.03,0,116],[1.9,0,-.145,.415,.74,.05,0,117],[3,0,-.155,.42,.74,-.05,0,117],[3.75,.05,-1.25,.55,.3,.5,.3,100],[6.9,0,-1.2,.5,.16,ct+.5,0,118],[7.35,0,-.2,.46,.16,ct-.1,0,118],[7.98,0,-.2,.45,.24,-.3,0,118],[8.42,0,-.2,.5,.3,-.12,0,0],[9.5,0,-.2,.5,.3,-.12,0,0],[9.52,0,-1.15,.5,-1.9,-.5,-.2,112],[10.05,0,-.17,.42,.5,-.5,-.06,112],[11,0,-.17,.42,.5,-.25,.03,112],[11.9,0,-.15,.56,.36,.07,0,110],[13,0,-.15,.56,.36,-.07,0,110],[13.7,0,-1.4,.55,.5,-.35,-.1,110],[15.3,0,-1.25,.5,.3,.5,0,108],[15.92,0,-.145,.45,.2,.1,0,108],[16.56,0,-.145,.45,.2,-.05,0,108],[16.72,0,-1.3,.5,.4,-.4,0,108],[17,0,-1.25,.5,.3,-.6,0,105],[17.9,0,-.115,.43,.17,-.16,0,105],[19,0,-.115,.43,.17,.12,0,105],[19.92,0,-.055,.585,.17,.12,0,105],[20.5,0,-.055,.6,.17,-.1,0,105],[20.9,0,-.06,.41,.24,.02,0,107],[21.01,0,-.06,.41,.24,0,0,107]],b=[6.9,9.52,15.3,17],rt=C.map((L,X)=>L.map((bt,xt)=>{let Y=C[X-1],ht=C[X+1];if(!xt||!Y||!ht||b.includes(L[0])||b.includes(ht[0]))return 0;let Rt=L[0]-Y[0],wt=ht[0]-L[0],Pt=(bt-Y[xt])/Rt,Ut=(ht[xt]-bt)/wt;return Pt*Ut<=0?0:3*(Rt+wt)/((2*wt+Rt)/Pt+(wt+2*Rt)/Ut)})),pt=L=>Mn(ge(L,16.05,16.2))*(1-Mn(ge(L,16.52,16.62))),St=L=>{let X=C.findIndex(Pt=>Pt[0]>L);if(X<0)return C.at(-1);X===0&&(X=1);let bt=C[X-1],xt=C[X],Y=xt[0]-bt[0],ht=Me((L-bt[0])/Y),Rt=ht*ht,wt=Rt*ht;return bt.map((Pt,Ut)=>(2*wt-3*Rt+1)*Pt+(wt-2*Rt+ht)*Y*rt[X-1][Ut]+(3*Rt-2*wt)*xt[Ut]+(wt-Rt)*Y*rt[X][Ut])},mt=(L,X,bt,xt,Y,ht,Rt,wt,Pt)=>({from:L,to:X,sec:bt,text:xt,o:Y,color:ht,mode:Rt,step:wt,swap:Pt,w:new I0(Ht,ht)}),Vt=[mt(1.7,2.6,1,"TAP",{w:.9,h:.44,y:.2},J0,"squash",.07,"out"),mt(2.6,4,1,"DRAW",{w:.98,h:.44,y:.2},J0,"fromRight",.03,"in"),mt(3.62,6,2,"SNAP",{w:.98,h:.82},ni,"slam",.05),mt(7.55,8.6,4,"118\xB0",{w:.96,h:.5,y:.18},ni,"rise",.05),mt(9.72,12,5,"SLAP",{w:.98,h:.5,y:.2},ni,"drop",.06),mt(11.62,12.5,6,"COPY",{w:.98,h:.4,y:.23},ni,"rise",.05,"out"),mt(12.5,14,6,"PASTE",{w:.98,h:.4,y:.23},ni,"fromRight",.03,"in"),mt(17.6,20,9,un[0][0],{w:.62,h:.105,y:.385},J0,"squash",.03),mt(20.66,99,10,"FREE",{w:.98,h:.5,y:.2},ni,"drop",.07),mt(13.6,16,7,"240GB",{w:.94,h:.42,y:.2},J0,"drop",.05),mt(15.62,16.13,8,"MENU",{w:.98,h:.44,y:.2},ni,"rise",.05),mt(16.64,18,8,"WIDGETS",{w:.97,h:.3,y:-.012},ni,"squash",.03)],Nt=Vt[2],Bt=Vt[3],ue=Vt[4],Tt=Vt[7],Qt=Vt[9],Ft={x:i/2,y:t*.42,in:!1,over:null},qt={x:i/2,y:-80,vx:0,vy:0,r:0},It={yaw:0,pitch:0,v:0,on:!1,px:0,py:0,moved:0},Se=new Za,fe=new _t;addEventListener("pointermove",L=>{if(!pe("#dlg").open&&(Ft.x=L.clientX,Ft.y=L.clientY,Ft.in=!0,Ft.over=L.target,It.on)){let X=L.clientX-It.px,bt=L.clientY-It.py;It.px=L.clientX,It.py=L.clientY,It.moved+=Math.abs(X)+Math.abs(bt),It.yaw+=X*.0065,It.v=X*.0065,It.pitch=Me(It.pitch+bt*.0055,-2.3,1.1)}},{passive:!0}),document.addEventListener("pointerleave",()=>Ft.in=!1);let Ue=()=>({x:Ft.x/i-.5,y:(.5-Ft.y/t)/Ht.asp}),K=L=>(fe.set(Ft.x/i*2-1,1-Ft.y/t*2),Se.setFromCamera(fe,Ht.cam),Se.intersectObject(L,!0)[0]),dt={act:0,hot:-1,tapped:-1,vol:.4,light:1,seek:.3,song:"Dawn",edge:null,trail:[],done:!1,x:.5,y:.5,flash:0},gt=0,vt=.5,Dt=.5,zt=0,ae=[1,5,0],ze=[["right",.62,.2],["top",.36,.68],["left",.3,.68],["bottom",.3,.72]],ln=["Dawn","Clear Glass","Slow Orbit"],Ee=0,Dn=null,ii=(L,X)=>L==="left"||L==="right"?[U0[L][1],X]:[X,U0[L][2]],ta=()=>{if(dt.hot<0)return;dt.tapped=dt.hot,zt=.16,ce("snap"),Vt[0].w.letters.forEach(X=>X.v&&(X.v.sy-=7))},gi=.16;function Nn(L,X,bt){let xt=L<.6?0:1,Y=xt===0?L/.6:(L-.6)/.4,ht=Ft.in&&mr?K(a.pad):null;ht?gt=1.2:gt-=X;let Rt,wt;if(ht){let Ut=a.pad.worldToLocal(ht.point.clone());Rt=Me(Ut.x/a.padW+.5),wt=Me(.5-Ut.y/a.padD)}else if(xt===0&&Y<.36){let Ut=Me(Y/.36*1.1-.02)*ae.length,Ot=Math.min(ae.length-1,Ut|0),he=us(Me((Ut-Ot)*2.1)),Wt=ae[Math.max(0,Ot-1)],le=ae[Ot],Pe=Ai;Rt=xe(Pe(Wt)[0],Pe(le)[0],he),wt=xe(Pe(Wt)[1],Pe(le)[1],he),Ut-Ot>.62&&Nn.last!==Ot&&(Nn.last=Ot,dt.hot=le,ta()),Ut-Ot<.4&&Nn.last===Ot&&(Nn.last=-1)}else if(xt===0){let Ut=Me((Y-.36)/.64,0,.9999)*4,Ot=Ut|0,he=Ut-Ot,[Wt,le,Pe]=ze[Ot],pn=Ot?ii(ze[Ot-1][0],ze[Ot-1][2]):Ai(0),yi=us(Me(he/.3)),_e=ii(Wt,le),Ge=ii(Wt,xe(le,Pe,us(Me((he-.3)/.6))));Rt=he<.3?xe(pn[0],_e[0],yi):Ge[0],wt=he<.3?xe(pn[1],_e[1],yi):Ge[1]}else if(Y<gi)Rt=xe(.88,.12,us(Y/gi)),wt=.5;else{let Ut=Me((Y-gi)/(1-gi)*1.35),Ot=-ct/2-Ut*ct*2.04;Rt=.5+.23*Math.cos(Ot),wt=.5+.36*Math.sin(Ot)}let Pt=ht?1:Math.min(1,X*16);if(vt=xe(vt,Rt,Pt),Dt=xe(Dt,wt,Pt),dt.x=vt,dt.y=Dt,xt!==dt.act&&(dt.act=xt,dt.trail=[],dt.done=!1),xt===0){let Ut=F0(vt,Dt),Ot=Ut?-1:O0(vt,Dt);(Ot!==dt.hot||Ut!==dt.edge)&&(dt.hot=Ot,dt.edge=Ut,Dn=vt,ce("tick"))}if((zt-=X)<0&&(dt.tapped=-1),dt.edge&&xt===0){let Ut=(he,Wt)=>Me((he-Wt)/(1-2*Wt)),Ot=(he,Wt,le)=>{(Wt*le|0)!==(dt[he]*le|0)&&ce("tick"),dt[he]=Wt};dt.edge==="right"?Ot("vol",1-Ut(Dt,yn),20):dt.edge==="left"?Ot("light",.12+.88*(1-Ut(Dt,yn)),20):dt.edge==="bottom"?Ot("seek",Ut(vt,An),26):Math.abs(vt-Dn)>.2&&(Ee=(Ee+(vt>Dn?1:ln.length-1))%ln.length,dt.song=ln[Ee],Dn=vt,ce("pop"))}if(dt.edge!=="left"&&(dt.light+=(1-dt.light)*Math.min(1,X*3)),xt===1)if(ht){Nn.free||(dt.trail=[],Nn.free=!0,dt.done=!1);let Ut=dt.trail.at(-1);(!Ut||Math.hypot(Ut[0]-vt,Ut[1]-Dt)>.012)&&dt.trail.push([vt,Dt]),dt.trail.length>150&&dt.trail.shift();let Ot=dt.trail;Ot.length>34&&!dt.done&&Math.hypot(Ot[0][0]-vt,Ot[0][1]-Dt)<.12&&(dt.done=!0,dt.flash=1,ce("shutter"))}else if(Y<gi){let Ut=us(Y/gi),Ot=xe(.88,.12,Ut),he=xe(.88,.12,Me(Ut*1.7-.7));dt.trail=[];for(let Wt=0;Wt<=20;Wt++)dt.trail.push([xe(he,Ot,Wt/20),.5]);dt.done=!1}else{Nn.free=!1;let Ut=Math.round(Me((Y-gi)/(1-gi)*1.35)*90);dt.trail=[];for(let he=0;he<=Ut;he++){let Wt=-Math.PI/2-he/90*Math.PI*2.04;dt.trail.push([.5+.23*Math.cos(Wt),.5+.36*Math.sin(Wt)])}let Ot=Ut>=88;Ot&&!dt.done&&(dt.flash=1,ce("shutter")),dt.done=Ot}dt.flash=Math.max(0,dt.flash-X*2.4),dt.flash>0&&(n.key=null),Zp(n,dt),pe("#touch-l").textContent=xt?Y<gi&&!ht?"Swipe.":"Circle it. Captured.":dt.edge?"Ride every edge.":"Hold. Touch."}let ea=an(".win").map((L,X)=>({el:L,s:[0,0,100,100],v:[0,0,0,0],i:X})),to=[{z:[[.05,.12,.42,.5],[.5,.2,.36,.6],[.16,.5,.36,.4],[.62,.1,.33,.42]],k:""},{z:[[0,0,.5,1],[.5,0,.5,1],[-.6,.2,.5,.6],[1.1,.2,.5,.6]],k:"\u2303\u2325\u2190"},{z:[[0,0,.6667,1],[.6667,0,.3333,1],[-.6,.2,.5,.6],[1.1,.2,.5,.6]],k:"\u2303\u2325E"},{z:[[0,0,.5,.5],[.5,0,.5,.5],[0,.5,.5,.5],[.5,.5,.5,.5]],k:"\u2303\u2325U"},{z:[[0,0,.5,1],[.5,0,.5,.5],[-.6,.6,.5,.5],[.5,.5,.5,.5]],k:"\u2303\u2325Z"}],gr=-1,Gi=null,bl=["Floating","Halves","Two thirds","Quarters","Main and stack"];function eo(L,X,bt){let xt=X<4?Mn(ge(X,3.35,3.98)):1+L*3;Gi&&(Math.abs(scrollY-Gi.y)>t*.12?Gi=null:xt=Gi.n);let Y=Math.min(4,xt|0),ht=xt<1?xt:Mn(ge(xt-Y,.22,.78)),Rt=Math.min(4,ht>.55?Y+1:Y),wt=to[Y],Pt=to[Math.min(4,Y+1)];if(Rt!==gr){let _e=gr;gr=Rt,pe("#snap-keys").innerHTML=[...to[Rt].k].map(Ge=>`<kbd>${Ge}</kbd>`).join(""),_e>=0&&Rt&&(ce("snap"),Nt.w.letters.forEach(Ge=>{Ge.v.sy-=4}))}let Ut=Math.max(8,i*.009),Ot=78,he=92,Wt=i-Ut*2,le=pe("#snap-pin").clientHeight-Ot-he,Pe=Ht.asp<.8,pn=(_e,Ge)=>Pe&&Ge&&Ge!==3?[_e[1],_e[0],_e[3],_e[2]]:_e,yi=Me(1-xt);ea.forEach((_e,Ge)=>{let vi=pn(wt.z[Ge],Y),Hs=pn(Pt.z[Ge],Y+1),[ph,ca,ha,ua]=vi.map((ps,ms)=>xe(ps,Hs[ms],ht)),ao=[Ut+ph*Wt+Ut/2+yi*Math.sin(Ie*.7+Ge*2)*14,Ot+ca*le+Ut/2+yi*Math.cos(Ie*.6+Ge)*12,ha*Wt-Ut,ua*le-Ut];_e.init||(_e.s=[...ao],_e.init=1),ao.forEach((ps,ms)=>{_e.v[ms]+=((ps-_e.s[ms])*300-_e.v[ms]*27)*bt,_e.s[ms]+=_e.v[ms]*bt});let[ds,lo,Dl,Nl]=_e.s;_e.el.style.transform=`translate(${ds.toFixed(1)}px,${lo.toFixed(1)}px)`,_e.el.style.width=Math.max(20,Dl).toFixed(1)+"px",_e.el.style.height=Math.max(20,Nl).toFixed(1)+"px"})}let wl=[["hero","Start"],["touch","Touch"],["snap","Snap"],["shut","Shut"],["slap","Slap"],["copy","Copy"],["clean","Clean"],["widgets","Widgets"],["all","All 24"],["end","Get it"]],Wi=pe("#notch"),dn={w:230,h:36,vw:0,vh:0},El=pe("#n-min"),Tl=-1,no=60,na=112,th=an(".nf"),I=om({chapters:wl,mirror:()=>lt<.02,live:()=>[["Lid angle",Math.round(na)+"\xB0",na/180],["Scroll",Math.round(scrollY/Math.max(1,document.documentElement.scrollHeight-t)*100)+"%",scrollY/Math.max(1,document.documentElement.scrollHeight-t)],["Frames",Math.round(no)+" / s",Me(no/120)],["Volume",Math.round(dt.vol*100)+"%",dt.vol]]}),J=L=>I.set(L),ft=0;El.addEventListener("click",()=>J(!0)),mr&&(Wi.addEventListener("pointerenter",()=>{clearTimeout(ft),lt||J(!0)}),Wi.addEventListener("pointerleave",()=>{ft=setTimeout(()=>J(!1),260)})),document.addEventListener("pointerdown",L=>{I.open&&!Wi.contains(L.target)&&J(!1)}),addEventListener("keydown",L=>L.key==="Escape"&&J(!1));let lt=0;function st(L,X,bt){let xt=i<720,Y=I.busy?xt?200:330:xt?170:230,ht=L<6?Mn(ge(L,5.3,6)):1-Mn(ge(X,.86,.99));lt=L>5.3&&L<7?ht:0,lt>.02&&I.open&&J(!1);let Rt=I.open&&lt<.02,wt=lt?xe(Y,i*1.02,Math.pow(lt,1.25)):Rt?Math.min(i-16,640):Y,Pt=lt?xe(36,t*1.03,Math.pow(lt,1.8)):Rt?xt?276:212:36;if(lt)dn.w=wt,dn.h=Pt,dn.vw=dn.vh=0;else{let Wt=Math.min(bt,.02);dn.vw+=((wt-dn.w)*260-dn.vw*21)*Wt,dn.w+=dn.vw*Wt,dn.vh+=((Pt-dn.h)*260-dn.vh*21)*Wt,dn.h+=dn.vh*Wt}Wi.style.width=dn.w.toFixed(1)+"px",Wi.style.height=Math.max(30,dn.h).toFixed(1)+"px";let Ut=lt>.96?0:Me(dn.h*.42,14,60);Wi.style.borderRadius=`0 0 ${Ut}px ${Ut}px`,El.style.opacity=lt>.08||Rt?0:1;let Ot=lt<.55?-1:X<.3?0:X<.58?1:2;Ot!==Tl&&(Tl=Ot,th.forEach((Wt,le)=>Wt.classList.toggle("on",le===Ot)),Ot===0&&ce("word"),Ot===1&&ce("plug"),Ot===2&&ce("pods"));let he=Ot===0?Z0(26):null;if(Ot===0&&Ax.forEach((Wt,le)=>{let Pe=he?.1+.95*Math.min(1,he[Math.abs(le-12.5)*1.5|0]*1.05):.12+.88*Math.pow(Math.abs(Math.sin(Ie*(1.7+le%5*.37)+le*1.3)*Math.sin(Ie*2.6+le*.55)),.8)*(.45+.55*Math.sin(le/25*Math.PI));Wt.style.transform=`scaleY(${Pe.toFixed(3)})`}),Ot===1){let Wt=us(ge(X,.3,.5));pe("#fill").style.transform=`scaleX(${Wt.toFixed(4)})`;let le=pe("#watt");le.textContent=Math.round(Wt*140)+"W",le.style.setProperty("--k",(Wt*100).toFixed(2)+"%")}if(Ot===2){let Wt=us(ge(X,.58,.76));an(".v",Wi).forEach(le=>le.setAttribute("stroke-dasharray",`${le.dataset.v*Wt} 100`))}}let yt={y:0,r:0,vy:0,vr:0,cam:0,f:0,vf:0,tf:0},Lt=-1,Gt=[.5,.45],Xt=-1,te=0,se=!1;function Jt(L,X){Lt>=0&&(jo=(jo+1)%Ml.length),te++,Lt=0,Xt=0,Gt=[L/i,1-X/t];let bt=j0[Ml[(jo+1)%Ml.length]];Ht.floor("c",bt[0],bt[1]),ue.w.kick(L/i-.5,(.5-X/t)/Ht.asp,1),yt.vy-=60,yt.vr+=(L<i/2?1:-1)*5,yt.cam=1,te%2&&(yt.tf-=ct*2),ce("smack"),pe("#slap-l").textContent=["Slap to pause.","Again.","Harder.","It likes it.","Music paused.","Still works."][Math.min(te,5)]}let ne=0,Te=0,$e=-1,Qe=pe("#end-l"),be=an(".end-c,.foot");function jt(L,X,bt){let xt=ne;Pi?ne=15.8:L>19.55||L<1.3?ne=(ne+X)%fm:ne=0;let Y=L>19.55;for(let[wt,Pt]of Object.entries(Ze))Y&&xt<Pt&&ne>=Pt&&ce({drop:"snap",fill:"snap",copy:"pop",open:"pop",paste:"paper",play:"key",next:"tick",bin1:"paper",bin2:"paper"}[wt]);for(let[wt,Pt,Ut]of nf)xt<Pt&&ne>=Pt&&(Ke(os.indexOf(wt),!0),Y&&ce("key")),(xt<Ut&&ne>=Ut||ne<xt)&&Ke(os.indexOf(wt),!1);bt-Te>24&&(Te=bt,pm(L<1.3?s:n,ne,_,r));let ht=ge(L,20.62,20.86),Rt=sf.findLastIndex(([wt])=>ne>=wt);Rt!==$e&&($e=Rt,Qe.textContent=sf[Rt][1]),Qe.style.opacity=L>19.8?1-ge(L,20.5,20.62):0,be.forEach(wt=>{wt.style.opacity=ht,wt.style.visibility=ht?"":"hidden",wt.style.transform=`translateY(${(1-Mn(ht))*60}px)`})}let Kt=0,Ce=0,Ie=0,Bs=an(".hero-line"),je=pe("#stage");je.addEventListener("pointerdown",L=>{let X=Kt===0?Ht.title.hit(gm(L)):-1;if(X>=0&&Ht.title.open<.3){Ht.title.tap(X),ce("note",X);return}let bt=Kt===0||Kt===1||Kt===10?lf():-1;if(!(bt>=0&&(fs=os[bt],qi(fs,"mac"),Kt===1))){if(Kt===5){Jt(L.clientX,L.clientY);return}if(Kt===1&&K(a.pad)){dt.act===0?ta():(dt.trail=[],dt.done=!1);return}(Kt===0||Kt===10)&&K(o)&&(It.on=!0,It.px=L.clientX,It.py=L.clientY,je.setPointerCapture(L.pointerId),je.style.cursor="grabbing")}}),addEventListener("keydown",L=>{L.code==="Space"&&Kt===5&&!/BUTTON|A|INPUT/.test(document.activeElement?.tagName)&&(L.preventDefault(),Jt(i*(.3+Math.random()*.4),t*.5))});let Xi=a.caps.map(()=>({v:0,to:0})),Fe=new re,Ke=(L,X)=>{L>=0&&(Xi[L].to=X?1:0,X&&(Xi[L].v=Math.max(Xi[L].v,.55)))},qn={AltLeft:"\u2325",AltRight:"\u2325",MetaLeft:"\u2318",MetaRight:"\u2318",ShiftLeft:"\u21E7",ShiftRight:"\u21E7",ControlLeft:"\u2303",ControlRight:"\u2303",ArrowLeft:"\u2190",ArrowRight:"\u2192",ArrowUp:"\u2191",ArrowDown:"\u2193",Enter:"\u23CE",Backspace:"\u232B",Tab:"\u21E5",Escape:"esc",Space:"space",CapsLock:"\u21EA",Minus:"-",Equal:"=",BracketLeft:"[",BracketRight:"]",Backslash:"\\",Semicolon:";",Quote:"'",Comma:",",Period:".",Slash:"/",Backquote:"`"},Rn=L=>qn[L]||L.replace(/^(Key|Digit|Numpad)/,""),Un=pe("#hud"),si=new Map;function qi(L,X){if(si.has(L))return;let bt=os.indexOf(L),xt=Rn(L),Y=an("main kbd").filter(wt=>wt.textContent===xt&&wt.getBoundingClientRect().top<t&&wt.getBoundingClientRect().bottom>0),ht=null;Ke(bt,!0),Y.forEach(wt=>wt.classList.add("dn")),!Y.length&&X!=="mac"&&!(c.visible&&bt>=0&&Kt!==4&&Kt!==9)&&(ht=document.createElement("kbd"),ht.textContent=xt,ht.className=xt.length>2?"wide":"",Un.append(ht),requestAnimationFrame(()=>ht.classList.add("dn"))),si.set(L,{i:bt,els:Y,cap:ht}),ce(L==="Space"?"space":"key");let Rt=xt.length===1?xt.toUpperCase():"";Rt&&(Vt.forEach(wt=>wt.on&&wt.w.letters.forEach(Pt=>{Pt.ch===Rt&&(Pt.v.sy-=13,Pt.v.sx+=3)})),Kt===0&&Ht.title.letters.forEach(wt=>{wt.ch===Rt&&(wt.v.z-=2.2,wt.v.rx+=11)}))}function ia(L){let X=si.get(L);X&&(si.delete(L),Ke(X.i,!1),X.els.forEach(bt=>bt.classList.remove("dn")),X.cap&&(X.cap.classList.remove("dn"),setTimeout(()=>{X.cap.classList.add("go"),setTimeout(()=>X.cap.remove(),260)},240)),ce("up"))}addEventListener("keydown",L=>{if(!L.repeat){if(qi(L.code,"kb"),Kt===2&&L.ctrlKey&&L.altKey){let X={ArrowLeft:1,ArrowRight:1,KeyE:2,KeyU:3,KeyZ:4}[L.code];X&&(L.preventDefault(),Gi={n:X,y:scrollY})}Kt===6&&L.shiftKey&&(L.metaKey||L.ctrlKey)&&L.code==="KeyV"&&(L.preventDefault(),ce("paper")),(L.key==="Tab"||L.metaKey)&&setTimeout(()=>[...si.keys()].forEach(X=>!/^(Meta|Shift|Alt|Control)/.test(X)&&ia(X)),180)}}),addEventListener("keyup",L=>{ia(L.code),/^Meta/.test(L.code)&&[...si.keys()].forEach(ia)}),addEventListener("blur",()=>[...si.keys()].forEach(ia));let fs=null,lf=()=>{let L=c.visible&&K(a.well);if(!L)return-1;let X=o.worldToLocal(L.point.clone());return a.keyAt(X.x,X.z)};document.addEventListener("pointerdown",L=>{let X=L.target.closest?.("main kbd");X&&(X.classList.add("dn"),ce("key"),fs=X)}),addEventListener("pointerup",()=>{fs!==null&&(typeof fs=="string"?ia(fs):(fs.classList.remove("dn"),ce("up")),fs=null)});let gm=L=>({x:L.clientX/i-.5,y:(.5-L.clientY/t)/Ht.asp}),cf=()=>{It.on=!1,je.style.cursor=""};je.addEventListener("pointerup",cf),je.addEventListener("pointercancel",cf);let yr=null,Yi=-1,sa=null,ra=-1;Sl.addEventListener("pointermove",L=>{sa=L.clientX,ra=-1}),Sl.addEventListener("pointerleave",()=>sa=null),jr.forEach((L,X)=>{L.addEventListener("focus",()=>ra=X),L.addEventListener("blur",()=>ra=-1)});let eh=76,ve={on:!1,x0:0,x:0,from:0,pos:0,hit:-1,to:-1,until:0,was:!1},nh=()=>i<720,ih=L=>{let X=un.length-1,[bt,xt]=ro[9],Y=bt+(xt-t)*((Me(L,0,X)+.5)/(X+.99));ve.to=Me(L,0,X),ve.until=performance.now()+700,oi?oi.scrollTo(Y,{duration:.5}):scrollTo(0,Y)},hf=L=>{Kt!==9||!nh()||!L.isPrimary||(ve.on=!0,ve.x0=ve.x=L.clientX,ve.from=ve.pos,ve.hit=jr.indexOf(L.target.closest?.("button")))};Sl.addEventListener("pointerdown",hf),pe("#stage").addEventListener("pointerdown",hf),addEventListener("pointermove",L=>{ve.on&&L.isPrimary&&(ve.x=L.clientX)},{passive:!0}),addEventListener("pointerup",L=>{if(!ve.on||!L.isPrimary)return;ve.on=!1;let X=ve.x-ve.x0,bt=Math.round(ve.from-X/eh);Math.abs(X)>22?ih(bt===Math.round(ve.from)?bt-Math.sign(X):bt):ve.hit>=0&&ih(ve.hit)}),addEventListener("pointercancel",()=>ve.on=!1),jr.forEach((L,X)=>L.addEventListener("focus",()=>{nh()&&L.matches(":focus-visible")&&ih(X)}));function ym(L,X){let bt=un.length-1,xt=L*(bt+.99),Y;if(ve.to>=0&&(Math.abs(xt-ve.to-.5)<.2||performance.now()>ve.until)&&(ve.to=-1),ve.on&&Math.abs(ve.x-ve.x0)>6)Y=Me(ve.from-(ve.x-ve.x0)/eh,-.4,bt+.4),xt=Math.round(Me(Y,0,bt))+.5;else if(ve.to>=0)Y=ve.to,xt=Y+.5;else{let ht=xt-.5,Rt=Math.floor(ht);Y=Me(Rt+Mn(Me((ht-Rt-.22)/.56)),0,bt)}uf(Me(xt|0,0,bt)),ve.pos=xe(ve.pos,Y,ve.on||Pi?1:Math.min(1,X*14)),ve.was=!0,jr.forEach((ht,Rt)=>{let wt=Rt-ve.pos,Pt=Math.abs(wt);ht.style.visibility=Pt>4?"hidden":"",Pt<=4&&(ht.style.transform=`translate3d(${(wt*eh+Math.sign(wt)*Math.min(1,Pt)*9).toFixed(1)}px,0,0) scale(${(1+.42*Math.pow(Math.max(0,1-Pt),1.5)).toFixed(3)})`)})}let oa=0,uf=L=>{L!==Yi&&(Yi=L,oa=Ie,un[L][0]==="KNOCK"&&(yt.vy-=8),ce("note",L%15),Tt.w.set(un[L][0],Tt.o),Tt.w.state!=="off"&&Tt.w.enter("squash",.018),pe("#all-l").textContent=un[L][1])};function vm(L,X){if(nh())return ym(L,X);ve.was&&(ve.was=!1,jr.forEach(Y=>Y.style.transform=Y.style.visibility=""));let bt=jr.map(Y=>Y.getBoundingClientRect()),xt=L*(un.length-.01);if(ra>=0)xt=ra+.5;else if(sa!=null){let Y=0,ht=1e9;bt.forEach((Rt,wt)=>{let Pt=Math.abs(Rt.left+Rt.width/2-sa);Pt<ht&&(ht=Pt,Y=wt)}),xt=Y+Me((sa-bt[Y].left)/bt[Y].width)-.001}uf(Me(xt|0,0,un.length-1)),jr.forEach((Y,ht)=>{let Rt=Math.abs(ht+.5-xt),wt=1+1.05*Math.pow(Math.max(0,Math.cos(Math.min(Rt/3.2,1)*Math.PI/2)),2);Y._k=xe(Y._k||1,wt,Math.min(1,X*18)),Y.style.setProperty("--k",Y._k.toFixed(3))})}let _m=os.indexOf("MetaLeft"),xm=os.indexOf("ShiftLeft"),Mm=os.indexOf("KeyC"),Sm=os.indexOf("KeyV"),bm=pe("#copy-l"),Al=pe("#copy-k"),sh=0,rh=0,ff=null;function wm(L,X){let bt=ge(L,11.45,11.9),xt=_l.filter(Wt=>X>Wt+fr*.32).length,Y=Os.filter(([Wt])=>X>Wt+fr*.36).length,ht=[X.toFixed(4),bt.toFixed(3)].join(),Rt=(Wt,le)=>X>Wt+fr*(le-.14)&&X<Wt+fr*(le+.16),wt=_l.some(Wt=>Rt(Wt,.32)),Pt=Os.some(([Wt])=>Rt(Wt,.36)),Ut=L>11.4&&L<13.7;Ut&&ff!==ht&&(ff=ht,hm(n,_,X,bt)),xt!==sh&&(xt>sh&&ce("pop"),sh=xt),Y!==rh&&(Y>rh&&ce("paper"),rh=Y);let Ot=Wt=>si.has(Wt);Ke(_m,Ot("MetaLeft")||Ut&&(wt||Pt)),Ke(Mm,Ot("KeyC")||Ut&&wt),Ke(xm,Ot("ShiftLeft")||Ut&&Pt),Ke(Sm,Ot("KeyV")||Ut&&Pt);let he=X>.5;Al.dataset.k!==String(he)&&(Al.dataset.k=he,Al.innerHTML=(he?"\u21E7\u2318V":"\u2318C").split("").map(Wt=>`<kbd>${Wt}</kbd>`).join("")),an("kbd",Al).forEach(Wt=>Wt.classList.toggle("dn",wt||Pt)),bm.textContent=X<.44?"Copy away.":X<.57?"It keeps them all.":"Paste any of them."}let vr=[["Holiday 4K.mov",14,"f1",1],["Portfolio.pdf",1,"f2",0],["Old backup.zip",47,"f3",1],["Windows.iso",6,"f4",1],["Mum\u2019s birthday.mov",9,"f5",0],["Logo copy copy.psd",3,"f2",1],["Installer (7).dmg",22,"f3",1],["Everything old.zip",44,"f4",1]],_r=pe("#deck");_r.innerHTML=vr.map(([L,X,bt])=>`<div class="fcard"><i class="${bt}"></i><b>${X}<small>GB</small></b><span>${L}</span><em class="bin">BIN</em><em class="kp">KEEP</em></div>`).join("");let df=an(".fcard",_r).map(L=>({el:L,em:an("em",L),x:0,v:0})),Rl=vr.map(L=>L[3]),kn={on:!1,x:0,i:-1,px:0},io=240,xr=0,pf=(L,X)=>{Rl[L]=X?1:0;let[bt,xt]=ro[7],Y=bt+(xt-t)*(.05+.9*(L+1.02)/vr.length);oi?oi.scrollTo(Y,{duration:.55}):scrollTo(0,Y)};_r.addEventListener("pointerdown",L=>{L.target.closest(".fcard")===df[xr]?.el&&(kn.on=!0,kn.i=xr,kn.px=L.clientX,kn.x=0,_r.setPointerCapture(L.pointerId),ce("paper"))}),_r.addEventListener("pointermove",L=>{kn.on&&(kn.x=L.clientX-kn.px)});let mf=()=>{kn.on&&(kn.on=!1,Math.abs(kn.x)>70&&pf(kn.i,kn.x<0))};_r.addEventListener("pointerup",mf),_r.addEventListener("pointercancel",mf),addEventListener("keydown",L=>{Kt===7&&xr<vr.length&&(L.code==="ArrowLeft"||L.code==="ArrowRight")&&(L.preventDefault(),pf(xr,L.code==="ArrowLeft"))});function Em(L,X,bt){let xt=ge(X,.05,.95)*vr.length,Y=Mn(ge(L,13.45,14)),ht=0,Rt=240;df.forEach((wt,Pt)=>{let Ut=Mn(ge(xt-Pt,.34,1)),Ot=Rl[Pt]?-1:1,he=kn.on&&kn.i===Pt;Ut>.5&&(ht=Pt+1,Rl[Pt]&&(Rt+=vr[Pt][1]));let le=he?kn.x:Ot*Ut*(i*.62+200);wt.v+=((le-wt.x)*420-wt.v*34)*Math.min(bt,.02),wt.x+=wt.v*Math.min(bt,.02),Pi&&(wt.x=le);let Pe=Math.min(3.4,Math.max(0,Pt-(xt|0)-Mn(ge(xt%1,.34,1)))),pn=wt.x/170;wt.el.style.transform=`translate(-50%,-50%) translate(${wt.x.toFixed(1)}px,${(Pe*15+(1-Y)*t*.9+Math.abs(wt.x)*.06).toFixed(1)}px) rotate(${(wt.x*.028+(Pt%2?1:-1)*Pe*1.9).toFixed(2)}deg) scale(${(1-Pe*.045).toFixed(3)})`,wt.el.style.zIndex=50-Pt,wt.el.style.visibility=Math.abs(wt.x)>i*.6+180||Pe>3.3?"hidden":"",wt.em[0].style.opacity=Me(-pn),wt.em[1].style.opacity=Me(pn)}),ht!==xr&&(ce(ht>xr?Rl[ht-1]?"paper":"tick":"hover"),xr=ht),Rt!==io&&(Rt>io&&ce("pop"),io=Rt,Qt.w.set(Rt+"GB",Qt.o),Qt.w.letters.forEach(wt=>wt.v&&(wt.v.sy+=5))),Qt.text=io+"GB",pe("#clean-l").textContent=ht>=vr.length?"Room for more.":"Swipe your disk clean."}let Zi=[["storage","376 GB","M4 13h16v6H4zM6 13l2-8h8l2 8M16.500 16.200h.01"],["windows","Layouts","M4 5h16v14H4zM12 5v14M12 12h8"],["awake","Awake","M5 9h11v5a5 5 0 0 1-5 5h-1a5 5 0 0 1-5-5zM16 10h2a2 2 0 0 1 0 4h-2"],["hinge","112\xB0","M4 19h16M5 19L9 5h11"],["heat","48\xB0","M10 13.500V5a2 2 0 0 1 4 0v8.500a4.500 4.500 0 1 1-4 0zM12 9v8"]],Cn=Tn.SW/1512,ri=640,aa=450,oh=new lr(2048,1440),Li=new Yt(new Jn(ri*Cn,aa*Cn),new on({map:oh.tex,transparent:!0,depthWrite:!1})),gf=Zi.map(([L])=>Object.assign(new Image,{src:`/assets/widgets/menu-${L}.webp`}));Li.position.set(Tn.SW/2-ri*Cn/2,Tn.CHIN+Tn.SH-aa*Cn/2,.042),Li.visible=!1,Li.renderOrder=3,a.lid.add(Li);let Cl=-1,Il=0,ah=0,$i=[],lh=L=>Me($i[L].x+$i[L].w/2,156,ri-156),so=pe("#mbar");function yf(L,X,bt=0){let xt=Math.round(bt*12)/12,Y=`rgba(255,255,255,${1-xt})`;oh.draw([L,xt,X.toFixed(3),gf[Math.max(0,L)].complete].join(),(ht,Rt)=>{let wt=Rt/ri,Pt='"SF Pro Text",-apple-system,"Helvetica Neue",Arial,sans-serif';ht.clearRect(0,0,Rt,oh.H),ht.scale(wt,wt),ht.textBaseline="middle",ht.lineJoin=ht.lineCap="round",ht.font=`600 15px ${Pt}`,ht.fillStyle=Y,ht.shadowColor=`rgba(0,14,36,${.7*(1-xt)})`,ht.shadowBlur=20,ht.textAlign="right";let Ut=new Date().toLocaleTimeString([],{hour:"numeric",minute:"2-digit"});ht.fillText(Ut,ri-20,18);let Ot=ri-20-ht.measureText(Ut).width-12;ht.textAlign="left",$i=[];for(let _e=Zi.length-1;_e>=0;_e--){let[,Ge,vi]=Zi[_e],Hs=34+ht.measureText(Ge).width+10;Ot-=Hs,$i[_e]={x:Ot,w:Hs},_e===L&&xt<1&&(ht.fillStyle=`rgba(255,90,31,${1-xt})`,ht.beginPath(),ht.roundRect(Ot,4,Hs,28,14),ht.fill()),ht.save(),ht.translate(Ot+9,8.5),ht.scale(19/24,19/24),ht.lineWidth=2.1,ht.strokeStyle=Y,ht.stroke(new Path2D(vi)),ht.restore(),ht.fillStyle=Y,ht.fillText(Ge,Ot+34,18.5),Ot-=4}ht.shadowColor="transparent",so.firstChild||(so.innerHTML=Zi.map(([,_e,Ge],vi)=>`<i style="left:${$i[vi].x}px;width:${$i[vi].w}px"><svg viewBox="0 0 24 24"><path d="${Ge}"/></svg>${_e}</i>`).join("")+'<i class="clk"></i>'),so.lastChild.textContent=Ut,[...so.children].forEach((_e,Ge)=>_e.classList.toggle("on",Ge===L));let he=gf[L];if(L<0||!he.complete||!he.naturalWidth)return;let Wt=296,le=Wt*he.naturalHeight/he.naturalWidth,Pe=1-Math.pow(1-X,3),pn=.93+.07*Pe,yi=lh(L);ht.globalAlpha=Math.min(1,X*2.2),ht.translate(yi,47-10*(1-Pe)),ht.scale(pn,pn),ht.save(),ht.shadowColor="rgba(0,15,40,.5)",ht.shadowBlur=60,ht.shadowOffsetY=30,ht.fillStyle="#f5f5f5",ht.beginPath(),ht.roundRect(-Wt/2,0,Wt,le,17),ht.fill(),ht.restore(),ht.beginPath(),ht.roundRect(-Wt/2,0,Wt,le,17),ht.clip(),ht.drawImage(he,-Wt/2,0,Wt,le),Zi[L][0]==="hinge"&&(ht.fillStyle="#f5f5f5",ht.fillRect(-Wt/2+6,44,90,38),ht.fillStyle="#262626",ht.font=`700 32px ${Pt}`,ht.fillText("112\xB0",-Wt/2+11,64)),Zi[L][0]==="heat"&&["48 / 56 \xB0C","31 \xB0C","38 \xB0C"].forEach((_e,Ge)=>{let vi=[49,73,97][Ge];ht.fillStyle="#f5f5f5",ht.fillRect(Wt/2-96,vi-11,94,22),ht.fillStyle="#262626",ht.font=`500 12.5px ${Pt}`,ht.textAlign="right",ht.fillText(_e,Wt/2-13,vi)})})}yf(-1,0);let Tm=[["dawn-storage-medium","ink-lid-small","paper-clipboard-medium","ink-battery-small","ink-system-medium","dawn-awake-small","ink-pad-medium","paper-storageRing-small","dawn-wifi-medium","ink-processor-small","ink-timer-medium"],["ink-switches-medium","dawn-timer-small","ink-cleanup-medium","paper-heat-small","dawn-playing-medium","ink-storageBig-small","paper-ports-medium","dawn-memory-small","ink-devices-medium","dawn-light-small","ink-layouts-medium"]],vf=["#wr1","#wr2"].map((L,X)=>{let bt=pe(L);return bt.innerHTML=Tm[X].map(xt=>`<img src="/assets/widgets/${xt}.webp" class="${xt.split("-")[2]}" alt="" fetchpriority="low" decoding="async">`).join(""),bt});function Am(L,X,bt){let xt=pt(L),Y=-1;if(mr&&Ft.in&&xt>.98)for(let Pt=0;Pt<Zi.length;Pt++){Yn.set($i[Pt].x*Cn-ri*Cn/2,aa/2*Cn,0);let Ut=Ht.project(Li.localToWorld(Yn));Yn.set(($i[Pt].x+$i[Pt].w)*Cn-ri*Cn/2,(aa/2-36)*Cn,0);let Ot=Ht.project(Li.localToWorld(Yn));Ft.x>Ut.x&&Ft.x<Ot.x&&Ft.y>Math.min(Ut.y,Ot.y)-8&&Ft.y<Math.max(Ut.y,Ot.y)+8&&(Y=Pt)}let ht=xt<.55?-1:Y>=0?Y:Me(ge(X,.2,.52)*Zi.length|0,0,Zi.length-1);Li.visible=L>15.3&&L<16.8,ht!==Cl&&(Cl=ht,Il=0,ht>=0&&ce("tick")),Il=Pi?1:Math.min(1,Il+bt/.26),Li.visible&&yf(ht,ht<0?0:Il,ge(xt,.55,.95));let Rt=ge(X,.62,1),wt=Mn(ge(X,.62,.76));vf.forEach((Pt,Ut)=>{let Ot=Pt.scrollWidth,he=Math.max(0,Ot-i),Wt=Ut?1-Rt:Rt,le=xe(Ut?-he-i*1.05:i*1.05,0,wt)-he*Wt*wt;Pt.style.transform=`translate3d(${le.toFixed(1)}px,0,0)`,Pt.style.visibility=wt>.001?"":"hidden"})}let _f=0,xf=!1,Pl=105,Rm=an("main>section"),oi=Pi?null:new Fp({lerp:.095,wheelMultiplier:1.15}),ro=[],ch=()=>{Ht.resize(),i=Ht.w,t=Ht.h,ro=Rm.map(L=>[L.offsetTop,L.offsetHeight]),Ht.title.layout({w:.965,h:.42,y:F()?-.22:-.255})};ch(),addEventListener("resize",()=>{(mr||document.documentElement.clientWidth!==i)&&ch()});let Hn=pe("#dlg"),la=an("[role=tab]",Hn),Cm=an("[role=tabpanel]",Hn),Ll=(L,X)=>{la.forEach((bt,xt)=>{bt.setAttribute("aria-selected",L===xt),bt.tabIndex=L===xt?0:-1,Cm[xt].hidden=L!==xt}),pe(".dlg-b",Hn).scrollTop=0,X&&la[L].focus()},Mf=()=>{!Hn.open||Hn.classList.contains("bye")||(Hn.classList.add("bye"),ce("sink"),setTimeout(()=>{Hn.classList.remove("bye"),Hn.close()},Pi?0:200))};document.addEventListener("click",L=>{!L.target.closest("[data-dl]")||!Hn.showModal||L.metaKey||L.ctrlKey||(L.preventDefault(),J(!1),Ll(0),pe("#dl-note").textContent=pe("#ver").textContent,Hn.showModal(),Ft.in=!1,Ft.over=null,It.on=!1,document.documentElement.classList.add("modal"),oi?.stop(),ce("pop"))}),la.forEach((L,X)=>{L.addEventListener("click",()=>{Ll(X),ce("tick")}),L.addEventListener("keydown",bt=>{let xt={ArrowRight:1,ArrowLeft:-1}[bt.key];xt&&(bt.preventDefault(),Ll((X+xt+la.length)%la.length,!0))})}),Hn.addEventListener("close",()=>{document.documentElement.classList.remove("modal"),oi?.start()}),Hn.addEventListener("cancel",L=>{L.preventDefault(),Mf()}),Hn.addEventListener("click",L=>{(L.target===Hn||L.target.closest(".dlg-x"))&&Mf()}),["keydown","keyup"].forEach(L=>Hn.addEventListener(L,X=>X.stopPropagation())),pe("#dl-go").addEventListener("click",()=>{Ll(0),pe("#dl-note").textContent="Downloading. Now follow the steps above.",ce("plug")}),an('a[href^="#"]').forEach(L=>L.addEventListener("click",X=>{X.preventDefault(),J(!1);let bt=pe(L.getAttribute("href")),xt=bt.offsetTop+(bt.offsetHeight-t)*(bt.id==="hero"?0:bt.id==="end"?1:.12);oi?oi.scrollTo(xt,{duration:1.6,easing:us}):scrollTo(0,xt)}));let Im=L=>{let X=t;for(let bt=0;bt<ro.length;bt++){let[xt,Y]=ro[bt],ht=xt+Y-X;if(L<ht||bt===ro.length-1)return 2*bt+ge(L,xt,ht);if(L<xt+Y)return 2*bt+1+(L-ht)/X}return 0},Sf=new $n,oo={p:new Q,q:new $n,s:new Q},ks={p:new Q,q:new $n,s:new Q},Yn=new Q,Pm=an("[data-glass]"),hh={win:[.05,0,0],dock:[.1,2.2,0],pill:[-.62,2,0]},uh=performance.now(),fh=null,Cx=0,dh=[.1,.8,1.2,1.7,2.1,2.5,2.8,3.2,3.8,4.3,5,5.6,6.2,6.8,7.3,7.9,8.3,8.8,9.3,9.7,10.2,11,11.7,12.1,12.6,13.2,13.8,14.4,15,15.7,16.1,16.35,16.7,17.2,17.8,18.1,18.5,18.9,19.5,20.2,20.7,21],Mr=document.documentElement.classList.contains("boot")?0:-1,bf=0;Mr===0&&oi?.stop();let Lm=()=>{if(Mr<0)return null;let L=Mr++,X=L>>1;return L||(bf=performance.now()),X<dh.length&&performance.now()-bf<4500?(L%6||pe("#boot")?.style.setProperty("--p",(.1+.9*X/dh.length).toFixed(2)),dh[X]):(Mr<1e4&&(Mr=1e4,ne=0,yr=null),Mr<10008||(Mr=-1,ne=0,window.__open?.(),oi?.start()),null)};function en(L){requestAnimationFrame(en),oi?.raf(L);let X=Math.min((L-uh)/1e3,.05),bt=L-uh;uh=L,bt>1&&bt<200&&(no=xe(no,1e3/bt,.04)),Ie=Pi?0:L/1e3;let xt=X>.018?2:1;bt<90&&bt>30&&!document.hidden?Ht.slow+=bt:bt<=30&&(Ht.slow=Math.max(0,Ht.slow-bt*2)),Ht.slow>2e3&&Ht.quality>.7&&(Ht.quality=Math.max(.7,Ht.quality-.15),Ht.slow=0,ch()),nm(Me(Math.abs(oi?oi.velocity:0)/130));let Y=Lm()??Im(scrollY),ht=Math.min(10,Y/2|0),Rt=Math.min(1,Y-2*ht),wt=Y-2*ht>1?Y-2*ht-1:0;Kt=wt>.5?Math.min(10,ht+1):ht,Ce=Rt;let Pt=Et=>Me(Y-2*Et),Ut=af(ht,Rt),Ot=af(Math.min(10,ht+1),0),he=Ut+"|"+Ot;he!==fh&&(fh=he,Ht.floor("a",...j0[Ut]),Ht.floor("b",...j0[Ot])),Ht.f.wipe.value=wt,Ht.f.ptr.value.set(xe(Ht.f.ptr.value.x,Ft.x/i,.04),xe(Ht.f.ptr.value.y,1-Ft.y/t,.04));let Wt=ge(Y,1,1.6)*(1-ge(Y,3.2,3.8)),le=St(Y),Pe=na=le[7],pn=Y>8.46&&Y<9.99?1:Y>8&&Y<9?1-ge(Pe,4,62):0,yi=pn*(1-ge(Y,9.45,9.9));Ht.f.dim.value=1-pn*.995,Ht.scene.environmentIntensity=xe(.62,.1,yi)*xe(1,.42,Wt),Ht.key.intensity=xe(1.5,.25,yi)*xe(1,.3,Wt),Ht.rim.intensity=xe(.35,2.2,yi);let _e=pt(Y),Ge=lt>.5||_e>.3&&_e<.93||pn>.5||Tx.has(wt>.93?Ot:Ut);document.querySelector(".top").style.color=Ge&&!(pn<.5&&Ut==="alu")?"#fff":ni;{let Et=Y<=1.3||Y>16.9&&Y<19.4?s.tex:n.tex;n.mat.map!==Et&&(n.mat.map=Et)}if(ne&&Y>1.3&&Y<19&&(ne=0,nf.forEach(([Et])=>Ke(os.indexOf(Et),!1))),Y>1.3&&Y<3.9)Nn(Pt(1),X,Ie);else if(Y>=19.4||Y<=1.3)jt(Y,X,L);else if(Y>16.9){if(L-_f>30&&(_f=L,cm(s,Math.max(0,Yi),Pi?1.2:Ie-oa,_,{lid:Pl,widgets:vf.flatMap(Et=>an("img",Et))})),un[Yi]?.[0]==="SLAP"&&Kt===9&&!Pi){let Et=(Ie-oa)%2.6;Et>.5&&!xf&&(yt.vy-=16,yt.vr+=1.6),xf=Et>.5}}else Y>11.4&&Y<13.7||n.draw(Y>15?"m":"w",(Et,Le)=>{n.wall(_),n.bar(Et,Le,"Finder",Y<15)});if(O(Y,X),pe("#opt").classList.toggle("on",Y>1.8&&Y<3.2),c.visible){Ke(f,si.has("AltRight")||fs==="AltRight"||Y>1.75&&Y<3.2);let Et=!1,Le=mr&&Ft.in&&(Kt===0||Kt===1||Kt===10)&&!It.on?lf():-1;Xi.forEach((Ye,Sn)=>{let ai=xe(Ye.v,Ye.to,Math.min(1,X*(Ye.to?38:15))),Di=Sn===Le?1:0;(Math.abs(ai-Ye.v)>.001||Ye.h!==Di)&&(Ye.v=ai,Ye.h=Di,a.setKey(Sn,ai),a.keys.setColorAt(Sn,Fe.copy(h).lerp(u,ai)),Di&&ai<.1&&(Fe.set("#3a3d42"),a.keys.setColorAt(Sn,Fe)),Et=!0)}),Et&&(a.keys.instanceColor.needsUpdate=!0),je.style.cursor=It.on?"grabbing":Le>=0?"pointer":""}if(Y>2.95&&Y<6.1&&eo(Pt(2),Y,Math.min(X,.02)),st(Y,Pt(3),X),Y>11.2&&Y<14.1&&wm(Y,Pt(6)),Y>13.2&&Y<16.1&&Em(Y,Pt(7),X),Y>15.2&&Y<18.1&&Am(Y,Pt(8),X),Y>17.2&&Y<20.1&&vm(Pt(9),X),Y>7.4&&Y<9){let Et=Math.round(Pe)+"\xB0";Bt.w.text!==Et&&(Bt.w.text&&ce("cog",Pe/118),Bt.w.set(Et,Bt.o)),Bt.w.color(pn>.02?new re(ni).lerp(new re("#ff5a1f"),Me(pn*1.6)):ni),pe("#shut-l").style.color=pn>.4?"#fff":ni,pe("#shut-l").textContent=Pe<3?"Lid shut. Still working.":"Close it."}Y>10.14&&Y<10.9&&!se&&(se=!0,Jt(i*.5,t*.55)),pe("#copy-l").style.color=pe("#slap-l").style.color=pe(".foot").style.color=ni,pe("#all-l").style.color=pe("#touch-l").style.color=pe("#clean-l").style.color="#fff";let vi=Ft.in&&mr?Ue():null;for(let Et of Vt){let Le=Y>=Et.from&&Y<Et.to;Le&&!Et.on?(Et.on=!0,(Et!==Tt||!Et.w.text)&&Et.w.set(Et.text,Et.o),Et===Tt&&Yi>=0&&Et.w.set(un[Yi][0],Et.o),Et.w.enter(Pi?"wide":Et.swap==="out"&&Y>(Et.from+Et.to)/2?"fromLeft":Et.swap==="in"&&Y>Et.from+.5?"rise":Et.mode,Et.step),Et!==Tt&&ce("word")):!Le&&Et.on&&(Et.on=!1,Et.w.leave(Y>=Et.to?Et.swap==="out"?"left":1:Et.swap==="in"?"right":-1),Y>2*Et.sec+1.98&&Et.w.hide()),Et.w.shift=Y>2*Et.sec+1?Math.min(1.2,Y-2*Et.sec-1)/Ht.asp:0;for(let Ye=0;Ye<xt;Ye++)Et.w.step(X/xt,vi)}Y<2.1&&Bs.forEach(Et=>Et.style.opacity=1-ge(Y,.35,.7));let Hs=Y<1.15;if(Ht.title.open=Pi?0:Math.pow(ge(Y,.02,1.05),1.25)*3.1,Hs)for(let Et=0;Et<xt;Et++)Ht.title.step(X/xt,Ie,vi);It.on||(It.yaw+=It.v,It.v*=Math.pow(.04,X),Kt!==0&&Kt!==10&&(It.yaw*=Math.pow(.02,X),It.pitch*=Math.pow(.02,X))),Y>11.3&&yt.tf&&(yt.f-=Math.round(yt.f/(2*ct))*2*ct,yt.tf=0),yt.vy+=(-yt.y*300-yt.vy*13)*X,yt.y+=yt.vy*X,yt.vr+=(-yt.r*260-yt.vr*11)*X,yt.r+=yt.vr*X,yt.cam*=Math.pow(.002,X),yt.vf+=((yt.tf-yt.f)*26-yt.vf*8.6)*X,yt.f+=yt.vf*X,Pl=xe(Pl,Kt===9&&un[Yi]?.[0]==="HINGE"&&!Pi?88+24*Math.cos((Ie-oa)*1.5):Pe,Math.min(1,X*7));let ph=Y>17&&Y<19.4?Pl:Pe,ca=Kt===1?.25:1,ha=(Ft.x/i-.5)*ca,ua=(Ft.y/t-.5)*ca,ao=Ht.size(le[3]*(F()?1.55:1));c.position.set(le[1]*Ht.vw,le[2]*Ht.vh+yt.y*.12+Math.sin(Ie*.9)*.22*ca,0),c.scale.setScalar(ao),c.rotation.set(le[4]+ua*.1+It.pitch+yt.f,0,le[6]+yt.r*.06),l.rotation.y=le[5]+ha*.22+It.yaw,a.lid.rotation.x=-((ph-90)*Math.PI)/180+yt.r*.03,c.visible=!(Y>3.9&&Y<6.95)&&!(Y>13.69&&Y<15.31)&&!(Y>16.71&&Y<17.01)&&!(Y>8.46&&Y<9.51),n.mat.color.setScalar(xe(1,.02,yi)*Me(Math.abs(Y-1.3)/.12)*Me(Math.abs(Y-19.4)/.1));let ds=pt(Y);if(ds>0){let Et=F(),Le=Et?Ht.vw/(400*Cn):Math.min(Ht.vw/(820*Cn),Ht.vh*.83/(405*Cn));ah=xe(ah||lh(0),lh(Math.max(0,Cl)),Math.min(1,X*7)),c.scale.setScalar(ao*Math.pow(Le/ao,ds)),c.rotation.x=xe(c.rotation.x-Math.round(yt.f/(2*ct))*2*ct,.314+ua*.015,ds),l.rotation.y=xe(l.rotation.y,ha*.02,ds),c.updateMatrixWorld(!0),Yn.set(Et?Tn.SW/2-(ri-ah)*Cn:Tn.SW/2,Tn.CHIN+Tn.SH,0),a.lid.localToWorld(Yn),c.position.x+=((Et?0:Ht.vw*.44)-Yn.x)*ds,c.position.y+=(Ht.vh*.355-Yn.y)*ds,c.position.z-=Yn.z*ds}if(m.visible=Y>8.4&&Y<9.99,ee.visible=Y>8.46&&Y<9.99,m.visible){let Et=Pt(4),Le=Mn(ge(Et,.46,.64)),Ye=F(),Sn=wt&&ht===4?wt:0,ai=Ht.size(.68*1.36)*31.26/A*(Ye?1.12:.84),Di=Math.pow(ge(Et,.855,.925),2);j(),tt(Ye),m.scale.setScalar(ai),m.position.set(Ye?0:-Ht.vw*.12,Ht.vh*1.45*(xe(-1.15,.13,Le)+Sn),-45),m.rotation.set(.07+ua*.05,xe(-.4,.1,Mn(ge(Et,.46,.8)))+ha*.22,0),ot.intensity=60*Di*ai,$.material.opacity=Di*.8,z.material.color.setScalar(Di),z.material.opacity=.55*(1-ge(Sn,0,.14)),d.mat.color.setScalar(Di*(.96+.04*Math.sin(Ie*40)*(1-ge(Et,.9,.95))));let fa=Mn(ge(Et,.765,.855)),zs=E.geometry.index.count;E.geometry.setDrawRange(0,Math.floor(fa*zs/60)*60),E.visible=fa>0,k.visible=Et>.74,D.offset.x=-Ie*.5,k.position.x=-Tn.W/2-1.1-3*(1-Mn(ge(Et,.74,.775))),c.updateMatrixWorld(),m.updateMatrixWorld();let Ki=us(ge(Et,.47,.645)),co=ge(Et,.66,.735),mh=co<.7?1-Math.pow(co/.7,2):.045*Math.sin((co-.7)/.3*ct);o.matrixWorld.decompose(oo.p,oo.q,oo.s),Ct.matrixWorld.decompose(ks.p,ks.q,ks.s),Mt.getWorldQuaternion(Sf),ks.p.addScaledVector(Yn.set(0,1,0).applyQuaternion(Sf),mh*13*ks.s.x),ee.position.lerpVectors(oo.p,ks.p,Ki),ee.position.y+=Math.sin(Ki*ct)*Ht.vh*.2,ee.position.z+=Math.sin(Ki*ct)*14,ee.quaternion.slerpQuaternions(oo.q,ks.q,us(Me(Ki*1.12)));let gh=co>=.7;gh!==en.sat&&(gh&&en.sat!=null&&!Sn&&ce("snap"),en.sat=gh),ee.scale.lerpVectors(oo.s,ks.s,Ki);let yh=Et>.775;yh!==en.dock&&(yh&&en.dock!=null&&!Sn&&ce("plug"),en.dock=yh)}if(Lt>=0&&(Lt+=X*1.55,Ht.f.ring.value.set(Gt[0],Gt[1],Math.pow(Lt,1.5)*1.7),Lt>1.25&&(Lt=-1,Ht.f.ring.value.z=0,jo=(jo+1)%Ml.length,fh=null,ht===5||wt))){let Et=j0[af(ht,Rt)];Ht.floor("a",...Et)}Xt>=0&&(Xt+=X*1.3,Ht.u.shock.value.set(Gt[0],Gt[1],Xt,1),Xt>=1&&(Xt=-1,Ht.u.shock.value.z=0)),Kt!==5&&Lt>=0&&(Y<9||Y>12)&&(Lt=-1,Ht.f.ring.value.z=0),Ht.cam.position.x=Math.sin(L*.09)*yt.cam*1.1,Ht.cam.position.y=Math.cos(L*.11)*yt.cam*1.1,Ht.cam.updateMatrixWorld(),Ht.scene.updateMatrixWorld();let lo=[];for(let Et of Pm){let Le=Et.getBoundingClientRect();if(Le.bottom<-40||Le.top>t+40||Le.right<-40||Le.left>i+40||!Le.width||(Et.closest(".end-c")||Et).style.visibility==="hidden")continue;let Ye=Et.classList.contains("win")?hh.win:Et.id==="dock"?hh.dock:hh.pill;lo.push({x:Le.left,y:Le.top,w:Le.width,h:Le.height,r:Et.classList.contains("win")?30:Et.id==="dock"?26:99,tint:Ye[0],frost:Ye[1],zoom:Ye[2]})}let Dl=Ft.x,Nl=Ft.y,ps=Ft.in&&mr?34:0,ms=F()?.5:1;if(Y>1.75&&Y<3.25){Yn.set((vt-.5)*a.padW,a.padY+.1,a.padZ+(Dt-.5)*a.padD),o.localToWorld(Yn);let Et=Ht.project(Yn);Dl=Et.x,Nl=Et.y,ps=H.visible?0:11*ms}else Kt===2&&(ps*=.8);(lt>.5||It.on)&&(ps=It.on?26:0),Ft.over?.closest?.(".pill,.notch,.dock,.wr,.fcard")&&(ps=0);let wf=420,Ef=27,Ul=X/xt;for(let Et=0;Et<xt;Et++)qt.vx+=((Dl-qt.x)*wf-qt.vx*Ef)*Ul,qt.vy+=((Nl-qt.y)*wf-qt.vy*Ef)*Ul,qt.x+=qt.vx*Ul,qt.y+=qt.vy*Ul;qt.r+=(ps-qt.r)*Math.min(1,X*14);{let Et=Mn(ge(pt(Y),.55,.95));if(so.style.opacity=Li.visible?Et:0,Et>0&&Li.visible){let Le=(co,mh)=>Ht.project(Li.localToWorld(Yn.set(co*Cn-ri*Cn/2,(aa/2-mh)*Cn,0))),Ye=$i[0].x-5,Sn=Le(Ye,-1),ai=Le(ri-9,37),Di=(ai.x-Sn.x)*xe(.3,1,Et),fa=(ai.y-Sn.y)*xe(.5,1,Et);lo.push({x:(Sn.x+ai.x-Di)/2,y:(Sn.y+ai.y-fa)/2,w:Di,h:fa,r:99,tint:.22*Et,frost:1.2*Et,zoom:0});let zs=Le(0,0),Ki=Le(ri,0);so.style.transform=`translate(${zs.x.toFixed(2)}px,${zs.y.toFixed(2)}px) rotate(${Math.atan2(Ki.y-zs.y,Ki.x-zs.x).toFixed(5)}rad) scale(${(Math.hypot(Ki.x-zs.x,Ki.y-zs.y)/ri).toFixed(4)})`}}if(qt.r>2){let Et=Me(Math.hypot(qt.vx,qt.vy)/5200,0,.35),Le=Math.abs(qt.vx)>Math.abs(qt.vy),Ye=qt.r*(Le?1+Et:1-Et*.6),Sn=qt.r*(Le?1-Et*.6:1+Et);lo.push({x:qt.x-Ye,y:qt.y-Sn,w:Ye*2,h:Sn*2,r:Math.min(Ye,Sn),tint:.02,frost:0,zoom:.7})}Ht.shapes(lo),yr&&(yr[1]-=X,yr[1]<=0&&(yr=null)),Kt!==en.sec&&(en.sec!=null&&ce(Kt>en.sec?"whoosh":"sink"),en.sec=Kt,en.at=L);let Ix=L-en.at<3200;Pe<2!==en.shut&&(en.shut!=null&&Y>8&&Y<9.5&&ce("lid"),en.shut=Pe<2);let Tf=Y>8.8&&Y<9.9;Tf&&!en.mon&&ce("on"),en.mon=Tf;let Af=Pt(6)>.74;Af!==en.pst&&Y>11.9&&Y<13.2&&ce("riffle"),en.pst=Af,I.status(yr?{k:"say",ic:"copy",t:yr[0],v:"",c:"#ffb020"}:Kt===1?dt.act?{k:"draw",ic:"draw",t:dt.done?"Screenshot":"Circle",v:dt.done?"Saved":"Drawing",c:"#ffb020"}:dt.edge?dt.edge==="top"?{k:"trk",ic:"pad",t:"Track",v:dt.song,c:"#ffb020"}:{k:"e"+dt.edge,ic:dt.edge==="right"?"vol":"pad",t:U0[dt.edge][0],v:"",m:{right:dt.vol,left:dt.light,bottom:dt.seek}[dt.edge],c:"#fff"}:{k:"pad",ic:"pad",t:"Control pad",v:N0[Math.max(0,dt.hot)][1].split(" ")[0],c:"#ff5a1f"}:Kt===2?{k:"snap",ic:"snap",t:"Snapped",v:bl[Math.max(0,gr)],c:"#6cc4ff"}:Kt===4?Y>8.8?{k:"ext",ic:"screen",t:"External display",v:"4K",c:"#ffb020"}:{k:"lid",ic:"lid",t:"Lid",v:Math.round(Pe)+"\xB0",m:Pe/180,c:"#6cc4ff"}:Kt===5?{k:"slap",ic:"hand",t:te===1?"1 slap":te+" slaps",v:(1.2+te*.73%2.4).toFixed(1)+" g",c:"#ff5a1f"}:Kt===6?{k:"cl",ic:"copy",t:"Clipboard",v:(Et=>Et===1?"1 item":Et+" items")(_l.filter(Et=>Rt>Et+fr*.72).length),c:"#ffb020"}:Kt===7?{k:"sto",ic:"shelf",t:`${io} GB free`,v:"",m:io/494,c:"#ffb020"}:Kt===8?{k:"wid",ic:"tools",t:Y<16.62?"Menu bar":"Widgets",v:Y<16.62?Zi[Math.max(0,Cl)][1]:"43",c:"#6cc4ff"}:Kt===9?{k:"all",ic:"grid",t:un[Math.max(0,Yi)][0].toLowerCase().replace(/^./,Et=>Et.toUpperCase()),v:`${Yi+1} of ${un.length}`,c:"#6cc4ff"}:Kt===10&&Y>20.6?{k:"plug",ic:"bolt",t:"Plugged in",v:"140 W",c:"#ffb020"}:null),lt<.995&&Ht.render(Ie,Hs),I.step(L,X,je)}location.search.includes("dbg")&&(window.__t={stage:Ht,mac:o,film:L=>ne=L});let Dm=(L,X)=>Promise.race([L,new Promise(bt=>setTimeout(bt,X))]);Promise.allSettled([document.fonts.load("900 40px Archivo"),Dm(Promise.allSettled([...an("main img"),r].map(L=>(L.loading="eager",L.decode()))),3e3)]).then(()=>requestAnimationFrame(en))}
/*! Bundled license information:

three/build/three.core.js:
three/build/three.module.js:
  (**
   * @license
   * Copyright 2010-2025 Three.js Authors
   * SPDX-License-Identifier: MIT
   *)
*/
