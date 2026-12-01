Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108555;
	b=ykRTitD4dOQ+NA3UkSM6SaO9MPJ3j3A8b12Ej/t4MkcJ4RScYhs9PDivjL52GEUKSJZk
	 oEblNAU5ek9nI6rt6kbRfEOGqLWreu3F0+2htScnj4/ulwIBXfxQQa8FB1un3loJCAaDs
	 xYh2CU2f1vPJb9jCWkCNtjWH3MxKPeGjqub3C2DDr9IoVJqb/17HHB1GLmAM6HYcXIIve
	 hoBdB96pJQ7uw3vmogKYMB2JDFgsvxCDhq31JUa14DNuwbu23EYfyzkjrg64RPyEFpnUx
	 /viLtDRqqAW22xdVloXC46qStVk/i9zdD0JmvTcSCv491gR8VXqnqv/VrRVqddrOqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=czqbyR8Ci4Z2ilJ4Xn258A9cmjXO7Fsh7MdvCuoAYBc=;
	b=klv5WWyNoV7wKsGtgaiutpxm8JTgDKIhbA3ekgkwqe5JrXFuQyuN4shHi/InLL0gyXt9
	 V4y0RrGnmKXyRO14jL5zwDB/7Oju05jteLviCPPkF2Qiki7I8WeYBV3vj7HH9I5Eis3Mu
	 cucZX11OtyVtka2wSyf9i5mHYUGEndrH11s2AgzNpUTsnuqisHK89799tgtfrfP6e/gFE
	 q0DU4fulserx8Qn4ojf6kzUK6Bf5VaQvihXPr1pNFRgVgtbM83DFn4k5aOhiNpDlRqN9C
	 IxH1gFZ9IVSa4s+Em0qfMOBX9RC+bU2/FVNfRKK+nFEJt6o19ngh5iHRKW24tRB49+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzIR+dQS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InLvOPzR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87303606A320
	for <linux-remoteproc@vger.kernel.org>; Tue,  1 Dec 2026 07:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87303606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzIR+dQS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InLvOPzR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KnK4305491
	for <linux-remoteproc@vger.kernel.org>; Tue, 1 Dec 2026 07:02:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=czqbyR8Ci4Z
	2ilJ4Xn258A9cmjXO7Fsh7MdvCuoAYBc=; b=bzIR+dQSjQyTpKIDTGBDoizSMMJ
	J3HPCTjtL9Pk8SB6xuiS21UTg+rHNZeXJMdflNHVSBR65jfk5EqMV2SfcvcyNy6j
	kDMqehjul3/KFs/ZLPQQ7XGLJGssLrxm9CRJadTkfqUFC+/TlzKfOVX0vqlIhEID
	VrWmdR1FgSqRf1Nkm4dqsHOrS5di0ImLxrK5g/OY7InDlhMOUWOFCpS8RHJ9gxa5
	JYvD9wV8QxvZYf0FNIW9qzFbCjYl7qvmw/dy7X2sM5r9dNe1xJw3r/pyrKSONLkh
	bZ4TpDoQD7+ZlEpn4kAxNOSanPL+H6sUCRTGQABuYdPCy6HED3se2ROrMCA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbhwg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 07:02:33 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so1531660a12.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 23:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108553; x=1796713353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=czqbyR8Ci4Z2ilJ4Xn258A9cmjXO7Fsh7MdvCuoAYBc=;
        b=InLvOPzRLG47bLIh6LMf62a7PP0rTUkq2lvpY3M0uqkL3dZID02caMWtki2UEOoFoj
         1VaqG6KVOzYFBlC/HP16ycscFY01ByxgIJt5uR7ClZlp22Cwb6ChWx2aAoqg2RoKSQRQ
         9zv+6wI2+T34RghVwaZ59XfYQmA9lZptK6AYL0rwM3C9eAPKhbgdlsEtXY/WDQuHywa5
         nLBxs7J6fv/X+GKx7a/eXTqHCAbTOOEQiC2FYaDRgP6MHWWYE1ACzAFPsb5xBYQSX62v
         OZ9LvpcPmd20Z+WcJUbOJh4O/1sJNvodacX4d7u7l57upCgk3M2WCvS0FGUNDEUndPHe
         xtJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108553; x=1796713353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=czqbyR8Ci4Z2ilJ4Xn258A9cmjXO7Fsh7MdvCuoAYBc=;
        b=mnqipdL/SPeMe4tVtLWeRFMYIQ1b104sgxLbSW5fsQf/uD0nUYsG2QLJuntdLC2MdD
         fQ8koekRTI2J4RHmu27igstfZm3CKhtF/FDGGVSuMSa6DwZgC6rENEKvzFrGhcQcaNHC
         Ysu0dn9J7sbyILjlJbIJPvOfHgQO1tuNLUsLx0twprxbx8z7KXIL2iwHOu+S9u2flCja
         Ms+AMppWNUv64j+V0ojoHS23qvUMKn+fNkLOOnTGrcR73rfD7xD2kuYYyUFnFO5vx5fg
         EI/bRn8bvW0J7XP2eJNm58cOGQd27mxfvFD1V3sr3g5g5d3BFTFoKrST5mMpC8u+NPrk
         rgtA==
