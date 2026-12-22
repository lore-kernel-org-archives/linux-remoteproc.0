Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932301;
	b=d379Za9D/QElWoqtL6qhbxdfd59Pz2zpjgXPfIdP+CkJ2dewFANz1/MEv4k4J8O74A+E
	 fzeEusgJ/aXIPVW+1hu0R0Aex4EnHqHPQEvbkPFCfXub/1LVVpuPBCgpVBu4XWN6k4JGt
	 Va/QwXtYCN+ndsWCPpuoOdl+1N5wNZHUjBbjQSKVUz6PFlcclYJKSUto1+0gz5t93vjj5
	 iQ/il7snxjAYFbgHC8FQ86nSiFagQxnOTuEeeGJ+L0EyQTIzemdaiputJWHuXIwbpPI5Z
	 wm4+uOwtSAXef0UWFRsSwHn196aUIneBAO0LiB05HqmbchZaiSsVCmmb0daRQX9P6aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RSZDhO61odEsmCGVk8Wfe41ERHgO/R/FsFJBJ8vqnpg=;
	b=kN+TClzfFq5TIxArrnQKma9NmrWTA0RNH1fmi1LBf4CJdYz1/wgJsqLeltJyr4Z3lu2J
	 B3o8dr7RD108xuuC/gmxHUNgAhMoO7b0AjUIcSWZfjlqLWZ2cuv8WYhOur369d636Zo4e
	 lutMcpRif+/JEMri4yMlcKNTQIlnFac0WeCxKdrvON316rZHRgCcF1XSxJiRxtWBMjdv2
	 3X1n8rgefbbnhh2hYt2+l3jE0VO0a0uYA5MMi88EpoA7lAKry+WqrG4/1g+Bi3u9osDWH
	 dMlVxo1MheF95WItCQfqr9OOedm2c2uJEOTQcmJDzPUPakscPXIhz2MJMW4xB55MefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ct+Pi94o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJEsOMRJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E120606A333
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E120606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ct+Pi94o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJEsOMRJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9C8vd2794461
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 09:38:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RSZDhO61odEsmCGVk8Wfe4
	1ERHgO/R/FsFJBJ8vqnpg=; b=Ct+Pi94ogd1eCRqPXcwDEpeWLcPLVUgMupDASS
	0YbSHim4pZgrk1g7k5WdSe1omvBOPBz2fxT+/9ZkAbHZN1Q20WakXLCvU5+vsMEq
	5nY8JudO1T9eXHf5OkxMNIhcrJfoEJYu/gOLOuKylkh5Jg2SKwDLzukxQVOTsbx8
	HMSM5twKNXgjWUC6YbJ0QK6kzTTx27MClFjbjIXJaUT/YwCnfDug9gK5bn7kRllV
	6selrICcG0UUn/lmUu+2D+quS3fikEJpKcvBX/NI+tXj1h5zDJDzemFc6goHLRjj
	sgmzeFwb518DeziYWla6Er64AEFSUf6EyZ7//xf3CZoIlS4Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6jcb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 09:38:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so77398085a.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 01:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932299; x=1798537099; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RSZDhO61odEsmCGVk8Wfe41ERHgO/R/FsFJBJ8vqnpg=;
        b=gJEsOMRJFG3+kHHlfgU5jlMtHBCGuDreXNpeT3U26AwojJ+582igbi5CiISZf7Ik1X
         LoZ7dHHCTJaIzbi3hb5cTRGdOrMWthQYeCCmFtkrySJsMRLdgEyMoUu88HWXXT9RyrFX
         StopzXJtlVwp1qJH2RFA1Ym/k5qJy9aOQrA59C/hcOSGOhFm4iB8tW5iwQjLrAswAUJ/
         r/CtG4+aSVvak/l8kXXx5H4bW/PSZf8joYhEEFgPlcz5Ekdi0Bx7rvJgM9IHHAQ4kPxO
         QQT1or0VFBQajRP/VBS/mUfHnQCm1Iq7N6pGe1ZZFueCVbf0E81TcmuhHTsLNAiaApO7
         ke4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932299; x=1798537099;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RSZDhO61odEsmCGVk8Wfe41ERHgO/R/FsFJBJ8vqnpg=;
        b=wDLNayEckZWESs4G73g2VKLRM2dmV95DWiSjQdHGexM7jR7f9qXkzemLgVDjc721BJ
         5PkBp6rR4etxh7NxXlUYqFZzzYIKDZrxRbKXuK2Rqwc3kAWp4Ez6lEeCQwh3ijFKT+6f
         KeUNw9P8JSgJXbdwXUJw5+K+XJSYbI7pNaoR338reG03I5h+gfunJyjxMaSpy1hCzsgt
         tOgVZTqDKNdYffoIG+AZkA6hH+6MFWFtZClqTijOkBWbLxwf6dmZnvRvNZ71HzkSNi/6
         oPIkGEq4eIZRyPK1Ve8e+8DzlZzHZobwa2GgVxPmv08ipPedy4Y28oTRP4OnXqJnJn+7
         ad7w==
