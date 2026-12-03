Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303785;
	b=uD8ddqVm7Wdcmd0UAn7EgCZjtceuQbfyAlMM0Le8dJ+HQwN3AGOfqrqwcRL8LWceqfXU
	 1OnSILYu+8wpv4ktlb3xrKq+EIHEizyEvdexy8lv4zFrVLkoA/NXiMhEtNJZMXue307Of
	 7iB0Tm4L2G+m9K7sehH0CFXnp7zUsVTzfYgiWEnJWDiT9tK4CZy3nSxhxHFZxExX89Mrr
	 yyBLh4mYYo0LfqsWszRTXfhN3aLqSQhCOp7UUoytUkupQHvVDtH+8Ij7gMzCrmKh1daug
	 n38bhVYGS8+hjkq4CGlHic3UgrZNlJJ2RxJcVaJ69la10EIPhjhQucQ/ErIxzszWr1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
	b=tuzNzka4dRQtwFcqRi/17cffCIt9OyopOHyIkt4gTghlVs0Mq3SJRH+sMz/yx7OPhFNj
	 3ulfGHAxxr3QVR5iu4lDu7moDGF9MNC+08Ybnaw5fgcb1bEJDFFTYljC8UdlcmYNGVD3h
	 o7Q4Kvtw223FOj8j5l95uctCMLRTVOQf+uniRfyLTKyNRO6Rr7oi84wlHmSj7iB1Ljrht
	 U7vCX52m5uO57boRo93sTMUyr+YGWvbXXm+amEXQjEk76akpSeIoJCiw/hgvsYMv+BHWJ
	 afmu7Qptg0RVzAQY2WwmE4NYGArQJXA1QYy6m4U6CzFBhbAs7e/r+GDrMYD8Lf9L2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DE1606A33D
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DE1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGBub605048
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 13:16:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=; b=Bz9anAfgS+acOpyQ
	dJ+33PwteaXXNEL7koH2RskLP0bZEMzD1xW6X5n32+KVctuYM2iYcWx80Qw2dwVP
	VB3PDZ3hHQyhqUZfz0k8xHdgjSjGbWGneRiW9uYd1moE1H/bNZt4LUV9qSsFWKya
	0zCWt69jJpnPolCHwCq/ubUAb0c+j1y8kXLil9YCHMfViM7Cm+ojEX+CJXL7OJNU
	gbigI99AeXJzHnsHwiN7G+PPqYzjWh9p6foJgeh/PBV33+eYIBnq4+tI8d6MDby7
	HSOcQX49C+zduaEnPuR3c4cgxgdjH5SQodCzcKPFnGBwOTyO4i+GLacLGfqtn5AD
	Z+fR5w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrrh4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 13:16:23 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e1ae1e150so141103241.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 05:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303783; x=1796908583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=ZPc3V5PUQxb/EMzt6WtW5JVK4EwyQfluStBfRJi9cDKP7Hu6DJyA1Zkw4uQpJX6TWO
         +Rwb5g/h1EKaEXJqLpOYuXgiNdTZ9a+UAh5tTpbxN0T1HIK9Aw02lnzUEon/p5AqXhpB
         D8+ISdXHwy2H8oJ+tT7yezS1qgZbNsGN//oBVpPhxS9wV57CexIJyQA0MO8dmkEBHqBK
         2gl9GsvJKwqEoyATRLge5J/veVJohLIhuptSnP3K7iqx/RsDOQkoEwYDV3K88wxfY3XR
         +EOBO8ebT6e4WtHSM62KEEueBI9VBktL6y1on6hEdiQUZhBlVmiUNUMelevLXCbQA9YK
         Ug+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303783; x=1796908583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=f3CT/984RZw8it9tV9pm4CYl4lY38bdei8mNeKTADVjxsx7Y0cfbMB9gHvD3zCamSb
         ClDCmJC2oWo5nbqKi8kYEaMv4pWVmEVLkNju2LDgRhic3r8ZIpalm/9z7+bMg0wp0fIr
         4snjbSTFlOcbP8Zu1AeW6ha0fn9ZN/YZbG+A0SLjmCSZdfvuDc4KTlWKLjTn6hqaqFyZ
         IwstDY0wKGn2pxHxPKFHXyjP5kt+0+G9DGye3PO36q0lBHMiE0peMyQMrr5vfs/S81sF
         v258QsFciw0UsFSAZ9tRhiMMm6WQMZTlZ1X+dmIe4cwnb7r4rUVeUte5YH1Cb1kwSs92
         2ZPg==
