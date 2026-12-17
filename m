Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516147;
	b=lCf2JvP4Y3mEhIYi0rIk33W5AKk5z4SNkwAceQZrS8dgxdHfKOS/LhWyVkz6YaBodMrF
	 7ywpg4WI7yX2vj875VHGxPwyvPdBLduCGo5X8+AfyfNqw0lgLZVmBSWyS+or1G5xOdUrk
	 3LCjY/AkjP7ZAwhCMTBTy9kFovPEzbqsGFE72531EiuvsJ+Zn2RZiT3dCBlukK4fhfOGH
	 fgWg4pASTcv75sZ0q1dNpByOxv3mrv0CJjYZeef9I4/M+eArUEzbjJOYU+yU4nQxACp6r
	 4fmJvHrDkZUgH1r4UkNIaUjzuMb1AhNq8YThaK+SgWU1b8+7pyTwqOEr8ynDhZ7GL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
	b=DOCc79EhLH/ZZ/Cp/jf57lcnOTE5/l2o4VtG8qzbY6E8fjPA7FYL8KjkK2bs+CqIhCaI
	 IjhVl5OFBaMsJQdRvSqxcAV9jIC6xKLZVe5D03wkch0VXqMUFg8zIWG2yQQw5OThuug4+
	 VCZkxg5cjMAg5WvZqeNI/Uuwk9lZbZbooibLdWHx//mDMF1z0lFsUyUD++Tjc/odXAqO5
	 ZISs6py4kkH7qT0sTWpbYd5q2GSmp4MlZQlsBcSHWMi7Jd9IXWxFV5OhsNA0HzCuxRH08
	 ByWDNsiQPjl3oQLLawoK7l0gchtb9qkqOmjViZwVhA3A0yhzQQIgVCFVhDz8YENOY9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB43606A31D
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 14:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVW7392380
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=; b=oLegI5sEBp/QgL34
	srCqhFwdcWF2U6LFHXlzckrEpLfqnhpfG7aKrvzrh7HSFCAel0w3pYVBSy49/seJ
	ifsXfvyLyYXi768lyLckf0iDFZBBDuy740Zv5/m01UIuL2uCApfQElaWCtUgFdQt
	3YGqTUukE8LqlTsUYHmibx5oMZSibZ9l4JCr+k0/c3SFBJPqDvUFqn4vWvBPEaOu
	X4lDyuTyRw3kO0n8F+lO9bTQV4KZtFCz19cDBNdKSeQvcvoh0987i+Os6qQwJ+f0
	NlnbxE7oULs+qizLUJb++WuGPAxkv4FBWk5Jy5sEEz8Q3Naun1xUuF2ULV1PUJkH
	b1nVEw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrsk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so590896a12.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 06:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516145; x=1798120945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=eLVxCk4FQgqBxPJZ4EADNyEL/Q0Am7ULJQjcrnpaRnqXkKnBd6td0D6IcMsNza4Nkn
         IlVbs8WdnNQelGCvQf9kvMIQPynHXcNF6YytNXiJXkcFJmXYz2yqVd/sMwEqhY8YYf54
         CwkH+lImokQ7wbySd2XeGpy/gyTGxLT3Oz75ofiAx8TD8/05AR14h+oucpzyrEDFaunk
         re5NBbBjPFGqMrAOji7F8dge5Xb80SBSiZHLZ5LTpA3mN4GGh4AiHFIG7rrq4d9NZ5rI
         me5Qdfb30AU6+F719cvQWTpH+arLWW5D/jTIEuzh+fHz7FVOkYigbY9KgGe/pHXx531X
         gacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516145; x=1798120945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=j/MaIWsBnIkQ9Zj3gbi9KfOyBOySv7vFZkzemeh2chTIC+Md2TO2FcH4hw6JvZR/Ib
         HQDPnLa+bOjIeESaAE0johr5ZpWuwYVha6xZzRkiXzb1VO7M29QR2whXHzMWAfAJdx2S
         As10IKwizdQZYO+mgnWMuZBz79xwcurMjsIYvW4vpl/cqX4SttL2mDMyI90LsPUosIWy
         6+XczyNIJjx7ChFFMVbqwtXtd0I+sS9I0fHnPesMjtNBWVHQE5jqTLBpzl6QKHEL6Ftq
         1260GdxntsAYeuFj+JPR845A+Y6eSFEwDRiJRML31PGZm6Xys/PSs4s1HaNChNkI5pyL
         puUg==
