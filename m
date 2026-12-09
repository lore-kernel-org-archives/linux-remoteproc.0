Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797950;
	b=qPDdRG7i2I8CqPwG3wmSUi/89y1TkbQR1rGeZwlOspd06erYkPiXwRr6YUo7Y8sDP6t3
	 862of3IC8FIl9wBdUc+HfSF+PkagDpi7IFSV72r1zJuhA4skD54c4KT1TwZ5oZryBPpGd
	 ntZ0KOAIq8PuYXtnFCswSNL3gJuxJ2MWFPH34ka1XZXOnVGw1pfqka36T+mef+D273DBE
	 o0tExLs4EoSIWzpGq7v3egjy+slR202DNR5sm4rtUeqwR8kWrSgpQQ3ilG7B6CtnKg4GH
	 RFepjNz9AdC2N3GiO6QNb97LEsqZWHJlv64lfr+b5RJKU4D2bDwNO+UpwVgzYZ2mKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4TsGuIiDjPSHIvWEtZ+65pM+Xpj0/Cy6l7xQlGBYtjE=;
	b=TQLdiaohBEjQRGhJZXyDJKoDNPbOQWOv7GLr4M9b/NKGRrJOY5fPE6ii9lr0P0nopS2J
	 nzyMewVGTvEtfyWtddcwK93sVjvI8FlHcT/hUgf9hUVLkEQtEuhGcGTv1kDdnx4xnVRn0
	 hm+FN/0XQ0G88KjbRuEhVyEYM3TdlKZ7vEHOlzOzhe18btqXJWje1L9Lsp6fhrE6FaiQa
	 vltop8wkPLq6DQGcagVkF3MYlsJpqHAM+prU/OPmFXQIxF1LHzSyDvBcXKp8PxaTZxfAr
	 4Nu/ToyDZPLNdX3z5/54rWWX/YnUdD56WYlhgtkN+dKRw3f1M14fBSdLC7HgSocdovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfWjaYly;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eQv+qdyt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A23606A330
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 06:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A23606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfWjaYly;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eQv+qdyt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94vq16495131
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 06:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4TsGuIiDjPSHIvWEtZ+65p
	M+Xpj0/Cy6l7xQlGBYtjE=; b=GfWjaYlypzpdRI9I716YO+FWYS0a0ndHKKipJC
	Grur/Ndn1pazwldKDLgUKRVIQw/koNjiAtdqX/xNC0vKH2928dyCV5BPrH8q8FQj
	adEq5b4eoR6oZu9FOUE6UDee+nPIwgeBnUAhctfl8lWOw2QTVVwaSYOiEo8/BN73
	NDqiqsnfvzIJicBw85K5oLL16zE3rEy88cCJlV1mxbIONNzt8VVLuoCYK+2NJEaX
	mm39+G8gsd832hhzYSzfPsRe99sLgbXS7macYhQLMPERH5m8CDVyqK5Wez8+SC3B
	ADF26r0NSGp44XGBRS6KJ+HR2+diEUNJ7taKPk2raUqdpVyA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j3teb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 06:32:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so800810a91.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 22:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796797947; x=1797402747; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4TsGuIiDjPSHIvWEtZ+65pM+Xpj0/Cy6l7xQlGBYtjE=;
        b=eQv+qdytgRZex/RL4y5L+AyH6bQ9qcmjVXyac+8GTE2NGAwbaZn54k2cG3pWWmFdpp
         RzhENzfrVDqfjSyN3pTJ4uNDKK2xQEqkBNwEJLIURS0NamVL19AJTAfzUlWUgJQK9y5N
         5XvLY9zgud6GUd+5qhkyrdTfm9ItsooaBX/zGUFxNEonAasouuHnE1vfoscv5OWG29Ki
         tFyzMHsTzior/7ScmXi7j+ocAfpaQkkZMGSYkeFqveaB5qxcIhcY37wGogNTHqSaVj72
         OmCMDopj+4aPJdWZ26kMNwNmw2OsMnYYmVSUI0wo9wOqvgJl4VWoHjaFipm8XDCpRnk8
         L4Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797947; x=1797402747;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4TsGuIiDjPSHIvWEtZ+65pM+Xpj0/Cy6l7xQlGBYtjE=;
        b=bshBkOvtxpt/R7Q8OsZ8FVItj59oqr6EHdWTNCPOEKsrz6mtFFZspapgPj9+R71SyD
         p67YncqMIZn3iwID/RU8DrMrwiVrVvuo3xyOJoie+j18af0Z0ZYZsMI7DEx34WPyJQ6h
         VCl1mfo/KJWwJs+ZEnLDz7QEqfjOUZmVXtooVYcMzPQJtLhJLekxJBBCN51NtwfbBRfM
         PfukCVxsnQvjzGL4tp1xUOqc9D1Q6ullAsGKnIL3ZYPpuwTr5s6O1tw5qXK3noHqBBuW
         gllIFncowIcef9QxD97syOKQw91w/9Xbg5nRKbOb+0QEl6nCLNLYpHTg+eCw8EQauUpE
         lD1g==