X-Forwarded-Encrypted: i=1; AL+hErGoYvX+L5IU8Iu9wIDDL1oKztx7XbixSyfti5KBber9I8T8zfvFCCb0aqg3TbEbmao2Xdsdos2fmgFH/taV6bZd@vger.kernel.org
X-Gm-Message-State: APuU4Z9bueqSG4paS+Pk2mZDeTG4kYA2nMBioP9fK0IAhw3sl2uXli8j
	qP/57bOCsk0F8vVI6CkoM2gaHx8pGnaOvL5IlD/5YjRikHEXI42yYYHe5fC+/ebkzv7BieWzELc
	WR9hwnQGpys6Lp2htQRwkr9MtqlLYCPYJv0NNI6Vh3JFGGA6Y/DZ1LutBZlartwuGG47e5haG
X-Gm-Gg: AZFdTZfJfNFH/FoSP2rdvUSjZEOqxuC97ke1UfDUCHGecCWdI94r84ITqAlXzWC7iJV
	I9naXSK6b40P4DyLf22zcAqLEEWvyIPmzoIDSpEV8bpc//R+fBOdBbLyvozjqn9o84nyJGYpSq8
	sjXqIgWwDL0h0PByLIK9nB5J3pHuHWZCrljCoK1bahBd2EJ71dHMz/zNh3E1LlRNlJd+mvufM9F
	gcSEznfOy92BuKUdH+SjlKHMvmln/5WNPUpdnpZc7vKgw/s2yJfcexhY1XS+XysvC6mBaZC6M0c
	k6OEsy4nz2LiYXXuxcAsbb0dO1vdLI6mh8FYsfi3r/OAVBg6g7x/HzjtjJItaJW0azQoqoijfCT
	px91/zdvlh0023XC2B9j9IyROz5VUjVWHrQSwNE/lHTYmEYA3bENvuUZeiJrO+LoDyHUaaw==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252207e0c.4.1796303783215;
        Thu, 03 Dec 2026 05:16:23 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252149e0c.4.1796303782750;
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1313477566b.66.2026.12.03.05.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <96f0a4eb-8f58-4f85-a526-2057dacda8d1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:18 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sdm845-google: Require modem
 socinfo
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: SB-LeC24-GYnJtGOkh4d0vvk1Wy9u4sc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX6Xoe5c215mfh
 Xr0Ku52Ce8xlf2jaOtOQga8sRaDD5RWCF9v9V2Fya6//pBETbNDhjZ+9vIk1NNGk9yjdf+0NlRC
 sMf76BN781xPRB2J6GSurd8zY2+wnGg=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b116ba7 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=5gv8d9sLQrmAMvluubcA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXypxgkVcAJD1Y
 zvOKVIpSGnOSplyBEr/9bMEa0+21/tYCr8F7Kzdf4Eg7X1u7kE0S7Pb1pPGlz4WJKbbOpBy4+TO
 bwuBjhhQplgB+MmoQ837TH+bWITH/qNSZQrgVRdg7S8jTZTcQTf9uY+xRyk33KpJRFiYT2B66Zr
 meqKGoyoB3+kVK8tm71Im4/tD9MmOwx2eWgy6rEcxJLKj7AgUlKA2mjOQ5Cj7/prf3rTFU5RmFQ
 TykPCMHIumEe4o5xPaYs5lw+S7oOGuB5Qm7OFf+5/0UFFvhWIcsROkUencXqTac5UCJix716mOV
 BNCjJYZp3u4c/li24V3Nez+4Dl8GpICsPqug6E/ZLxjYxuFhwVDTfjq8bHQlQrAwxG3+H7ZqdOH
 ldQZEj+FCouZJa20MUkcNA6Gs1yoYIzvfPB871lWtuachDQIv4SN/uxoK+nmmgfoEHpK0mZwt+C
 80ILAZHDXjD+O5Qm7Ew==
X-Proofpoint-GUID: SB-LeC24-GYnJtGOkh4d0vvk1Wy9u4sc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on the Google Pixel 3 and Pixel 3 XL reads the SoC
> platform information from the first vendor-reserved SMEM item before
> booting. Add the google,require-socinfo property to the MSS remoteproc
> node so the MSS driver publishes it.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
