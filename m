Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261019;
	b=wUL5ukfUPDHuCgkXfgn4dKGW8tlUoEv/WFQG+2tKwAov4LoXHkgywo78lvyKsK9xv8e9
	 +TN6pKV5X4LWus+Hbe4unEXkdGwdwSvXMBd8DX53Tr2Om224GajRJ3uXaRHQvfGY1iZgo
	 DYllScwdp/2VLJXyU9ruhqd0Ogoa+kAwPXLqKMelKxbL5d0sDWisS743bmCy7u9UsQxeQ
	 jXRApeie78QgL7xNtxWfyHHaRYP0zR+ZUjM9nCdhX9h/MtpstYjYy8jkeXFkM3YTdRV4o
	 SvdHyxjDrkebkX3LwPq5BfV7tlPWT194DiyoiizdR+Qfnf84rwF4QjeWgBM5p7z1GcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
	b=mrcBisKyItR5kFl0y+BKF8D6N+zkdLSL/31NaeU/sVFm9Ksc3v+9OQIfV8e1dt57DLz/
	 TOcPfXOUnSUPyRgaINeKl0FTw/vUHBITt4bSHar36EBUUckY5dJw1US0VfDAiMJNsnwxD
	 ksQmnSp/9dYIJSedowbnloNRokt82mlnMxl+83hS27vowTeSWrQxSJRcEb+Fw5dsR4oFH
	 yOx0n5McOHDEF7qFnaoa+NsIh14AGRAdtrt3MF1prGp8/bZ+GbC4j63yvYj5ei/iQwcCT
	 7sju5ptpZTDWBvkMgHCFRtfW3fqOGM14dNUgZ2XLhVnDned2EwIjcYyCrol3k/YlBpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94678606A32D
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 15:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94678606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvmF962920
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=MOLaSiRqRvdgoVt8
	yMkMyKSUP4SE1eqhcjGi6a1Om53Gh+puC3EaUVTpSouO+JuVjaUEm/JxCmidRTLa
	brH3HxVshqcScjdpDARvHx8+JU7vKDxXGo7ywWBZHo7KcmlrjIDc7RvAd7GON/jM
	Fo8WAlLOSW+M6yUl2375ArjV+IhilQRKkAqctIXnAvL25Iba3ojl7ara6KZFtRv5
	P86NX8VtJDaOV/nuAeEHAuuAEp0ZXcmuskSngYtVuQAHcKnsiwjSZ4RoM2DrTeEd
	WMYaN5Ef2OCzq7eKBjXj7ZcbpjxCR8E2Y/3jGVxBmH4geiOT4BdJaoC4ceIag8ia
	8YJsWw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjt5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5714017eec.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 07:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261017; x=1797865817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=dbrR1som5J2dGjmwbwVOq9hG8cGGTCnJGu8xdmilFPjKePt/gGNwr/TgUSc3lMXaiI
         ZhnC+5NAPb97cmJ2I3iqUWGYCQAzEHmPGTUM4m0E6MVIbKcIChOmNwWyceb3Mfsfg24H
         5okVx9l5kjs5ltnAOBhGILMRBX/13Ya6Cv3IlcWCpHEXXzU+CXo0UnrxnPaPgxCzet5E
         xiYD+7e4KgXzq2DcdY4cE17U4s7ErA9krOS9ERl4gVengzZmr1IhEj8jJVD0gROAgD/z
         EC25ZacDAt1g7DbVqrUNk3yZXhl+IZ1JlneH1AM/0Bg1uwC93Idl/HK3fylqTOgosJ26
         68dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261017; x=1797865817;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=Na8h5JC4MExdU754E5ZrC3t4B7LX9ANpLTfnXMtpCbXG9Xwest3WurDI82pke/WyWo
         M3dAhPTkwVcenNWKFOGl53p1X62SMV9BmYCprD7WK/ozRG68G1zjT2V9bwbysQmheB65
         cip0kCjmTchVc2ap+sUi0kMDldH9xv29f0YeE/itJbieGoY1cGTempMtEc8xkGoKUyYy
         w7ADVrILEt6F0ok4fbZYavClTqpHT72/WarB9F0XuzQLvQ91845uFriejozpkFvqnWBt
         epzaB93yuHiqkCwtW1p+tu6oKMUi/Qt6Usw0/sywlIJwiMW4zUXtYz+RXzq28iEpIa1M
         VVDg==
