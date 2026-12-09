Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844312;
	b=iSAHzx8c15Ep4OKTs4WOaYjnDCukMd3XKc1TVSwDIYEgpL1uq3nk8ayKIfQWdbckRQ0j
	 GYeJ5f7r1drv9cUxH0YZ/lCwWaRQl5CqyuiUkBxy4amT47bfSzAkwUgSHGrt6S8FWM5n0
	 qt4BKONPY9P+3qczwzWla1Qb0V+JvP/ze9ou4FjjoIhO8cCBPM/UkZU5yXaDlnEkKDUon
	 69eTx8d2XyM9kzCDsbVCBeQZL0A3zo/LxOOKvSIsVrBn/YrDUWi4OQIewzv01OKZwRnVp
	 9/HbNuosxqRrNSkN3ur4OeGnct4mWxQ0ukehWNOiQnq4cPh8gE0Xs+NwF/XG+fFBu1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
	b=NsVAhafQH1OYFrVjvlQ7R3LFZPi4C/CZSSAjN9PUaD0uRCCzPGoCGW+2myE2ZwmvdUiH
	 nRPpJafQ4gFlqOrk9QdKyADh7Ji3F8+sskHEmQsf3Wj99YhGQRerNaZ0X5fEEj8K2XpWC
	 1cGzgm9tXQCOpr3ge/dOn0mFeBsMaY26TD68G+fya1qCflg/VXv/VlnUQ90iBZ5aHZw2P
	 lyiVQnuLcQ0ctmC5CT9tWK49VQI3hXI3S96fLoKfunvPg/WV2q1YojT6MJykNSvFIs7k2
	 nE/3B33Quk+K8KSSowBb/siiywTLRLs5a74Thd2cnunlrQabdoA4OJvMicMzO09HZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E28iNLvX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD52B606A31A
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD52B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E28iNLvX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8PZL513613
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y
	35nbdR78=; b=Ff0JHgYsB1ptGU0n0IGPTttIt2R64k8hpsPHLOBsSoJkAmWV+qs
	iEfbse1jwri2Lpq8Pqg7I38/OaEPTEiex07IJGXqTnIh9WHvOFDY/TXIJlHLWm8a
	g9QAD5iEtz0xBFqCA3fxLUitDeEwXG/b288G+m2IFBVnpfmKQMYv61GQpphhhd1F
	BqWMBbHQXSMFYXoUM0YZXFCqlb6omZpeTGBn+WqGIn6VcCD1Zlk3IAIaHbmySdC1
	NPX3xE/P6cb2T0o4Ekjx6aL9hhA/QRs7EzXO5bWBfeiWjOujvrUb8swRj8l+WjnX
	AKpkM+YVodfcTMS/0CMJRRU9+aQtOCqkiag==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0aa0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:25:10 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8df43ca2a45so1129408b3a.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844310; x=1797449110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=E28iNLvX/4xSzqtyqdy0mhtjp+kOEILISa5bz4a/677BO3ywvuKb+n8TFX0l340Y5G
         mAL2RKosgeT6ZGpC5r/4NZQTzW9apcQ33vQdRgxDCZbw32lEZ5EDntdH6R9AbQYNu+97
         1kQz0CmmOSkjdwOTcpUVNkSv+NCV8VgfNVmay9x1p1D1ErwyVyGX1KqO9s2V+otyfWOU
         X9uP7USb7x+9crIuwzorXNmZiC8OOlNpT3dbMhjRALibWQBGwh0otBcV/JCP5yH8++to
         /kkK7Txl7HG+gxy/nwtVfrk/KJ69/pm3AE1TOOHqhKgIy6UO0MCx0B9yXRLY2F0/v+ql
         h4bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844310; x=1797449110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=xIqHGvU8MdJO34fZyzQ9jIS9GBxzqmO0WWPoqdH/w4ctiWafEo1GEN8pNLo4MsoM9a
         yqBNOwRVyOFF2OyCIgXQ37G8J9RqNN4JxHl9lHXcWDsD6yg5q0xAiidxATneHhKpW3WI
         hqXEAuxbpGiemwY/J1xfWkp34ZsxijN/tOz/tLX4QLFCRUdfPM/4wzFJQ2QmtMwoCZlh
         0NViRtNX+K3XG17clV6tVpNpOBumOy+e+0x/zE2/hzRvAPV0nB6cQ0N9/L4Q2bd1wVuI
         3uDFkbNwZLxbo/vpVyGeJiDSTTytepa5ifuAiyNWR2cORZs+QUJSt9MBE6r1jc94MwZb
         iJ+w==
X-Forwarded-Encrypted: i=1; AL+hErFGTMs2rN54znLWtuYSxHXMQyZqqX0ZRWrNojo1h7h+wpSKC0dDz0NVMZetdf07dcWhezWGZYNrb2IpEEPMZLS5@vger.kernel.org
X-Gm-Message-State: AB4q+uGl+MMHbp8fZ5mHnOCQhAFi3osVemUs6AJ1tUv2nii54p21lj1k
	lEWwLvl1RABMIWBMQz0WCfwUHYxALytojWXhxVwFv9qiF/uCbbhIGmg1abNW3PEWn6MZ+8X1abs
	It6rpoB4nFCh8RTE7FiGLyyJrGuvo0+ycbWcSmc7Izhk9708Po7BAcyibZ9BMIEaCWbnbA+zeqd
	3ogpbx
