Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104849;
	b=fd0H+aVDgzM8jWcp3QEp5yca/d1kOlMt2ykkaqYN797kxbkL/f53/0w5j1Hh0E3VfV9M
	 KhNl6a0JkSiv9+78sRqAbhsU4r8bCz/9keMGphzyWLg0H29+i/LGz3Qwt5OcjVR5DvGj2
	 xbUZ5BPomk2s5Cn7p7dk8bgvXTdDlRKwRbd35KEQrwjYGdhvVeHfluWeowwJPzmS5RpQO
	 Z3eCTqW44sia+HFcHpwGHOx6VRc9PcskMWA+qzGPaXWv6cDpTl3ccyBX5ISDNVXfCMf09
	 J6MyXejiUiAzWp6hoytzIV/tAQ/H1BdmfTNYluYA7cy9AMXjFJVG3HTw5j1eYzDHwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0Di3vnzPIcRuTIanBTW5P417OWyqL1tRCD5c4GlCVwY=;
	b=0ruHNWHTqLsLLkuUYGPZPnGZMIFlo4NIuKl91y9z/Kkxbf6F+denvOF/rT5GhLiaNHZJ
	 t1b2QhsWk7vceGGzAAxsZSEisFCbF3sY49XQjmvnU1OfE4Ro4MeNhrFlDmMBvrxsX3HaO
	 FlcmlnTpZHz2xThiz33UVmm8fp4tGP32fFabcMC5kNlvG7CGH8+LNSIRr02CjRh5CL87I
	 ooudz59SV+ltRatjRRdqqpHB6qUylJ9p2PFYu0cXZyD6Xj2bVj3hMfOl83z39K99MQpkW
	 G/Sdz7TKrqjLDWkYYakw53Ly/9Qxwbzhl1zXr7vqJOOorCCbYUJUW7T3V1/EgCMG/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FH6flTy7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAIxAc0P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D46B606A32D
	for <linux-remoteproc@vger.kernel.org>; Tue,  1 Dec 2026 06:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D46B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FH6flTy7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAIxAc0P
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KoL0305515
	for <linux-remoteproc@vger.kernel.org>; Tue, 1 Dec 2026 06:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0Di3vnzPIcRuTIanBTW5P417OWyqL1tRCD5
	c4GlCVwY=; b=FH6flTy7dOThbMQ5iuV1hT3mS57akuYI3DCvEEehFZKKqzm7GtY
	wT19ZIgzHLjuBFlHJc48cdB8n8DadCDRsnxJMfZOIGkvSM6f/2e9hyFts8Tbgw93
	N/xS/1XaLKxDtDPac4RZS9TmBlIpIeBSxaUxfTAV1pc0Jq5gRJPlIDa4kxhv9TOy
	id8ODN18TqRPvX4My9mwMdKx9vDlPa0wist2IYLFuvm6L4I+EyjsjCUb8SeUaQIW
	UWAAYu9AA5IAYYVS0zEK0LJyI7gg8zR0BbaHQwDRWxvyjacVmy82DYhnSf75vPuN
	BUk4dxv9N/H5+5XFapF0xw0VKfZprJMmfIw==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbhnm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 06:00:48 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8633b750a18so3258461a34.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 22:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104847; x=1796709647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Di3vnzPIcRuTIanBTW5P417OWyqL1tRCD5c4GlCVwY=;
        b=KAIxAc0PItjg3ZkaktTlnote59ENxExEhslt7o9FsfGR4MTyJ2Aw36EYZsRW1+ePny
         i05cyx8xK2wsmR5gB0o7xARRpjM9tCuOvtDxpu40BQCExFETbRy7O/CAbJbkgrb8De/9
         D3tLEWXSXyMSb1IabUdg3BLiXKMmWacQ9B3UFxkz837jsYaqeIikdYW5A2EnLO+N0Wl1
         o2ehRnrpRJ71FnNF9NlWFWV3I6ODzU+N0bM+xgi83a59GiQvbMNayKLYnlzhiKxbsBSh
         /aDMmukksUSxTDzYMEJLi2W4X7TVkB5dyHu2nzT3K1P1O4CsVqh82Qh0nGXCMI/eBmj9
         RuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104847; x=1796709647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Di3vnzPIcRuTIanBTW5P417OWyqL1tRCD5c4GlCVwY=;
        b=XCMUMNJjybqmddFQCWb0SWYrQauz0ygVl9XvABepz6PM+OwtEonYkZpkrhk0hbGeQk
         t51yRghS6ocTgLMO+r7fm3NP1w1o5ddH5VT7hY/L6joI7HjBvLe0eiCbRx75GsIRQRw2
         XqiWrKuGcPqL95jeRM5Nb8oVao/OhbK3By2fdS9TioUiYvdXal2LJqLKB9j+2qhVgp3H
         EO+12LKJ+q2u3p3R5xzwbIhIsyy6ZIu5ngiXfhqoLTssXJvHXA6QDi66xBjJ//vv/RKT
         9sH5N5AWSwW1XeVczpJSFjh/ZY8tcDOPOUpx4AjiZlvSGf4Tm62Dg8L0y4d6qSBQMeZZ
         SdkQ==
