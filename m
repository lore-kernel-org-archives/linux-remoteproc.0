Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454438;
	b=eqhCGww3vE12LsA4sVOhrRNUDWYBFeE7dGvWdpqeJjgsL4usggleExPQ+q3kP2yzQHCV
	 v0dr4nBV2koW6zfyWp1WMVZDSBmKT2LPNf+rJo7QgcqlV+S5NBdZLdYqgdwx7uRrL//C4
	 XO7/Jj3WxXF5MVY8pZsjSoHcplJD22zDJOM1BeVOBh9uuJwcq9YF7GoDmHRCiGNnmzKin
	 qRhBaa3BMUP0p+2frrf9RM6y3j48C71cJsRKE8wYDpTXP68LBJBddSe60NGzOvBiiMbQI
	 FfABfznZHJgwclhWBKMKLfh2tRseWdXN4UQJp8EdSYD4iIw8QE1QANU939R+XDk7udw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t+Eb6O4aRZr9VOX2LQjRirxkWVgzI+5D3GoDBkRlZrY=;
	b=UNySrgKzipBrbpaIeM9HW/ABTin9FiUbCHvtCs01ewct7y2Q/QxnJ6G0C71+wXPeCNLq
	 ZTUoA51g5hHS0G+Z0/MxLw0IzRSeUmysAICtLm2kzAdQKeAyCdCf3R6TRs1fubsdVQv22
	 mjPuhgXrt686XzCyE29SN7+ZSN+l1yHxs2Cb0NqmGMRWI+Wu+IBz0zrWOYoKiuInamqsy
	 18AQ424dGysMqy0VGV9llBDblOJUjhv3NIYKJ6fVaGxy+3tI8fySSBTr+daUX4Uir02en
	 aqS3CEm3v+CTfTRdHqEl2pVlYP2jHuZYbeOZsi5esrBQIC9WlwY+JIFOleFyK+b2XMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aYFALLcl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFh+2BeK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372C8606A680
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 20:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372C8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aYFALLcl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFh+2BeK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Xgf3467129
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 20:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=t+Eb6O4aRZr9VOX2LQjRir
	xkWVgzI+5D3GoDBkRlZrY=; b=aYFALLcl9RFAc/uXNI5wACyZkOcRq8B3aYJ+H/
	KgAdS76s7Ght6hFM5oqCrsFiMY6Q9r8Xin5AJJ9W86L0t7SLZv8D9QC+7NsUOn0d
	bgT8ItpA+cwZz0gM3jtJttND+6mRSSgXTBjVl/ZTkzMnpofWaFsv2MeZ5jsJ+HAy
	7oFISrEiAcWscn2MF+O3vbt3ayWURFCTTO6nX4VIJxBVgxaMsgUvrSQgauzs/Kn9
	oyPYtoy1wNDVROBk62dvEa9JqX1cAChlQVqO6bpcLVZOvO0/iQ5CDZDWBB9F3m9x
	xwioni8AtpCOGy1+Fvfba12FhwGsyZFrvevvzaI/p+Tv1pjw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csqa0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 20:53:57 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9243bd38af6so23898576d6.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 12:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797454435; x=1798059235; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t+Eb6O4aRZr9VOX2LQjRirxkWVgzI+5D3GoDBkRlZrY=;
        b=NFh+2BeKCxoFizzFLTypRInBB6ZXd1XeLtQKdT+IldSkkFbZeA2kvA1gIGUGR+EJwC
         fQQcWOcfXMno+tXdO7cq7auanl8vZuCIXG7R6FlP2oxvqZHNMV/hEqRFtQ/RZe3HVmOW
         2jHwMqaQ0IGZHA/nogW6KyfTwv8RtEJb65hVi728X7Vs0eqf20gceOUO4XQtDvi1ljQX
         WKy1uyP3RVAQrLV98J/1RI1Fo2BKjGjNnw3rCkzpYuc9j3VsLGO0HAy4spgOSIml0PPG
         tujpu+n0oS8aDa2SsZlUh3WhwZg7Gvzb7sGTJo2nlhaC8vcuqCJjt2lKPGj3QGWVSTCd
         u8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454435; x=1798059235;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t+Eb6O4aRZr9VOX2LQjRirxkWVgzI+5D3GoDBkRlZrY=;
        b=d+CXjVz8N/vxKEo9oLmfxSy8oOlguVC3kBtDKngE6IZhVdUCCxrGEgOwhlO8RxdPyL
         h15mNmfNzGmTm9zwFFYZvQWNnkOX5PrOJGYc7L7EIVGx7KNqnWg+ZO18u1IIrj1ouz2B
         ju5EnyUYK2Im3/d2NUJ4mYTD/E4UeRwklJxMjKmXPZpryIx4XPin4LAKMrE0zYYsUPpi
         d/x+2dQfaQmZZ0j4IB0TIGhbr2nwKImE4rRI/Vsp/+nWK8GV3XwzxuY3ipn38z2kaTQM
         LDFY+1meSv84K5FXt0lSuzSNXiKFIDe+b8/JexfRJDWdsTtdbJ/bWDFYR4NOqyZMpsOt
         189A==