X-Gm-Gg: AZFdTZeIqfjJhoE1Cm09o0SuVIq6AE2VOv6FLDc6ixASmILrpYnqSZveZLzjlmgerhB
	v1jXyDmYnvN31CkJAVCN+wCknKKfudAasZyyb4g4jzZfIKlK3AwC7Rk4nAqykSNB8dgAXBlhIkP
	S15Jq1x4uzwWF2SlaDYK5rPrCkTweLLoKhl7q5jwMQ+/HvgEPJlSXV4PPDh7qEiLHIspjVrEtkJ
	emULF+kgsZQtKj53jDCWMo5fL4La9DEBMgmjweMTnLAoBPnPMw856LT5ZGWVraPCAp8Pb2h57O3
	XqFV9maZBPK05jYyXUkPgW97PSk1uUDWUTN5ph1jsf5FuuOF/UnFC5U7o2oOjfi0W4ukPJ00zQ9
	+J1VnQ6ziDA0aCh4h3UUyctuA9Xr/zVrMXHMOW+aCPgeKDTNX8PWWo6w8LWDzEl7SiRIdiPd/p7
	4y
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925200a91.25.1796844309435;
        Wed, 09 Dec 2026 11:25:09 -0800 (PST)
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925165a91.25.1796844308823;
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:42 +0530
Message-ID: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Il-7vxXdidapwTvujsvM5r7r-T9yeuqf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX8LYwm+LXCBD5
 +O+Rlk8486gMjfOQNHaaXSzhqyA/fZMmFuVm2LFsCYfQYFYoHPQw3b6ST/RtFFOKiOWCHT9TN7z
 Q60p4jUTYyAoCsZ6qo6PlVH3bvrKQNM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1J1kn5Bg6/X/
 3a6oTPd18tfR2s5GwIRZh+Ee5EvJcmnZqDDQ8+lDXIOWnAgh3jJDmStH2c6H7VxWSmt6Qct+B7q
 cFhDZqIzbU0PilhyCHG2xP31I0pcqabvd4NfHxEbFJA046w8GAd9nyBQyeRQL7X5wptClR2P/bN
 D0PkrDxNqaZBg2X+0V0fPXJEXik3mp0wcKwoiPjlHK9DYjKXI0QjjfQiUCKBkKVHPle8daG/KJz
 3M5X9decPWsIwkVSacMIXdqk+jFKAXK3et0GeS3U9Fc/Jkf/tckklVDOFz6Dq+MUF6Uo1JZ1EmV
 hy7JpPiyGFNXeWSvzJKq5Rkm52IGBz/XMiCuyrFZBCIXHTQ2rt9yM1qla0l+Iks6EplrV40w6T4
 Qlc9YhljkdyxMLs5qN8APrGe1tZ+Ecbj3CBl+OQwtbsdUgZw/nnxepOkTuv5haen8whWbgc2GWW
 AK9tNAp7fdL5dOsEeNQ==
X-Proofpoint-ORIG-GUID: Il-7vxXdidapwTvujsvM5r7r-T9yeuqf
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ab16 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HLFs0uR_R7ZgEvxmAyIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
public function, migrate every user to the new PAS context-aware API
qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().

This series migrates every remaining caller of the deprecated APIs
(qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.

Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Changes in v4:
 - Addressed Sasiko comments and added new R-b tags.
 -  Link to v3: https://lore.kernel.org/lkml/20261116162148.2864501-1-mukesh.ojha@oss.qualcomm.com/

Changes in v3:
 - Added Acked by tag.
 - Fixed build warning.
 - Link to v2: https://lore.kernel.org/lkml/20261113185009.157893-1-mukesh.ojha@oss.qualcomm.com/

Changes in v2:
 - Addressed Sasiko comments.
 - Addressed Alex comment and added 1/9 as new patch in this
   series and use the  API to other patches.
 - Commit description change.
 - Link to v1: https://lore.kernel.org/lkml/20260925155737.4161358-1-mukesh.ojha@oss.qualcomm.com/

Mukesh Ojha (9):
  firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated
    context
  remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: iris: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: venus: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  net: ipa: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  soc: qcom: mdt_loader: remove qcom_mdt_load()
  firmware: qcom: pas: remove qcom_pas_auth_and_reset()

 drivers/firmware/qcom/qcom_pas.c              | 42 +++++++------
 drivers/firmware/qcom/qcom_pas.h              |  3 -
 drivers/firmware/qcom/qcom_pas_tee.c          |  6 --
 drivers/firmware/qcom/qcom_scm.c              |  7 +--
 drivers/gpu/drm/msm/adreno/adreno_gpu.c       | 22 ++-----
 drivers/media/platform/qcom/iris/iris_core.h  |  3 +
 .../media/platform/qcom/iris/iris_firmware.c  |  9 +--
 drivers/media/platform/qcom/venus/core.h      |  2 +
 drivers/media/platform/qcom/venus/firmware.c  | 29 ++++-----
 drivers/net/ipa/ipa_main.c                    | 23 +++----
 drivers/net/wireless/ath/ath12k/ahb.c         | 23 ++++---
 drivers/remoteproc/qcom_wcnss.c               | 12 ++--
 drivers/soc/qcom/mdt_loader.c                 | 63 +++++++------------
 include/linux/firmware/qcom/qcom_pas.h        |  3 +-
 include/linux/soc/qcom/mdt_loader.h           | 12 ----
 15 files changed, 109 insertions(+), 150 deletions(-)

-- 
2.56.1