X-Forwarded-Encrypted: i=1; AL+hErEDj/PxhH+MsfpG3sKKXHcehv707qSlOMQGaGORiGVEUhKysnbGG3wlIN0ywjdlpErFpM/fOokN8ljwUegnmalr@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mm0PeA3h7whlLbHzUM6iqtV6iAd3MNsGn///6B9XqwSLbmJO5
	gk51C9s48SeKwf7cU7f35UBaPaLiplQD/Vv+b8TwIz8mIQyH+6+8kizdnPzY9HuG2dXT3ueKQej
	u6TmhBvMFVi9s5jHKIjOcvxV2BszX7vldOVsdd+k8THQX7KvvrM+bK0FwhLdbG4XRt3XI7ju/
X-Gm-Gg: AZFdTZcoOLXEavqs03WbgyX15oVftTBwf7aBLb4zML38+aqQYJmt9xJjBXyEFSLDpze
	DvLuUUjY4zahLPMOwaQ02THKjHpvMCGnxJpHkdCUZ0n7ygYNptxkzyV8RWSWbF9hgEbqyxMcuJv
	e4hE8sUd0bCKvMADjuamTTO5ghBff/mBFs/Tsla0P531ZSYJtWn5+JqAyQ8F5+fSfme4OSJqlIm
	e++rssl6qI8xUfEAGGC6uj2wP/fmwGhQGYBvSMgm/XAmKvTubDEDSueHgr+9GF12gNL0b0+R9mn
	TqfAeFoU/bKHooN2W4AlFwr82yrRKl6bfhEocooemKm2JW5VaK8E02W/Ig5MTpP0FvHigeAyuAR
	eiGJPpswiqk1NgnfN2kbOU7VZGOBNxguLRxsqVdSf8MeavkQXYxTIiHIHGOueQIn5aq283BO4F3
	3eabxXHEGq7ujGp85Y3wkB9u/sbK0dEaTiU+cAIQ==
X-Received: by 2002:a05:6830:2e13:b0:822:95ff:43f3 with SMTP id 46e09a7af769-863157b02famr46017832a34.24.1796104846650;
        Mon, 30 Nov 2026 22:00:46 -0800 (PST)
X-Received: by 2002:a05:6830:2e13:b0:822:95ff:43f3 with SMTP id 46e09a7af769-863157b02famr46017786a34.24.1796104846071;
        Mon, 30 Nov 2026 22:00:46 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6d9asm26783079a34.17.2026.11.30.22.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:45 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: srini@kernel.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_mss: Return an error when mapping an MPSS segment fails
Date: Mon, 30 Nov 2026 22:00:41 -0800
Message-Id: <20261201060041.1519883-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e6290 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=2F5eBJr1lg-XPoOZaJsA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX90fHTUDcW5J3
 5Vf4JpReqhyA5/XM5eXBEzggAZQcAS7PKnRBStbSMN21ZIlGTwpXqC3CFXCY+6KGPyshv0nmy6c
 4pnzeQx7tzwnqrl1mtLXt3QilOqEcLU=
X-Proofpoint-GUID: S2f0dFqPl68tdh8wrZkqR9aREqG0Ieth
X-Proofpoint-ORIG-GUID: S2f0dFqPl68tdh8wrZkqR9aREqG0Ieth
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX1dsZD0TSFiGh
 fEVC2yN+2qxfZEEfs6QiXp/G6fMmzHOLuJo0RHhCbCvzmOvW2g5Ke9QY8v2NuOUi/8Tf0IlXcM0
 2rnTtL0kNBll2eB3XZZLmhYmdDWQp6ppvZRqaVvVEiQXwd1wRREHO5GW+0vfdYMss+NCM9h6wTB
 4FVWH+2dfIU8ZJCWMCf7hEE6ZjMRvmOLOLiwc/4EhMabjobRKMtSiim/pTrYhcCSWQ1rRd9Bkkh
 7wvi5kthKwsfn3LCwbtPyP5qm+QCqSU5XRIfDKzFKPoOnWYrdQErZimdyVR0EhDHdsZNlESyu8D
 Nc8t78p497YGzqQy5gMW0XsY8UsEceKwdftUJE7Kt6JBeV8CfLnS4QMEtJ5JwDpe67AA2ngxc11
 SyehoJvejXf5L4EYyKbDCvEFSfDuHR6SNayJof6c4svScePXs3HI33s9H/lEgxG9xXhmjKh6KzI
 Zxw2y0IoIeZ/ZDaj2vQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

If memremap() fails in q6v5_mpss_load(), the error path jumps to
release_firmware without setting ret. At that point ret still holds 0
from the earlier memory ownership transfer, or a non-negative status
read back from the previous segment, and the function returns
"ret < 0 ? ret : 0", which is 0.

The caller then treats the load as successful and waits for the modem to
start, which can't happen because the image was never authenticated, and
fails only after the start timeout.

Return -ENOMEM so the failure is reported right away.

Fixes: 051fb70fd4ea ("remoteproc: qcom: Driver for the self-authenticating Hexagon v5")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_mss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index dd052a62b858..f6cd6cb688c6 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -1539,6 +1539,7 @@ static int q6v5_mpss_load(struct q6v5 *qproc)
 			dev_err(qproc->dev,
 				"unable to map memory region: %pa+%zx-%x\n",
 				&qproc->mpss_phys, offset, phdr->p_memsz);
+			ret = -ENOMEM;
 			goto release_firmware;
 		}
 
-- 
2.34.1