X-Gm-Message-State: AB4q+uFJF5vl1Y0a1gLl+6N/ZwG4cNEsMQ8IquiCRbp4uoE9HbsTX3w/
	nu8WT4wsk8MKY9ReRLSPq0wxORyB4oHmE/Z4fItFb5PL0ZUXnafchiMncyCmAp+LYqYsW9y4KRE
	9+RDKbrMoJFxNYjX68xbJ1J45ZtNFbdXtJN4g9Om0UvHlcSS8A8/D37zpymGBNfig2tWieN+nL7
	mhbnkIY0c=
X-Gm-Gg: AZFdTZegggRAlN0k6cTkGDt0tWhiiXULOGM2vPh3mj5MtSBOiwPy3AR1R4/+eVf7v+4
	a5h3SOfJ69km9JugThtABBF3eLozCz3z9Pwr07S2fP748QPvrNJoTB1Qv5DL7wiCH8Y5U3FAFqp
	ky7b7E2SgQev67r2C/9nkXlAN/m/hP1qtARiaX7SfVEFo5uCUiyKaNf+vRLiUjFWnKLKqal0Giw
	TjASrtdHbp+vXiltSNPSEsWvzPXWC2WZ6cDpGzqgyNOsZCYcekHqK1RRT7o092m7GO51JoeN9hq
	nvwBt59h7qzPbVficrFTmAalaFsQIU3adcxUFbfs0IWXDqtm5u/KsPNuMINV2OQ7OeZybcjvmHL
	odg9yp4sZ2BSw4e7JLfJVoIzzsikQDDxSDNfV0hHaDU2Xi68rSq+XpbvJj4L/TTjedQBtYXfFQH
	1SI+XNSN/5ZfHqoCC9BQ1KlKrO1fjFn8IOFifZyF0+X0Uq20lZomMMgMcDCua+CbLEy7hwDJuTM
	1G2CTsyHhTbgA==
X-Received: by 2002:a05:622a:ea03:10b0:537:af99:b562 with SMTP id d75a77b69052e-5603fe4ce55mr39413911cf.47.1797454435154;
        Wed, 16 Dec 2026 12:53:55 -0800 (PST)
X-Received: by 2002:a05:622a:ea03:10b0:537:af99:b562 with SMTP id d75a77b69052e-5603fe4ce55mr39413511cf.47.1797454434475;
        Wed, 16 Dec 2026 12:53:54 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm36792535e9.1.2026.12.16.12.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:53:52 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Subject: [PATCH 0/4] misc: fastrpc: Release DSP-visible resources only
 after the DSP has shut down
Date: Wed, 16 Dec 2026 21:53:34 +0100
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22PzW7DIBCEX8XiXCz+jE1UVXmPKgfAi02VmITFV
 aoo716ctD31tDurnU8zN4KQIyDZNTeS4TNiTEsV/KUhfrbLBDSOVRPBhOaCa+oUDRZLPnuKmOk
 IATIdlDGDd51Q1pJqPWcI8frAvh+eGlf3Ab5srO3DWQTqsl38vJ1+kQtcC8ViXTzG8vWDynBZa
 7Dy5JETINpHsF3z+szFNO/rJltpWMelopzGnCbIuJ9Smo7Q+nR623D/mLnkSnE5tMZ0QlQrzrB
 MtX1qpzXtE2J7We2xEk5/mLMtfn5ApBuFY0ZzA14E0Xd64J5xZX2vvLA8hLo54/9Kb5xYdo3oQ
 A5Ch5GB6OrUyoXBaa2sGG0H1vTMCwiMHO73b7XcjlKnAQAA