X-Forwarded-Encrypted: i=1; AL+hErGUNGwfNG45vayAACAZL2HNHADzS3rBiHO8tbO+yc06bory1Oy/TRcjOl8oMre9AHETjfAdqIhC4ye/VDWqRRYd@vger.kernel.org
X-Gm-Message-State: APuU4Z8aplFo6ElKssbeB21HmGU6exIfRfiAagRailRkjDJh84xKJRoN
	0LKoeLR3j62iB/47w8pEXNRrNxz4pLjviEkgifMuw48usk1g2XLyXyNGzrMhu+DUZs5rVKYIR/z
	l6dlRajX91ISkWeY9Y/m+8LQ/yd2DJz1howd/cSdm7Ximt+EEnV3vpQrxUfPX2meRErJioVHXKy
	NvylZ7qoAqbA==
X-Gm-Gg: AZFdTZdeCif3ZXldH8VemAv4RVkuq7sq3OIaURtBWsqXXGmlUNyR5e32KQ+952bXnrO
	xkrLY/UuNPI1egowLgXNUJ38IwvuaRbYt65wIq3fRTIyUeaSsJjbH3p6yz4HgrjcZAv/7zGjfJ5
	3/Kjt0eLiVlnti2wFU5sCB/Pq7kmeHUNWKZnh/nVcJh9KthtxEauWNNERI0avg2jdYJc3HPxwCP
	rnavEn9uXT83iRPS9O6xJW5O5YsVEIAgSnkMzVz9iBsVfOREmzgoX2rqLtiH0hOfQso7etJ4dCX
	AsYRkxRqKab8305fcssx335hHob/tR4dPKdkqMHWC26tLnGCykbgQFr5/7qgNG+96femS5v21xu
	JZNDup5xED6Y99A5ulU7oE1dQ/MkuIH9pEWUp9XCRBHh7x1vJS/PeMDy6/ZHwioDrDpF6EpqTeR
	LtENhOgXJaBsscBg31RfpRatnqpjkiNC0s
X-Received: by 2002:a17:903:32ce:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f03f16ac68mr366650595ad.44.1796108552450;
        Mon, 30 Nov 2026 23:02:32 -0800 (PST)
X-Received: by 2002:a17:903:32ce:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f03f16ac68mr366650085ad.44.1796108551673;
        Mon, 30 Nov 2026 23:02:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:31 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 7/8] remoteproc: qcom: pas: Enforce coupled stop/crash for HPASS ADSP clusters
Date: Tue,  1 Dec 2026 15:01:36 +0800
Message-ID: <20261201070137.360878-8-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e7109 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=bwIC9U_VGSMMqazqVpsA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX5hDsBQM5Xm5l
 f5scSMoKx9MSNUWDp3AIRCDXvFNiKr6PmTsTLUnX1uaRqXBls4yZD1FwK7jbhVlvUXPUEq2RXWj
 FsiCboj6wN2+4Obmk0EhpgJD2/Q6GRg=