X-Forwarded-Encrypted: i=1; AL+hErET44WucDXfPu9/ph6qVUTI3tHl13PK9dsQOYjCZ+TnPaGRzJ2YyxaHcY81962aru6kb+4H6+sDieLTTd2I7scA@vger.kernel.org
X-Gm-Message-State: AB4q+uGk/K0Jlg0A3J1TTH47x6/2/x2P1GxuC7kB6ZIhMjsg5NeRVKE6
	wzM5ZZ2P9BKS4V0dWPXst7XxpJGhjjllj/tNra11fOY4sEpoJkhkMpLAmefJLY07nr48CMeJxal
	InLfMjDKd9nMF+3vCvYYkVIHgSn0oNqQLyDiW5/LTBA+n2N0e7UMat2Wj8P4QkIqGpIbxjYfd
X-Gm-Gg: AZFdTZdCasIVPNq4uf11g74VlOX67gFa0esxVonUWBs9eXm5N34TLdMKadp4hDhgEDh
	cHvOLXIqA20msmeWa3RUqCM/lYmFDvfbadCajw+vAwreQH4kqNRFD0xtDctHS/jzjt3UfFn/i+d
	c/g8oqkpqZ+X6cmK49g9E2r0Cyq7oruaFDApfHghXDXE49y9Jq4TUxbrumlT1udCgNVS0/7wWVg
	P5hqaj5U5EoLnEECms/p0rc9/smf7Tnj6gysdwc3TCRjOU6LH7tpa2ldwsbPu0ssrHkKBojhOaX
	AkT7Vzim7KZsTUG7v8Iab1EtdXIQO6k4ZRGvylCkm2euUKGLIRvp84puIHis669yTI0wZyxwJEO
	6basQN5fiaD5gyUPUPL6IjG+cv/GlnMlmf/OeFKhtBUCkn7q6clj4HEky7T7Ucgvf0sejXTXyiX
	GkhnCpGuKE
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b86f5037f8mr2045084a91.60.1796797947099;
        Tue, 08 Dec 2026 22:32:27 -0800 (PST)
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b86f5037f8mr2045053a91.60.1796797946551;
        Tue, 08 Dec 2026 22:32:26 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm627431a91.13.2026.12.08.22.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:32:26 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:02:17 +0530
Subject: [PATCH] rpmsg: glink: Hold back requested intents until the
 endpoint can receive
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
Message-Id: <20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPD1GGsC/x3MQQqEMAwAwK9IzhvQoBb3K8seqsYa1CiNiCD+3
 eJxLnOBcRQ2+GYXRD7EZNWE4pNBN3oNjNInA+VUF5Q7jNtiAcMsOuG4zj22vptQdGfdDV3jiH1
 FRKWDdGyRBznf//e/7wfWN7efbwAAAA==