X-Change-ID: 20261216-b4-fastrpc-ssr-defer-84998cb524aa
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
        ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
        srini@kernel.org, jianping.li@oss.qualcomm.com,
        mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5999;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=1FLVysBka/Ph6HdC87szs2o+Xq0mEYM6NBk5kBgNTPs=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpaH8BL1GNbqvVyMvGEBofEZC8TP/QCRLx+P
 Qe59I3yNXqJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6WgAKCRDxFAhMCGER
 EejKD/4n76b2fQGUB+fFzWX+Rxc+JNYJxeX/37pS3EQgc13wg+2gEefmmxwfNXlVM6Nu3P76hCs
 o7s8ey+0Fdr4EpQsqPatBVWA7KKNtphDF8GE/wCH3kK3Du8siccnFjNsb2vLYJ1iFsee0EWTJ5q
 Al/tP595upc/0b5APwMcOpgcQqSeVknRrRCE4AR8E1Z4p/BnuSNnIvAm/p9W+3Lu0/N1rD28cm7
 sqKWETKDY2LTm9X7U1OWLgln3GwpJOahAU8dctiTYeaxPXiqZGz46TJlQea0DaLcfDnEQLEywjI
 L2FvTS3AlkbaKqf7RSMDaUPBai4/ns+5cxeLW/2Ocnpx77cZE9tIt6LIsu9NlCHrN/nRwoRUePv
 dgJhUjPKR34a/18aTCM0bcUuUw9Hw20bDx5769TrIbPeln9Dkb0Bauh8Ad7wEOlSv/HX+P7FNe3
 XaRYviRv59trNbHK8QHzFu6SXUfVCz386wOBbHY5XqpOdrQwMlBhv2vXwgta+usQaPJMte7QAVU
 NjjafS8U6WFT6/9X7LOZYyjxCZ3cchB8tAv1+GwaaUARTTHsXA3rNCLB2jKGrHHIJ8bVnL0nq2W
 E8n01l92MVatN98PK7GNQ065U/i57+m27qUCSyXJr2ildxxJN1VWv+4Ufn2uu71pkF0/xw1Xrkd
 WHYZw1qjxKYiqAA==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22fa65 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=rUro9k6wnjbc2JWqdrcA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX0zv1YDQbnhJc
 vgt8upFBRjtcLy1b1Jene1YiN1nLLU7IYKoa7R7/+4zumZBsMZEc7hfx5iDuVJ78GEICeuoSn8a
 P4fU+n52SlUF9fv+kuPRWA9teooMkp4=
X-Proofpoint-ORIG-GUID: bUNjSS3HKcnPmEdBnqwPZPrkzs-oJ9ZJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX0vxaf1wPDu9C
 n4bHmIH/Ekj9ZlBTXFE1aV1DhPVWTytfAMy/mGgPkmp4EWRmgezyOl5I1bNeFlNu/t1LIVuZ8/G
 Qhf5ndcorA0A1e6ELWldmkWQRjuA7bGAMtUa1hLzBW+aht2m/Nki7d3gqzTyc6hzlJbeu9g0Moy
 SIQeT8qhfO+qlV+0QoTC4u0a8JT1K9ESnhbVd14ymxVsC4tFoWq8PePlZmIqRivwlRLTSGDcETf
 OS974GrcJZGmJ1STlev9YC6B6NsVx+Urm6FXjFS0XHrXulJjUt2hpPBQ0hHiqCuu669tmpifZDR
 6Wpv6QeNftJ1e3pzmyrBcaJ4Wyo0mq22JEtAGQcGnefEv3MCFk+58l+1ueGlvJ+OcdtmrVK3rTG
 WMYbwtCmavCp7e/uqFnhsDVpyW33RM8t+BHhMn7m4b/8eBJ34xgZyhVWb5IUPo9qbf5oeBBCTn2
 ngurGAUpxP9neZuiW5A==
X-Proofpoint-GUID: bUNjSS3HKcnPmEdBnqwPZPrkzs-oJ9ZJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

A FastRPC channel is removed from rproc_stop_subdevices(), before
rproc->ops->stop() powers the remote processor off; on a Glymur CRD,
that's 250 to 300 ms earlier. At that point, fastrpc_rpmsg_remove()
frees the buffers of the invocations in flight and returns the Audio PD
remote heap to HLOS, while the DSP may still access both.