X-Forwarded-Encrypted: i=1; AL+hErFDujx4SFrjhsUwIyxWvcZVzPaDcJ8Kg8b/z2Jt8cFHNaAFbVRdUuF6O6ud7DYQU+brCi7vNT0e65CkKjDaLwH9@vger.kernel.org
X-Gm-Message-State: AB4q+uEWPcebh9sJpreH5oddD4jpWdTYCBbrGBuzRa4/64UrN07q9PrQ
	4TQ/C0lwHwXITKvw+ZHTUwEONyoimbN3v6jc3FAwbbKsOOczAjqgFpOyxiHXaZqbids4MUMMFNm
	rwbbXNB+syl30z4uUKvuUgIKMzIIQxdbtxUGjgd4ZQqsFpeSrwnl51bjyYxQcq9ad455Nb16A
X-Gm-Gg: AZFdTZcb1ne2DEX0VKWzxcv5XpcSU7Bslnc9QPLtLwEJg+73mzonGkev1ycHzqZ3UZo
	0XlSNJ8MsIrWsNTeRaOGBVSTHV2Tuk+GddCUhcNsFy060n2uzOZXzbtxfU9EdQUfmE5Rh5Fcvh1
	MwrE0De5p12Nfk+cUv3j0DQY4uPUJjz8WwigANdIBIUEg5WiYB+NTWoCX3SiZCSliT1cfUCgNm+
	y6pN9oGuL08mOnnNBRYi4/SMRACHXInoBRIF4/cOR0WmqGUW3QTOc3a0hUF+NiP3menjHKb/M2r
	QG5EaLeYyUb6yb++LQ+EhEBm3UlxvNwMqpzrZKEyCd5dM8pHkyEFd2GLRWVj1wKdKSC6ryvViay
	inYpTfhupbPhegDTBkd8q/jGTon8qWuOCBgkKwHOTy1U1radtb+3Qbe8/tKULSguRuwlRaudhmG
	eKBU2ZyQDiIZXJHmDMbFfHaVnmpI5dMRxgSG0V2ykyd+DmXbxLhJ0KUdR4IpHIGdXsRZXL8njGp
	rFUSYTRdekeAg==
X-Received: by 2002:a05:620a:aa01:b0:94c:8549:9a23 with SMTP id af79cd13be357-9562bb2d939mr193228585a.43.1797932299020;
        Tue, 22 Dec 2026 01:38:19 -0800 (PST)
X-Received: by 2002:a05:620a:aa01:b0:94c:8549:9a23 with SMTP id af79cd13be357-9562bb2d939mr193223385a.43.1797932298502;
        Tue, 22 Dec 2026 01:38:18 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH 0/3] Fix modem teardown races in qcom_smd and qcom_bam_dmux
Date: Tue, 22 Dec 2026 10:38:15 +0100
Message-Id: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPnfBBFTsVUofNnHUFYwlabUg3
 t3UPn4w8++UEBWJ7sVOEasmXUKGuRXkRwkDWLtssqWtjbWGt00C9/rliHlZweKcsHFN1ULgq76
 jfH1F5MmVfTz/Th83wb9/LTqOE+PUjZB4AAAA