X-Change-ID: 20261207-rpmsg-glink-hold-back-intents-7972ea522247
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        chris.lew@oss.qualcomm.com, stable@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797943; l=8482;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=m/29T2dJe9mMDJ0u4clXFIKdF5n00aVJ7/kIDF5ZqTw=;
 b=2aYTqHS2VW8rwguYkqw2yeKe/npEtvMRKDaDjgHZHb6/a3l60D9b5UUXmzM2qwWLTAZpPlSr0
 lRUAxWeRlYJDOaqJgZC52lBNiNHlqB7UxjgTc6WAuyW++CA2fJ4C7br
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-ORIG-GUID: wJc3dypJmzcLivDI0pLESQnE2QYSZ65Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfXx53gbuWsfFni
 Sc8Kn/RTkaAFe6coBN1z60E26gYUGmh1UHXJ2eT+1NTnykfhlyf3p/rMpC+LIm/qau6EXxRbHwW
 Rf/aTOrhhJYCEfAAy8jafAnq1/D8xFsbwTIjvoGOjicyYdvn+pqEWBpqoJUR/uLrnHoQqV//IB3
 FTelFtoTV6UNhFYvUFXI6I+dTnikM5pbAK9A5/UxuVBWcwMgqVNd0l6+lcG7sGKcCHiHkkX8Kdg
 8v8VnE0BnEpydR65Gs6BAomOZxLJFjJvja7goxkCxsZ961TRAWSPiApEoILRmoKrqW1/z/zUJOO
 WXYMqXpuSHU+svWCWDsr4i45C6YE7yfod0BFJYe2u8cD6EyPp3LbDnUOicBjN7lw7oQ5eASFcgn
 RzG64suS3uZqxot64bBgPg0NbfBUfJe3eOfuOsCSpkEM2baTW1A6tjW95RaecgU/JG6XPQcGeN/
 ly4xOiicNSh7sxR8MWg==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b18f5fb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=d-bJtCwFpMt7fVYlhKMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: wJc3dypJmzcLivDI0pLESQnE2QYSZ65Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfXxr818VohCkyf
 K0WGpqKKTCTLcTnXkPlTtck0Vh8x6ylo5YSrwYW5qBywAUNget4W5t46uOJP35mddFXktQfLujg
 9RmZ7tpWGkywWKjx+gU52lvtIMI7fvY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090022

On X1E80100 the USB Type-C ports are sometimes missing after a warm
reboot. GLINK drops the QRTR HELLO packet from the ADSP before the
IPCRTR receive callback is set, so the QRTR handshake never completes
and no ADSP services are registered. Without them, pmic_glink never
learns that the ADSP charger firmware (msm/adsp/charger_pd) is up, and
never initializes the Type-C ports.

When the remote opens a channel first, qcom_glink_create_ept() sets the
receive callback only after the channel is fully open. Before that, the
remote can ask for an intent (a receive buffer), get one at once, and
send data. qcom_glink_rx_data() then drops the data but still tells the
remote it was received, so it is never resent.

Trace of a failing boot. The packet is marked received 36 us after it
arrives, and qcom_smd_qrtr_probe() runs 0.3 ms later:

  15.141864: qcom_glink_cmd_tx_data: rx remote: lpass
      channel: IPCRTR[4/2] iid: 1 chunk_size: 52 left_size: 0 cont: 0
  15.141900: qcom_glink_cmd_rx_done: tx remote: lpass
      channel: IPCRTR[4/2] iid: 1 reuse: 0

To fix this, keep granting intent requests, but send the intents to
the remote only once the endpoint can receive. For the endpoint that
the rpmsg core creates for a driver, that is after the driver's probe()
returns. For any other endpoint, it is as soon as its callback is set.
Hold the intents back again when the endpoint is destroyed.