X-Proofpoint-GUID: l9BzWZujBeA11v-PC--qW7N--6W7sTkp
X-Proofpoint-ORIG-GUID: l9BzWZujBeA11v-PC--qW7N--6W7sTkp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX3VpGSVWIGGLg
 rNmcXqb6RwzfnMqPHcy3O41okAxfKueARB+z2FK+9QXzWRM6hIlaBsb1R04lb+KBle7Kx08CrES
 QZdBAHTDlZh+Igl9EXf/T9PHOrrHThc2/0wzBZXppg/Qi9HnjH6356+FJJ+QcajIV5c5m0XiKBe
 UkIWYoXA2MiXN9AhMVK5yeUXw1d0md8BYz0lqDEFUI9aAs2DvGZQXHctFaVTt/rL2FzT/trfG/b
 3Fb7K4QcnVHmAkJCaNy/z/VX7lMTyJrrlCFKF8we72OAdBgkT7yoRGgr+ItwkagrkzpRAtx3aGw
 3ug+N92Zom8PYJNu6Hk7vp2Wm07hWc6NIKPNaFhQ7jT2Y7hHb6+1UScRLxzpdSdG35oKDXdpgOp
 LAmdEwhgyGqdPEJJpp8NSXjxtGINnUSKf15w39OfGH6IbMBEZ0t5ufAMiF68KXYdGUwF6zNrufL
 VK+lbAw//H0qIzFCM6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

The firmware of a Nord HPASS ADSP cluster cannot tolerate one member
being stopped or restarted independently of the others: doing so leaves
sysmon/glink_ssr notify requests to siblings timing out, and the whole
cluster unable to recover without manually stopping all three and
restarting them in dependency order.

Coordinate an explicit stop or crash of any member across the whole
cluster in two phases, since hardware testing showed that whichever
member's PAS/TZ hardware power-off happens chronologically last always
fails its own graceful shutdown ack (both the sysmon SSCTL QMI ack and
the SMEM-bit/IRQ ack), regardless of whether that member is the cluster
root.

Phase 1 fans the stop out to every participant concurrently via a
per-member work item and waits, at a barrier, for every participant to
finish requesting and awaiting its own graceful ack while the whole
cluster is still fully powered. Only once every participant has cleared
the barrier does phase 2 let each of them proceed to its actual PAS/TZ
hardware power-off, so no member is ever asking firmware to ack a
shutdown after a sibling's hardware is already gone. The fan-out has to
be deferred to a work item rather than calling rproc_shutdown() inline,
because qcom_pas_stop() runs with the remoteproc core holding the
stopping member's own rproc->lock, and reaching for a sibling's
rproc->lock from inside that critical section would risk an ABBA
deadlock against a concurrent operation on that sibling.

Membership in a round is decided once, by
qcom_pas_cluster_member_stops(), and recorded per member, so that the
participant count and the two counters it seeds can never diverge. The
crashed member that triggered the round is a participant even though its
rproc->state is still RPROC_CRASHED -- the core only sets RPROC_OFFLINE
after ops->stop() returns. So is a sibling that crashed concurrently:
its own recovery drives it through qcom_pas_stop() and thus the barrier,
and leaving it out would let it power off unsynchronized and start again
while the root is still being torn down. Such a sibling is neither
stopped by a work item, which would drop the power reference its
recovery holds, nor restarted by the cascade, which would boot it twice.

A participant whose work item does not get it into qcom_pas_stop()
after all, because rproc_shutdown() only dropped one of several power
references, or because the member is being removed and the work item
was cancelled, is withdrawn from the round, so that the rest of the
cluster is not left waiting for it.

On a crash, cascade the stop the same way but also auto-restart the
whole cluster root-first once every participant has fully powered off,
reusing the root_booted completion to keep non-root members'
qcom_pas_start() from racing ahead of the root's boot. The members to
restart are marked when the round starts, and the cascade picks them one
at a time under the cluster lock, as membership may change while it
runs. An explicit stop leaves the ordered restart to users or
higher-level policy.

Instances whose descriptor names no cluster are completely unaffected,
since qcom_pas.cluster stays NULL for them.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 357 +++++++++++++++++++++++++++++
 1 file changed, 357 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 5c96b2b82903..3f6c2c7f2562 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -32,6 +32,7 @@
 #include <linux/soc/qcom/qmi_tmd.h>
 #include <linux/soc/qcom/smem.h>
 #include <linux/soc/qcom/smem_state.h>
+#include <linux/workqueue.h>
 #include <dt-bindings/power/qcom,rpmhpd.h>
 #include <dt-bindings/thermal/qcom,pas.h>
 