Since 5cb8f2410bee ("misc: fastrpc: drop the DSP-response reference on
channel removal") in v7.4-rc7, recovering a crashed ADSP with the
FastRPC daemons attached fails on a Glymur CRD: the DSP's late accesses
raise SMMU context faults on a compute-cb SID, the ADSP reports a NoC
error on its next start and stays offline. I reported this in [1], with
a demonstrator of the fix. Without the compute-cb devices being kept
across channel removal, the same frees oops in the page allocator
instead.

Patch 2 drops the DSP-response reference of the in-flight contexts on
QCOM_SSR_AFTER_SHUTDOWN instead, which fixes the failure. Patch 4 also
returns the remote heap then, with patch 3 preparing for it.

To receive that event, fastrpc needs the subsystem restart (SSR) name of
the remote processor of each channel, which only its remoteproc driver
knows: the device tree has no such name, and neither the glink edge
labels nor the FastRPC channel labels match it reliably (e.g. "nsp0" and
"cdsp" for SSR name "cdsp0" on SC8280XP; "cdsp" for all four CDSPs on
Nord). Patch 1 adds qcom_rproc_ssr_name(), which finds it from a device
below the remoteproc, such as the rpmsg device of a channel. This makes
fastrpc depend on QCOM_RPROC_COMMON when that is enabled, as do the
slimbus NGD controller, IPA, ath10k and ath12k, which register for SSR
events too. Bjorn, Mathieu: as patch 1 is needed by patch 2, could it go
through the fastrpc tree with your ack?

Dependencies
------------

The series is based on next-20261215 and needs the compute-cb devices to
outlive the channel, as the deferred frees use them. It was tested on top
of:

- "misc: fastrpc: Set .owner = THIS_MODULE in fastrpc_fops" [2]
- "misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops" and
  "misc: fastrpc: Keep compute-cb devices across channel removal" [3]
- "misc: fastrpc: create ADSP duplicate sessions before registering
  devices" [4]

Only "Keep compute-cb devices across channel removal" is strictly needed.
Its v2 conflicts with 5bdab8e3f765 ("misc: fastrpc: map ADSP remote heap
into remoteproc IOMMU domain") in the probe error path; I resolved it by
calling fastrpc_cb_sessions_invalidate() and then
fastrpc_remote_heap_release() there.

Stable
------

Patches 1 and 2 are for stable, where 5cb8f2410bee and 28b1f55cba43 were
also queued. Patch 2 needs "Keep compute-cb devices across channel
removal" too, which in turn builds on c3902eece111 ("misc: fastrpc:
iterate CB nodes manually instead of of_platform_populate") and
d344069044e1 ("misc: fastrpc: move ADSP duplicate session creation to
the driver"), in next only. If that chain is too much for stable,
reverting the put added by 5cb8f2410bee and 28b1f55cba43 there would
avoid the failure, at the cost of the context leak they fixed.

Patches 3 and 4 are not marked for stable: no failure was seen from the
early heap return.

Not addressed here
------------------

fastrpc_notify_users() also takes over, and later drops, the
DSP-response reference of contexts that were never sent, or whose
rpmsg_send() failed, as the sashiko review of 5cb8f2410bee pointed
out [5]. I plan to fix that separately.

Testing
-------

Glymur CRD, next-20261215 plus the dependencies above, adsprpcd and
adsprpcd audiopd running:

- 10 ADSP crash recoveries through the remoteproc debugfs "crash" file
  per boot:

    dependencies only:  0/4 boots pass (SMMU faults, NoC error, ADSP
                        offline after the first recovery)
    + the series:       8/8 boots pass

- With the series, on one more boot: 20 FastRPC transactions without
  restart; 40 ADSP stop/start cycles through sysfs with a transaction
  after each (no settle time, then 5 s); 10 more stop/start cycles; 10
  crash recoveries while fastrpc_test transactions were in flight, each
  followed by a successful transaction. No SMMU fault, NoC error, oops
  or warning; each of the 60 restarts released 3 to 6 deferred
  contexts after the ADSP was down.

[1] https://lore.kernel.org/all/axxy2eHhgMi4rvXo@tern/
[2] https://lore.kernel.org/all/20261206172023.3905134-1-irogers@google.com/
[3] https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/
[4] https://lore.kernel.org/all/20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com/
[5] https://lore.kernel.org/all/sashiko-outbox-218551@kernel.org/

---
Loïc Minier (4):
      remoteproc: qcom: Add a helper to get the SSR name of a remote processor
      misc: fastrpc: Drop in-flight contexts only after the DSP has shut down
      misc: fastrpc: Factor out returning the remote heap to HLOS
      misc: fastrpc: Return the remote heap only after the DSP has shut down

 drivers/misc/Kconfig                  |   1 +
 drivers/misc/fastrpc.c                | 375 +++++++++++++++++++++++++++++-----
 drivers/remoteproc/qcom_common.c      |  28 +++
 include/linux/remoteproc/qcom_rproc.h |   7 +
 4 files changed, 364 insertions(+), 47 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-b4-fastrpc-ssr-defer-84998cb524aa
prerequisite-message-id: <20261206172023.3905134-1-irogers@google.com>
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
prerequisite-message-id: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
prerequisite-patch-id: 97727104325084d05501f3f607e790a770a19813
prerequisite-patch-id: f1a962ac4f22c18885a68d22a876ebe4e9af7a3c
prerequisite-patch-id: 3bd2b09619ec2f275681c014ac74c2a1ffac7b9c

Best regards,
--  
Loïc Minier <loic.minier@oss.qualcomm.com>