X-Change-ID: 20261221-wwan-fix-remove-abba-1b759eaec5fd
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>, Hongyan Xu <getshell@seu.edu.cn>,
        stable@vger.kernel.org, Zehao Gao <gaozehao@iie.ac.cn>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a450c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=D9MWrs6U1FaRTx3dt3EA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX59UGqMOzeZPD
 FDW5LlUryMCWzOhVL0WUC5PzWy/qMK4uCwpvVVsC06sfkegdOB3irX5bf52Q0g48aXVT1N/OK9u
 htcj6a5fcGzClxh5dozD+8Gkvp5IP2g=
X-Proofpoint-ORIG-GUID: Kkm8yYJ7hF398SRabQwHuiGZzOAyCDzy
X-Proofpoint-GUID: Kkm8yYJ7hF398SRabQwHuiGZzOAyCDzy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX5GO9AISMTEdp
 SIWJyQxPtAFfNT0PZVkFXgeSBIIoVODUR8WaPOSX3Y9wPVtYukTnQcoTOoWl6nx7XMnpdKIId5B
 0ZbxR3bNZGidweI5DxZAL3kBviYqEzUyaOi2F2mz09EjSR5MlD1h4jG4RdVcRCGURDDLkQDfVUb
 Zb8RYWlU7jLyLCqhjL99tQw62eEyZzLqUGMMGXfFMv/jT0pCQWsQarYzQUmvWFQJpOkJTbR5KnX
 w1ZmeHXk3IHZEeUP7SE4RRrye+iGAATt3bUdNt2hKPlR+Iz39Y4BoA7kgeGGs78YhpEirH/QMCT
 QOUZScXuzeqc7RofDDxqrYdEgxCtpQRtzTHLFxECZJkCUmXShlIWePpalPdLuqjq9D8SskKWhvi
 2FMVoYxj25PIbV8nk1SWHS4jISquiGTMNHLd2m8F/8sUSZ574+izUI4a8VYAuIz6l5kfoatjpua
 x9eMsZLLi1sCrbxTeQw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220022

This series fixes teardown races in the Qualcomm modem transports,
reported by Sashiko.

Patch 1 fixes a deadlock on SMD edge removal. qcom_smd_unregister_edge()
disables the edge interrupt before removing the rpmsg devices, so a
sender blocked in __qcom_smd_send() waiting for tx fifo space is never
woken up, e.g. after a modem crash with a full fifo. Since the wwan core
holds the port ops_lock across the blocking send, the remove callback of
rpmsg_wwan_ctrl then waits forever for that lock. Close the channels and
wake up the blocked senders before removing the devices, as GLINK does
with abort_tx.

Patches 2 and 3 fix an RX DMA use-after-free in qcom_bam_dmux on modem
power collapse, where the RX callback can run concurrently with the RX
channel teardown in bam_dmux_power_off():
- Patch 2 implements device_synchronize in bam_dma, so that
  dmaengine_terminate_sync() actually waits for a running callback. It
  is Hongyan Xu's patch, picked from their v6 series [1] with my review.
- Patch 3 prevents the bam_dmux RX callback from resubmitting its
  buffer once power off started, which would otherwise restart the DMA
  on a channel being released, into buffers being freed.

Patch 1 is independent from the others, patch 3 depends on patch 2.

[1] https://lore.kernel.org/all/179474327647.103840.9539614513141118915@seu.edu.cn/

Link: https://sashiko.dev/#/bug/linux-cc872231-49bc-4885-b7bd-483aced6e1f7
Link: https://sashiko.dev/#/bug/linux-bd9eaac2-26d2-48cd-b7ed-0c2144d48e33

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Hongyan Xu (1):
      dmaengine: qcom: bam_dma: synchronize outstanding callbacks

Loic Poulain (2):
      rpmsg: qcom_smd: Abort blocked senders on edge removal
      net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off

 drivers/dma/qcom/bam_dma.c       |  6 ++++++
 drivers/net/wwan/qcom_bam_dmux.c | 32 ++++++++++++++++++++++++++------
 drivers/rpmsg/qcom_smd.c         | 14 ++++++++++++++
 3 files changed, 46 insertions(+), 6 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261221-wwan-fix-remove-abba-1b759eaec5fd

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