@@ -168,7 +169,11 @@ struct qcom_pas {
 
 	struct qcom_pas_cluster *cluster;
 	struct list_head cluster_node;
+	struct work_struct stop_work;
 	bool is_cluster_root;
+	bool in_cluster_stop;
+	bool self_recovering;
+	bool cascade_boot;
 };
 
 /**
@@ -179,6 +184,12 @@ struct qcom_pas {
  * @members:	list of struct qcom_pas, linked via cluster_node
  * @root:	the member owning the resources shared across the cluster
  * @root_booted: signaled once @root has started, cleared when it goes down
+ * @cascade_work: deferred work that restarts the cluster after a crash
+ * @cascade_crashed: true if the current round was triggered by a crash
+ * @stop_in_progress: re-entrancy guard: a coordinated stop is in flight
+ * @stop_pending: participants still owing a phase-1 graceful-ack attempt
+ * @stop_barrier: released once @stop_pending reaches 0
+ * @stop_done_pending: participants still owing a phase-2 hardware power-off
  * @refcount:	number of members currently attached to this cluster
  *
  * PAS instances whose descriptors reference the same qcom_pas_cluster_desc
@@ -193,6 +204,14 @@ struct qcom_pas_cluster {
 	struct qcom_pas *root;
 	struct completion root_booted;
 
+	struct work_struct cascade_work;
+	bool cascade_crashed;
+	bool stop_in_progress;
+
+	int stop_pending;
+	struct completion stop_barrier;
+	int stop_done_pending;
+
 	int refcount;
 };
 
@@ -207,9 +226,106 @@ struct qcom_pas_cluster {
  */
 #define QCOM_PAS_CLUSTER_ROOT_BOOT_TIMEOUT	(10 * HZ)
 
+/*
+ * How long a member waits at the phase-1 barrier for the rest of the cluster,
+ * in case a participant never reaches it at all (e.g. rproc_stop() bails out
+ * before calling ops->stop).
+ */
+#define QCOM_PAS_CLUSTER_STOP_TIMEOUT		(20 * HZ)
+
 static LIST_HEAD(qcom_pas_cluster_list);
 static DEFINE_MUTEX(qcom_pas_cluster_list_lock);
 