X-Forwarded-Encrypted: i=1; AL+hErFoGzpQgHrVLsYP+4wyQiLle42kSqy+ay5VZ2DcLm89unrVUzd+1fi8dfxoBKM080C1WWZDTWQCDpyuR1vREU9o@vger.kernel.org
X-Gm-Message-State: AB4q+uEuNZpp+PRbhS844l5nJLSqha+bxvVbSCnKrH74xRpXeDimhuoc
	QVDLP989SsE8unGKW+O43EfILVOdxmKpENO1OQRTUNp+XhxhW3u+fBUMHYaZqpD2r+YwauiKIpx
	WeC9frND8Ne+4ydijGc0hf8nHlIzexFfElhh0G9wUk7B4oIs82IgGdJZ8DLTQZSHqW87aPZvF
X-Gm-Gg: AZFdTZfHVSwv3sGWBRU6uDPaDvcAzj+u4+n3UtqqQ+7Y0r8J+VB44vpqCBARotGnj4N
	xyokIkyZ5mtkt/axVpdVw/ALT9EYrixNQ9aXJuKsk24qgpYxzpKlETJTipVUklYkP2yL6Oqht2j
	C52uDjib+fRMqgVaxJUdzX63jTk9vWcazk2O/MMCqV+TrQWF5se+X2GYAHUH9tnPHEM50j5bxCa
	s6S97lPy1nbvRl0UHN949bKU3l3v6XjkpT5Jr0COa9ainhHJIQBi+9ifn+dt0fFrOGx9BEneMv2
	iRiwkwb1FO4COsySSfOte8vlFMXSQ+X3pflLu9m/GZZNIutRwFNES33jM3NztUue1nRZkZPx1yG
	KOJdf6SoDPs2K4DMh1FdjV9cgZM/fj2oTuc1QuOg64WBUu8L6S2tuenhcvROhavA2Dq2NDDqVwX
	IYfE4rySj6NnwjBd/yLc0G3eTCwGP8Qp1Z3zvekFWtOibS
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814410eec.17.1797261016300;
        Mon, 14 Dec 2026 07:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814363eec.17.1797261015592;
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm26090868eec.9.2026.12.14.07.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Message-ID: <16e8c6b4-d9db-4a0e-8d18-72f7d3a4694b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:10:12 -0800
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
Subject: Re: (subset) [PATCH v4 0/9] Migrate PAS clients to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Bjorn Andersson <andersson@kernel.org>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <179717849287.1234987.9934051881040464121.b4-ty@b4>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179717849287.1234987.9934051881040464121.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX6PKxRC8lYuPl
 WANnRgEU7BzoKfguBQ5dHQiGT37wao9GB2mdwgN5/3D3dnruCi3YY5C9nLSDdmOAzzOvYAc0S5n
 zGC+NMwjZgEIxhA2uomITsmH3QfRTuE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXy3EALUOI3lfb
 jc1j35PlKWxINvTME3JxlVtqwn/f8oHPUAJj8uhYNgH1g2rlS00oe2x48SbcZIML8FPfKUUcW5z
 tAwHnYbrkRScnhl1EAk9CJu9sMcLvEc9IQEoUKKiK7/ZkLWL2lxlymuZ8jjfxKypcuB7EnpJCtR
 2sb+8q4kiplXTZ7jCBZvr0DxOZ9s3fZ5Sckl0iKMzj7hnEp18CxCpSShiYM7G1iKMlWgCjhUPiW
 hRVhsKHdiEYJVJySIU3mgdZc8gs5ohcCbf46PGvJ4eIAuh+xLGyXMdQfGPRjuxMTnWUQ5k3lOHe
 imqY8YdBGhYf8FSzmr8NpIx24m9+RmspCSuQNbqABCZjQicdcmxY6K6/Yk3WBdRD5m+7Dl9baRq
 7JK8WJutbAbnZx9G2wyWrB1LaG2R2pWtl7E9BInRYd+hboAYAxKcjyt0QFJV57RTMbTLY86trey
 vOw0ctkkaWOwBkc1bCw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2006d9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=mKAEt_WvBhxFOPF00ysA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: MhxZH7AERkU8YhgJ_OlGJeZn1tXeW3sL
X-Proofpoint-GUID: MhxZH7AERkU8YhgJ_OlGJeZn1tXeW3sL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1011 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/13/2026 8:14 AM, Bjorn Andersson wrote:
> 
> On Thu, 10 Dec 2026 00:54:42 +0530, Mukesh Ojha wrote:
>> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
>> public function, migrate every user to the new PAS context-aware API
>> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
>>
>> This series migrates every remaining caller of the deprecated APIs
>> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
>> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
>       commit: ca0bc77b0b8a8d9714a42c1fb2596ab90392ee76
The cover letter says:
Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Will you be taking the rest at some point, or do you expect them to go through
the individual maintainer trees? (I've acked the ath12k change).

/jeff