Add a mutex, ready_lock, so that a new intent request cannot race with
sending the held intents.

Fixes: 27b9c5b66b23 ("rpmsg: glink: Request for intents when unavailable")
Cc: stable@vger.kernel.org
Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/rpmsg/qcom_glink_native.c | 80 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 79 insertions(+), 1 deletion(-)

diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
index f848ab46161d170ac82d906782ff473d3e63f490..2c9faf4cd0f039789696076077aeaf328bc1e2f1 100644
--- a/drivers/rpmsg/qcom_glink_native.c
+++ b/drivers/rpmsg/qcom_glink_native.c
@@ -69,6 +69,7 @@ struct glink_defer_cmd {
  * @size: size of the original intent (do not modify)
  * @reuse: To mark if the intent can be reused after first use
  * @in_use: To mark if intent is already in use for the channel
+ * @advertised: To mark if intent has been advertised to the remote
  * @offset: next write offset (initially 0)
  * @node:	list node
  */
@@ -78,6 +79,7 @@ struct glink_core_rx_intent {
 	size_t size;
 	bool reuse;
 	bool in_use;
+	bool advertised;
 	u32 offset;
 
 	struct list_head node;
@@ -159,6 +161,8 @@ enum {
  * @intent_req_result: Result of intent request
  * @intent_received: flag indicating that an intent has been received
  * @intent_req_wq: wait queue for intent_req signalling
+ * @ready_lock:	serialises @channel_ready and advertising held back intents
+ * @channel_ready: the endpoint can receive, so intents may be advertised
  */
 struct glink_channel {
 	struct rpmsg_endpoint ept;
@@ -191,6 +195,9 @@ struct glink_channel {
 	int intent_req_result;
 	bool intent_received;
 	wait_queue_head_t intent_req_wq;
+
+	struct mutex ready_lock;
+	bool channel_ready;
 };
 
 #define to_glink_channel(_ept) container_of(_ept, struct glink_channel, ept)
@@ -235,6 +242,7 @@ static struct glink_channel *qcom_glink_alloc_channel(struct qcom_glink *glink,
 	spin_lock_init(&channel->recv_lock);
 	spin_lock_init(&channel->intent_lock);
 	mutex_init(&channel->intent_req_lock);
+	mutex_init(&channel->ready_lock);
 
 	channel->glink = glink;
 	channel->name = kstrdup(name, GFP_KERNEL);
@@ -728,6 +736,21 @@ static int qcom_glink_advertise_intent(struct qcom_glink *glink,
 		__le32 liid;
 	} __packed;
 	struct command cmd;
+	unsigned long flags;
+
+	/*
+	 * Mark the intent before sending it: once the remote has it, the remote
+	 * can use it and it can be freed. With wait set, qcom_glink_tx() only
+	 * fails after abort_tx is set, when the transport is going away and the
+	 * intent will never be used.
+	 */
+	spin_lock_irqsave(&channel->intent_lock, flags);
+	if (intent->advertised) {
+		spin_unlock_irqrestore(&channel->intent_lock, flags);
+		return 0;
+	}
+	intent->advertised = true;
+	spin_unlock_irqrestore(&channel->intent_lock, flags);
 
 	cmd.id = cpu_to_le16(GLINK_CMD_INTENT);
 	cmd.lcid = cpu_to_le16(channel->lcid);
@@ -827,6 +850,29 @@ static void qcom_glink_handle_rx_done(struct qcom_glink *glink,
 	}
 }
 
+/* The endpoint can receive, so advertise the intents held back so far */
+static void qcom_glink_channel_ready(struct qcom_glink *glink,
+				     struct glink_channel *channel)
+{
+	struct glink_core_rx_intent *intent;
+	unsigned long flags;
+	int iid;
+
+	mutex_lock(&channel->ready_lock);
+	channel->channel_ready = true;
+
+	spin_lock_irqsave(&channel->intent_lock, flags);
+	idr_for_each_entry(&channel->liids, intent, iid) {
+		if (!intent->reuse && !intent->advertised) {
+			spin_unlock_irqrestore(&channel->intent_lock, flags);
+			qcom_glink_advertise_intent(glink, channel, intent);
+			spin_lock_irqsave(&channel->intent_lock, flags);
+		}
+	}
+	spin_unlock_irqrestore(&channel->intent_lock, flags);
+	mutex_unlock(&channel->ready_lock);
+}
+
 /**
  * qcom_glink_handle_intent_req() - Receive a request for rx_intent
  *					    from remote side
@@ -857,9 +903,18 @@ static void qcom_glink_handle_intent_req(struct qcom_glink *glink,
 		return;
 	}
 
+	/*
+	 * Data sent before the endpoint can receive would be acked and
+	 * dropped, so until then grant the request but hold the intent back.
+	 * ready_lock keeps qcom_glink_channel_ready() from advertising the new
+	 * intent, which the remote could then consume and free, while it is
+	 * still used here.
+	 */
+	mutex_lock(&channel->ready_lock);
 	intent = qcom_glink_alloc_intent(glink, channel, size, false);
-	if (intent)
+	if (intent && channel->channel_ready)
 		qcom_glink_advertise_intent(glink, channel, intent);
+	mutex_unlock(&channel->ready_lock);
 
 	qcom_glink_send_intent_req_ack(glink, channel, !!intent);
 }
@@ -1323,6 +1378,7 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 									chinfo)
 {
 	struct glink_channel *parent = to_glink_channel(rpdev->ept);
+	const struct rpmsg_driver *rpdrv = NULL;
 	struct glink_channel *channel;
 	struct qcom_glink *glink = parent->glink;
 	struct rpmsg_endpoint *ept;
@@ -1354,6 +1410,16 @@ static struct rpmsg_endpoint *qcom_glink_create_ept(struct rpmsg_device *rpdev,
 	ept->priv = priv;
 	ept->ops = &glink_endpoint_ops;
 
+	/*
+	 * rpmsg_dev_probe() calls announce_create() after the driver's probe(),
+	 * but only for the endpoint it creates for a driver with a callback.
+	 * Any other endpoint can receive now.
+	 */
+	if (rpdev->dev.driver)
+		rpdrv = to_rpmsg_driver(rpdev->dev.driver);
+	if (parent != channel || !rpdrv || !rpdrv->callback)
+		qcom_glink_channel_ready(glink, channel);
+
 	return ept;
 }
 
@@ -1373,6 +1439,9 @@ static int qcom_glink_announce_create(struct rpmsg_device *rpdev)
 	if (glink->intentless || !completion_done(&channel->open_ack))
 		return 0;
 
+	/* The driver's probe() has returned, so its callback can take data */
+	qcom_glink_channel_ready(glink, channel);
+
 	prop = of_find_property(np, "qcom,intents", NULL);
 	if (prop) {
 		val = prop->value;
@@ -1414,9 +1483,18 @@ static void qcom_glink_destroy_ept(struct rpmsg_endpoint *ept)
 	struct qcom_glink *glink = channel->glink;
 	unsigned long flags;
 
+	/*
+	 * Hold intents back again, in case the channel is opened again. Do it
+	 * before clearing the callback, so that no new intent is offered to an
+	 * endpoint that can no longer receive.
+	 */
+	mutex_lock(&channel->ready_lock);
+	channel->channel_ready = false;
+
 	spin_lock_irqsave(&channel->recv_lock, flags);
 	channel->ept.cb = NULL;
 	spin_unlock_irqrestore(&channel->recv_lock, flags);
+	mutex_unlock(&channel->ready_lock);
 
 	qcom_glink_send_close_req(glink, channel);
 }

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-rpmsg-glink-hold-back-intents-7972ea522247

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