+static void qcom_pas_cluster_withdraw(struct qcom_pas *pas);
+
+static void qcom_pas_stop_work_fn(struct work_struct *work)
+{
+	struct qcom_pas *pas = container_of(work, struct qcom_pas, stop_work);
+
+	rproc_shutdown(pas->rproc);
+
+	/*
+	 * rproc_shutdown() only gets to qcom_pas_stop() once the last rproc
+	 * power reference is dropped, and not at all if the member went down
+	 * in the meantime. Either way the member then never reaches the
+	 * barrier, so take it out of the round rather than leave the rest of
+	 * the cluster waiting on it. A no-op if it did take part.
+	 */
+	qcom_pas_cluster_withdraw(pas);
+}
+
+/*
+ * Pick the next member the cascade has to boot, root first, see
+ * qcom_pas_cluster_cascade_work().
+ */
+static struct qcom_pas *qcom_pas_cluster_next_boot(struct qcom_pas_cluster *cluster)
+{
+	struct qcom_pas *pas;
+
+	guard(mutex)(&cluster->lock);
+
+	if (cluster->root && cluster->root->cascade_boot) {
+		cluster->root->cascade_boot = false;
+		return cluster->root;
+	}
+
+	list_for_each_entry(pas, &cluster->members, cluster_node) {
+		if (pas->cascade_boot) {
+			pas->cascade_boot = false;
+			return pas;
+		}
+	}
+
+	return NULL;
+}
+
+/**
+ * qcom_pas_cluster_cascade_work() - restart a crashed cluster, root first
+ * @work:	the cluster's cascade_work
+ *
+ * Only ever scheduled from qcom_pas_cluster_stop_complete(), i.e. only after
+ * every participant has finished its own phase-2 hardware power-off, and only
+ * when the round that just finished was a crash; explicit stops never
+ * auto-restart.
+ */
+static void qcom_pas_cluster_cascade_work(struct work_struct *work)
+{
+	struct qcom_pas_cluster *cluster = container_of(work, struct qcom_pas_cluster,
+						       cascade_work);
+	struct qcom_pas *pas;
+	int ret;
+
+	/*
+	 * Only the participants qcom_pas_cluster_trigger_stop() marked with
+	 * cascade_boot are booted from here. Members driven by their own
+	 * crash-recovery thread are not marked: the origin, and any sibling
+	 * that crashed concurrently with it. Calling rproc_boot() on those
+	 * would either be a silent no-op or leak a power reference, since
+	 * rproc_boot_recovery() keeps the one it was entered with. Members
+	 * that joined or left since the round started are not marked either,
+	 * and each one is picked under cluster->lock, so that membership may
+	 * change while rproc_boot() runs.
+	 *
+	 * The root, when marked, has to be booted before any other member:
+	 * a dependent member's qcom_pas_start() blocks on cluster->root_booted,
+	 * and booting it first from this single-threaded work item would make
+	 * it wait out its timeout on a root boot this same thread has not
+	 * issued yet. A dependent booted while the root is still being
+	 * restarted by its own recovery blocks there until it is up.
+	 */
+	while ((pas = qcom_pas_cluster_next_boot(cluster))) {
+		ret = rproc_boot(pas->rproc);
+		if (!ret)
+			continue;
+
+		dev_err(pas->dev, "failed to restart cluster member: %d\n", ret);
+
+		/* Without the root none of its dependents can boot either */
+		if (pas->is_cluster_root)
+			break;
+	}
+}
+
 static struct qcom_pas_cluster *
 qcom_pas_cluster_get(const struct qcom_pas_cluster_desc *desc)
 {
@@ -232,6 +348,8 @@ qcom_pas_cluster_get(const struct qcom_pas_cluster_desc *desc)
 	mutex_init(&cluster->lock);
 	INIT_LIST_HEAD(&cluster->members);
 	init_completion(&cluster->root_booted);
+	init_completion(&cluster->stop_barrier);
+	INIT_WORK(&cluster->cascade_work, qcom_pas_cluster_cascade_work);
 	cluster->refcount = 1;
 	list_add_tail(&cluster->list, &qcom_pas_cluster_list);
 
@@ -271,6 +389,7 @@ static int qcom_pas_cluster_init(struct qcom_pas *pas,
 		return -ENOMEM;
 
 	pas->is_cluster_root = desc->cluster_root;
+	INIT_WORK(&pas->stop_work, qcom_pas_stop_work_fn);
 
 	scoped_guard(mutex, &pas->cluster->lock) {
 		list_add_tail(&pas->cluster_node, &pas->cluster->members);
@@ -288,12 +407,23 @@ static void qcom_pas_cluster_exit(struct qcom_pas *pas)
 	if (!cluster)
 		return;
 
+	/* Leave the cluster first, so that no new round can schedule stop_work */
 	scoped_guard(mutex, &cluster->lock) {
 		list_del(&pas->cluster_node);
 		if (cluster->root == pas)
 			cluster->root = NULL;
 	}
 
+	/*
+	 * A stop_work cancelled before it ran leaves this member owing the
+	 * current round its stop, so withdraw it from the round, which may
+	 * end it. Let a cascade started by that, or by any earlier round,
+	 * finish restarting the remaining members, rather than cancelling it.
+	 */
+	cancel_work_sync(&pas->stop_work);
+	qcom_pas_cluster_withdraw(pas);
+	flush_work(&cluster->cascade_work);
+
 	qcom_pas_cluster_put(cluster);
 	pas->cluster = NULL;
 }
@@ -354,6 +484,222 @@ static int qcom_pas_cluster_wait_for_root(struct qcom_pas *pas)
 	return 0;
 }
 
+/*
+ * A sibling that crashed concurrently with @origin is driven by its own
+ * recovery: that recovery calls into qcom_pas_stop(), so the sibling does reach
+ * this round's barrier, and it restarts the sibling afterwards, so the cascade
+ * must not restart it a second time.
+ *
+ * With recovery disabled nothing will drive its stop, so it cannot be enrolled.
+ */
+static bool qcom_pas_cluster_member_self_recovers(struct qcom_pas *member,
+						  struct qcom_pas *origin)
+{
+	return member != origin &&
+	       member->rproc->state == RPROC_CRASHED &&
+	       !member->rproc->recovery_disabled;
+}
+
+/*
+ * A member takes part in a coordinated stop if its hardware is still powered:
+ * either it is running or attached, or it crashed -- the origin, whose
+ * rproc->state is RPROC_CRASHED and only becomes RPROC_OFFLINE once its
+ * ops->stop() has returned, or a sibling that crashed concurrently and is being
+ * torn down by its own recovery.
+ *
+ * Leaving a concurrently crashed sibling out of the round would let it race
+ * ahead of the round it is nonetheless part of: it would power its hardware off
+ * without waiting for the rest of the cluster to be acked, and then start again
+ * while the root is still being torn down.
+ */
+static bool qcom_pas_cluster_member_stops(struct qcom_pas *member,
+					  struct qcom_pas *origin)
+{
+	if (member == origin)
+		return true;
+
+	if (qcom_pas_cluster_member_self_recovers(member, origin))
+		return true;
+
+	return member->rproc->state == RPROC_RUNNING ||
+	       member->rproc->state == RPROC_ATTACHED;
+}
+
+/**
+ * qcom_pas_cluster_trigger_stop() - begin a coordinated cluster stop
+ * @pas:	the member that is being stopped or has crashed
+ * @crashed:	true if @pas crashed, rather than being stopped explicitly
+ *
+ * Marks every member whose hardware is still powered as a participant of this
+ * round and fires off each *other* participant's own full stop concurrently
+ * via its stop_work, instead of one after another. This lets every
+ * participant's phase-1 graceful-ack attempt (see qcom_pas_stop()) run while
+ * all of them are still fully powered, so nobody is asking firmware to ack a
+ * shutdown after a sibling's hardware is already gone.
+ *
+ * A no-op if a coordinated stop is already in flight, e.g. when @pas is a
+ * sibling whose own stop was itself triggered by this same round: @pas is
+ * already marked as a participant and just goes on to take part in it.
+ *
+ * Must not call rproc_shutdown()/rproc_boot() directly from here: this runs
+ * from inside qcom_pas_stop(), which the remoteproc core calls with @pas's own
+ * rproc->lock held, and taking a sibling's rproc->lock synchronously from
+ * within that critical section would risk an ABBA deadlock against a
+ * concurrent operation on the sibling.
+ */
+static void qcom_pas_cluster_trigger_stop(struct qcom_pas *pas, bool crashed)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+	struct qcom_pas *member;
+	int active = 0;
+
+	guard(mutex)(&cluster->lock);
+
+	if (cluster->stop_in_progress)
+		return;
+
+	cluster->stop_in_progress = true;
+	cluster->cascade_crashed = crashed;
+
+	list_for_each_entry(member, &cluster->members, cluster_node) {
+		member->self_recovering = qcom_pas_cluster_member_self_recovers(member, pas);
+		member->in_cluster_stop = qcom_pas_cluster_member_stops(member, pas);
+		member->cascade_boot = member->in_cluster_stop && member != pas &&
+				       !member->self_recovering;
+		if (member->in_cluster_stop)
+			active++;
+	}
+
+	cluster->stop_pending = active;
+	cluster->stop_done_pending = active;
+	reinit_completion(&cluster->stop_barrier);
+
+	/*
+	 * Fan out while still holding the lock, so that membership cannot
+	 * change between counting the participants and scheduling them, and so
+	 * that a stop_work running immediately blocks in
+	 * qcom_pas_cluster_stop_barrier() until the counters above are in
+	 * place. schedule_work() does not sleep, so it is safe from here.
+	 *
+	 * A self-recovering participant is left alone: its own recovery already
+	 * drives it through qcom_pas_stop(), and calling rproc_shutdown() on it
+	 * from here would drop the rproc power reference that recovery holds.
+	 */
+	list_for_each_entry(member, &cluster->members, cluster_node) {
+		if (member == pas || !member->in_cluster_stop ||
+		    member->self_recovering)
+			continue;
+
+		schedule_work(&member->stop_work);
+	}
+}
+
+/**
+ * qcom_pas_cluster_stop_barrier() - wait for the whole cluster's phase-1 ack
+ * @pas:	the member calling this from inside its own qcom_pas_stop()
+ *
+ * Blocks this member's own hardware power-off until every other participant
+ * has also finished its phase-1 graceful-ack attempt (see qcom_pas_stop()).
+ * Bounded by QCOM_PAS_CLUSTER_STOP_TIMEOUT, proceeding to phase 2 anyway
+ * rather than hanging forever.
+ *
+ * A member that is not a participant of the current round, having already been
+ * powered off before it started, has no ack to contribute and must not touch
+ * the counters.
+ */
+static void qcom_pas_cluster_stop_barrier(struct qcom_pas *pas)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+
+	scoped_guard(mutex, &cluster->lock) {
+		if (!pas->in_cluster_stop)
+			return;
+		if (--cluster->stop_pending == 0)
+			complete_all(&cluster->stop_barrier);
+	}
+
+	if (!wait_for_completion_timeout(&cluster->stop_barrier,
+					 QCOM_PAS_CLUSTER_STOP_TIMEOUT))
+		dev_warn(pas->dev, "timed out waiting for cluster stop barrier\n");
+}
+
+/*
+ * Drop @pas from the current round, which ends with the last participant.
+ * Returns true if that was the last one, and the round was triggered by a
+ * crash, i.e. the caller has to schedule the root-first restart cascade.
+ */
+static bool qcom_pas_cluster_leave_round(struct qcom_pas *pas)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+
+	lockdep_assert_held(&cluster->lock);
+
+	pas->in_cluster_stop = false;
+
+	if (--cluster->stop_done_pending != 0)
+		return false;
+
+	cluster->stop_in_progress = false;
+
+	return cluster->cascade_crashed;
+}
+
+/**
+ * qcom_pas_cluster_stop_complete() - record this member's phase-2 completion
+ * @pas:	the member calling this from inside its own qcom_pas_stop()
+ *
+ * The last participant to call this, i.e. the last to finish powering off its
+ * own hardware, ends the round and, if it was triggered by a crash, schedules
+ * the root-first restart cascade.
+ */
+static void qcom_pas_cluster_stop_complete(struct qcom_pas *pas)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+	bool crashed;
+
+	scoped_guard(mutex, &cluster->lock) {
+		if (!pas->in_cluster_stop)
+			return;
+
+		crashed = qcom_pas_cluster_leave_round(pas);
+	}
+
+	if (crashed)
+		schedule_work(&cluster->cascade_work);
+}
+
+/**
+ * qcom_pas_cluster_withdraw() - take a participant out of the current round
+ * @pas:	a participant that will not go through qcom_pas_stop() after all
+ *
+ * For a participant whose stop_work did not get it to qcom_pas_stop(), either
+ * because rproc_shutdown() returned without stopping it or because the work
+ * was cancelled before it ran. It never reached the barrier, so account for
+ * both its phase-1 and phase-2 share, letting the round end without it. It is
+ * not restarted by the cascade either, as it was never stopped.
+ */
+static void qcom_pas_cluster_withdraw(struct qcom_pas *pas)
+{
+	struct qcom_pas_cluster *cluster = pas->cluster;
+	bool crashed;
+
+	scoped_guard(mutex, &cluster->lock) {
+		if (!pas->in_cluster_stop)
+			return;
+
+		dev_warn(pas->dev, "not stopped along with the cluster\n");
+
+		pas->cascade_boot = false;
+		if (--cluster->stop_pending == 0)
+			complete_all(&cluster->stop_barrier);
+
+		crashed = qcom_pas_cluster_leave_round(pas);
+	}
+
+	if (crashed)
+		schedule_work(&cluster->cascade_work);
+}
+
 static void qcom_pas_segment_dump(struct rproc *rproc,
 				  struct rproc_dump_segment *segment,
 				  void *dest, size_t offset, size_t size)
@@ -656,10 +1002,18 @@ static int qcom_pas_stop(struct rproc *rproc)
 			reinit_completion(&pas->cluster->root_booted);
 	}
 
+	if (pas->cluster)
+		qcom_pas_cluster_trigger_stop(pas, rproc->state == RPROC_CRASHED);
+
+	/* Phase 1: request and await this member's own graceful ack */
 	ret = qcom_q6v5_request_stop(&pas->q6v5, pas->sysmon);
 	if (ret == -ETIMEDOUT)
 		dev_err(pas->dev, "timed out on wait\n");
 
+	if (pas->cluster)
+		qcom_pas_cluster_stop_barrier(pas);
+
+	/* Phase 2: the whole cluster has acked, power the hardware off */
 	ret = qcom_pas_shutdown(pas->pas_id);
 	if (ret && pas->decrypt_shutdown)
 		ret = qcom_pas_shutdown_poll_decrypt(pas);
@@ -687,6 +1041,9 @@ static int qcom_pas_stop(struct rproc *rproc)
 	if (pas->smem_host_id)
 		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
 
+	if (pas->cluster)
+		qcom_pas_cluster_stop_complete(pas);
+
 	return ret;
 }
 
-- 
2.43.0

