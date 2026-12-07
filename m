Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639759;
	b=yyHLdAM6lmVQq/qcwYWqcVWlhff3OE3kU2pWNQwQRXoOiSzTqKOLRC462Vh++28V/hly
	 IHHWftbfiOQ1FTkjNmpcyyUJ9b/cqhEJTULM2H03Uz0oRJqF+6caf7SKHcNOcqcgRJHna
	 OvwCTiTba3+4EHf3mo27vrsIjZYXfHRRorPHC7sz83B0UnGxmTMrhzxJJJLbUA9BZ13XL
	 1Rk0qoAebvaoZVlFqLOI/8wn3kwepfEh6ysdDMK0pXTwq286Zh35z8uW/kjUPpaVpg9mw
	 Go9FRZO+vdrxxs3P8nJwpffxyAdD82M1wHr84GTKgAHzbh1BVxkvFDdDch+CqpzT02A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
	b=aHTAptdmLK3uU8FoeuLUaOiNNyWrYrLejJDKPUZsOqvie2FyaqrZo/J89tqPEA6AVt4W
	 Y0RVMZn6cJzlyZVn0I45ehv/tkpLJwYrdN42zzYXBOisfa5eZtds7gPJya1fBLrw+cWlX
	 CIAbAUMBl+Dfu0jZHtG8yo6UPewjONKHHF5ZdQYsrkfZbtXP9AMVxt3uKX6Twv3tMyGxA
	 0h6crVJiOx1oU+re2fb3SE5R/grUqYkm+nyOXL7DLgSclzCG7Xgosh86PHc1iTuhjZSZA
	 mYCv073ewDakkKWb1iehfIeCMh3L8+dD78AMLvpSHPkDNkVjRrNoc8e+aWBVPMTsaEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCEA606A31D
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 10:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQFg43347592
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 10:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=; b=WdXhMD1A/jGbaRIN
	LxgnHfbfrB0rFvkJsI+UyegjBGwvdgb7oKkEcBA1sc3pCFgWVEqm2GcFRTLx1wzV
	JE2xSD9TuoDPc4Mfdj0T1GMftAumAftZFMtd+zmlbdCz3go05DfjDt/esEDn/c9D
	heGhPf9ihFRU/5hDBgBwuDSF2XtuPTPvY+HyZ8DA623hDG7OmCJKO5UGj6UPf4CR
	xfFvy3qAkK9mZxRX6vnfOh3dVoQJoLBx+OL1xC54SJxMWi7W+tSEOhGC4VWGM93G
	WOghn77mSLcEHgtCv5y+sURPOKlw5G12bb5uxVR13F9wquKc1U4mYRDEo5yuWdPr
	UdncJg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56xef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 10:35:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so27689365ad.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 02:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639758; x=1797244558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=TCpj5xLRkgeFghY0xGpKlqFNhKQ0NPgPoyKykBsdu1ibBinTkDftunXLfJ573zFaoQ
         PGk01AZt0I4bb8bSbNYkCUgiIRbYi3+jldDT0qIkbGh2P3GOVjU72O7X3T7ysI5agcyp
         DLKWLfneG3LFuZdIkmLhD351qPPqiPR/x+oZUa8HKoNprHVUQLEjYad32egpU19eFE3J
         DN/U7mW3GWH13IAwiRN4feactz+tyfSir6HQjtzk3FSpNwqVPX6Mnw/D6jdzIX2Nn7G9
         QAfVCRnrM5ZxvI++3bGad/hZ9K+rlqyfsabpPxETaWnez06zM9mH7gJ+jWq2v7KAX1In
         YjhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639758; x=1797244558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=J/RnFE0w+NCJsmVoAr9VH25Jq2Q33PEAmdMspBk056p86rmLTSgqWMwwzz/s0iGbuH
         BsZbCKTb6XKYeZZd+uWnSmQcTHBV2ufy0DMbqy+qv9KC+OlnuDS5z6CNQ7QYKnARUUSE
         O+ZJkmrombkg+D6Wu2hhLDhSoiJoqQeXt4dc+vMtB1DY1R54lzt4HHxFTMWXc1CQ7mtQ
         fp5Mr2/ZqZt3dUYVPH7QQQbtiUqb4dh0EVIanMKKBb8AMhddo/6WVf0ZmK/4FCISgKHX
         vomcYrJ5VSQ4Kw4zEtsHa+RGGm4pyrloTGWDqpyCifhCFU2ATkEVdYGz6/UwFwEZeaFC
         chyw==
X-Forwarded-Encrypted: i=1; AL+hErEM1kIo+MFD6Kg9uqtkzFZxgqDPVmIo7yDgMheZmu48Wpq/ES682UeK8h3dpZL/4+Uka0h1jkGWgbN+ZijDjaMW@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Tfu/8BsOoioqBSTJaoB5zelRgCpWcQ8SxbVS+iKwZLi2rKeD
	WZMt7CFqaQtgrdYtOmktXrXNsELpStIhzBD38wIrj68LE0TUwwwyt1SrzqIdk0AF/xCYtbl64q4
	PmBQ4hqmUPUktvaNGw93hB17IzK+cfSZhVSd0m6KmnQX5QtBghptk160vZDNeqlhNj0iq6dV7