X-Forwarded-Encrypted: i=1; AL+hErG6nzk8a/LdrKoJJIuU3ywnhuahxDhSr0GB5GLQrEaKAWsYFm9ccJVYzZdWwbFsEbIDOm5tUHUHD0Z/HEesONRu@vger.kernel.org
X-Gm-Message-State: AB4q+uGFucucW+1avENnKwaCE8wKdnntHTu1jPNVoWfP6s1qUr2DoVkR
	Zr4C9shXtMoJWFlR+Cf6pPeiifeLE7iuAsCVd0JXIWf4iPQ/ZfwjygmXL7pf7oiuHfOlD4GDsuZ
	W20CiBxVVcLZO45eRZuy8/aDJMXvecK6yvt8RtVgotLLCmlUwih/2ogd63NGd43lxC001VL9bLb
	vMqTT6
X-Gm-Gg: AZFdTZd6q8k3LKXd0nHyWqGsxQwH+kztuIrj6Mrfudb+f0JeaU33b9oEbFcoIy4FKjl
	RxxMV5jvdHmCNlJWsOvG/ejphFXSsmuII1dEpmgWU2ZHAVSkZsGX4SQFNo8b+qI3NKAC7cW75s/
	Lo2FyeeCyFpT0DtDGavcwF7blT8z0gj+Hivyr4uL7mJ5SnQtgF1PMRt6NoRvp+B5UJte2FHl8lF
	nV13f91biCJ1coOhPItImbap94YKQ1TrMT/kFnlN06GcKauLWSsZOmXciUCpWEOzOJjv80VQylr
	Q4XSXDsBPW4q03wlDaOC6rAfbgf0qeT/mNBK/Ks1r38CH6XkXMqJ7f20hZAeGgyo9E5pmPUGqMS
	PhSeLNNte141kRz7aLwXsBM/Qm1Hu0wC/bahftTEaVBGgm9LdlyqgtcZelp4sAmvPZeurx2Hfdy
	M+HfSwy1eXjdy2GnhT
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203236637.4.1797516144820;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203186637.4.1797516144312;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
Received: from [192.168.31.121] ([152.57.111.100])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm962238a12.25.2026.12.17.06.02.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:02:23 -0800 (PST)
Message-ID: <ad7ba810-1993-4d85-8b1d-1124785cc943@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:32:16 +0530
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
 <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX1b10TGDe1Wke
 /h8neg+bx5519B3ZWt2kjng9QahG3i41l4Vw7NPwrR9V/KdAtffhxvAyHrLkJ+uqxi2OQpPeGQE
 c3XYGfxtsJGa/MocreZHipIs2X551SQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX8ipPr0/eZY3L
 Ri5coTj8RrOlF59/dN/7av2V6lxXE5bHRhx7ZTgoaBsHEiZ9/hjpTRPvv/HCS9J6TH/rWBZRf1V
 rt8k0i8e53OXPc1lxIScod8cWJTGF93KxPDjAPQZDmvc8rCd4zRQbuKqJjgov5YwO+6jA7vLyU1
 3Bq8f5Ifxw6QyXUnbUkBBvMgRw4Vw1Ko+XLi6/spJs697YdkGSDrEIcOS7ZZdgejMvP0bClszxq
 CDm0BMIjObMPfl2o8oqrTyzrj+7tX33HaC2snsvdCpk2Ekju6c60K7ereZDneXCt7alUEZcSLst
 E+LH/te9Z4AwZ2r6ju1GVAnFowRR441fJZbEsdtHF8FltAVobmhZJtkVNcE564wbLTEOkdYquvM
 hW2N82mwcUULEZb4bakyEqoGjhrlzdHXHzovd7Fcv+OP8LQaso1sNvM0OZsADChkdLd/UgKOIiH
 hSu9MGLab/FytYGHDXQ==
X-Proofpoint-GUID: EZVxZOQumYYnF6WFZjKI5nxp-sBn0QUt
X-Proofpoint-ORIG-GUID: EZVxZOQumYYnF6WFZjKI5nxp-sBn0QUt
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23eb71 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=gWsHx7cjBfqgOSqaTAx20g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=QIGa_nkvD0U5bojFYRkA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055



On 12/16/2026 9:15 PM, Konrad Dybcio wrote:
> On 12/7/26 11:35 AM, Anvesh Jain P wrote:
>> Add a helper that registers a GLink subdevice from a named child node,
>> while keeping the existing glink-edge lookup unchanged. This allows a
>> remoteproc to register an additional GLink edge alongside the default and
>> have both edges follow the normal subdevice lifecycle, including cleanup
>> on probe failure and removal.
>>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
> 
> Sashiko has good feedback (the second comment)
> 
> https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com
> 
> Konrad

Thanks, Konrad. I will address this in v2.

-- 
Best Regards,
Anvesh