X-Gm-Gg: AZFdTZd89FSZIgS6cyNjqgrMBYyW5JqnTIEUi1LAv8/aAwcTfEofFN29AG82oOyT0Om
	G5VKN8sqoop+/J3Gg6aHgDW4UFN/wa4UrR4pyA4O1dhtyok5uUuARiUrTQM7dsAokPCnIf7dQd4
	oTnSnXO/3jnxx7EXSNbMTy2xyK7nc5i7IeDMM2sV3F3Emsg2ZGiSXPJ4mFtOPtT08IX2MWQ8CIo
	SwtaBXNy1DJDkwcQYvuAdPlj+ne+auv/IYxjHeCSAAr7SkDfgUdjscGXY/E+zVJGmk+8DQdS7YN
	6BbOqv5G18sxmHKjShjFPmWBTJpTIxIvAVcYPW2KXAkZ0fq3JhAqkpSy2tmve1HvPjQlZHOaHeQ
	x72hj4bfnUoH2K1B+LqtyC7FcweBPS/bR4RN5NnE0V8zj9IpuY2t8yQc2KednmsDJEYVJ8WgaaR
	mWltTvggwoTgEInAqXyKQx1zwVtD4cdoTOSPOkdJjPml4xzKwx3GaUCjSLgccS
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507345ad.43.1796639757776;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507135ad.43.1796639757279;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:35:56 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:05:33 +0530
Subject: [PATCH 1/2] dt-bindings: remoteproc: qcom: glymur: Add secondary
 GLink edge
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
Message-Id: <20261207-glink_support_secondary_channel-v1-1-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639748; l=2497;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=TIWH4KyfFD4KJ9Su8WCM5n6ewetK6W3/eCxznE29n4w=;
 b=jDa/hKrH5zBPahgrShRTJGmDFSIQ/6MJ0DMcHT/ILi+YJ/MImKe4qX99Rxu7UOwcgN/qgD3jt
 tYtZ8y2QL2wC+0KXl0APuIwqnhhC0RwJACy/x06/DFRQEgDZOJSg9Nj
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXx4rMfjkzWAT6
 mONbghlHkKWpkZg/O5bgIec82QiIJ2g0zmZX3Dx8Md2eVg5oMwz0ECB6kByrEOP86NrrwU8lkcl
 q36TsGgCmkFF7e372q3zgsGeh4yjN+Y=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b168c0e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=B3H3sj3Z_bBaOepo9eIA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: Or5jGWLAbANHJ2HdO0r3uE6rqszc7RiF
X-Proofpoint-ORIG-GUID: Or5jGWLAbANHJ2HdO0r3uE6rqszc7RiF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX68bjKJ72j6MF
 b80rKUpRrJBPUx2itIaAKKnF/7k8k4xnJ2Q6YnLOjHe1/oysrgbxDg+FFipjBeCiSU7QO4/B2YM
 nC2P0mcUBs8PTSbRYRmN9bFoLd9/6O+CBE2PPn84me5Z1mw3vVn63OIWaxZBg+9pD2oJPQg5Tsp
 J2+kG14UzyGzyj4N2UM3F1iUKbRJgMKEZiJJ33JQ6D1yzzwEEZGS5j98i3QFRnGXolkO7VtoITX
 14z86tEmuGgzl0TcCoC4D/AvL8Rdpe5CNm1pm+hZ8g6zy4RBumirYn8AVNg+aKbq8TQJAx25GwT
 9mdWwLjyTDOh7QBI+O8010aumHk+iZ6IIWwL0BdiY7GZdJ7EZUcw4Q5Ie9LOdE0ROqogWj/T0lj
 3I1+quL+BzchpF2bv1nJJWqqGOQzPf+t21mpqofwNEi5HPT05IZDlvFq2TJKEpicAX+d8zPOueM
 GYT6v7fHmGkB1jdAyEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

Glymur OOBMSS contains two processors running Zephyr, OOB-TEE and OOB-NS,
managed together by one PAS remoteproc instance. Each processor exposes its
own GLink transport, so the auxiliary processor needs a separate edge under
that remoteproc. Describe the optional secondary GLink edge connecting the
auxiliary processor to the host, reuse the generic GLink edge schema to
validate its transport properties, and extend the example to describe both
edges.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 .../bindings/remoteproc/qcom,glymur-oobmss-pas.yaml  | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
index 3aa96d2262f1..c74abc0fa418 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
@@ -24,9 +24,9 @@ description: |
   OOBMSS is booted by earlier-stage firmware and uses an XO clock and the
   CX and MX power domains. Shared Memory Point-to-Point (SMP2P) provides
   boot, shutdown, handover and ping/pong signaling, as well as fatal error
-  notifications. The subsystem exposes a secure GLink edge to the host,
-  with doorbell interrupts provided by the Inter-Processor Communication
-  Controller (IPCC).
+  notifications. The subsystem exposes secure and non-secure GLink edges
+  to the host, with doorbell interrupts provided by the Inter-Processor
+  Communication Controller (IPCC).
 
 properties:
   compatible:
@@ -94,6 +94,11 @@ properties:
     minItems: 2
     description: The names of the state bits used for SMP2P output
 
+  glink-edge-secondary:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description: GLink edge for the OOB auxiliary processor.
+    unevaluatedProperties: false
+
 required:
   - compatible
   - reg
@@ -151,4 +156,13 @@ examples:
             qcom,remote-pid = <20>;
         };
 
+        glink-edge-secondary {
+            interrupts-extended = <&ipcc 55
+                                         IPCC_MPROC_SIGNAL_GLINK_QMP
+                                         IRQ_TYPE_EDGE_RISING>;
+            mboxes = <&ipcc 55 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+            label = "oobmss_ns";
+            qcom,remote-pid = <21>;
+        };
+
     };

-- 
2.34.1

