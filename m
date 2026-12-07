Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4242F606A332
	for <qemu-trivial@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SOu8z9ym
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xaa7t-0007lW-HF; Mon, 07 Dec 2026 09:55:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa7q-0007lF-Jq
 for qemu-trivial@nongnu.org; Mon, 07 Dec 2026 09:55:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa7p-0007BO-20
 for qemu-trivial@nongnu.org; Mon, 07 Dec 2026 09:55:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796655333;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
 b=SOu8z9ymFGZ4rsD+M42VBzxE1QSo7YhCWfuGB7o6zRjrK0J05gkhKr87l96n5JxGvcPI2o
 JRuTHQkZQkP5Yp+Qa61bkwlkeo3i5zgBy2RI9BwlbRHK1F+jB7oco5vkkr0Jffp5PGtP2s
 obqhON538zUiq9VqCog1gc0TRuPBRSA=
X-MC-Rep: binary re single
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-613-GAPvdHxgMLySnW62pYt_Mw-1; Mon, 7 Dec 2026 14:55:29 +0000
X-MC-Unique: GAPvdHxgMLySnW62pYt_Mw-1
X-Mimecast-MFC-AGG-ID: GAPvdHxgMLySnW62pYt_Mw_1796655328
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-341eff9e381so7014200eec.1
 for <qemu-trivial@nongnu.org>; Mon, 07 Dec 2026 06:55:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796655327; x=1797260127;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
 b=ZiMrDEfU/ecd6Ey7+/oEmDlTWbQkVYnz1+iZzeue/BP7gdky4WsddeKvuBMmHykfhT
 PTxLfrE8CkjWj8XibAzngHf9wfHK/7vLy/3Zn/fKT0/bPcOns9mr1m18eWbLR4Htcadq
 ReShHXvVHJNUBrESMTcgTvtj6bW0sjqyBeT85ntYhpj+hs5uiIu8JjPjf7UQaRRwEy5l
 Tat3URsZ0wncodzjfjgRg5tt0iZVTcb9tU93ihBQiN9Zh5cN9bWHwcTQxdf2RQabqkuO
 xKil/FoNGgj0hnmje31zIitYA++XC4q6sZNvislzSwyXPtP74FayjBV62otSE0cju/kt
 zNGw==
X-Forwarded-Encrypted: i=1;
 AL+hErHr9wosZfh0F9tFyg8yEsH12ikqlEqMK4WkzlsN+GuG4H2vcYLa2fmETCkbbMzEATp0RyHC73kzhnWWN2g=@nongnu.org
X-Gm-Message-State: APuU4Z8i26c32ADnRP18iXF9CuxBL4L4wvnraxSgTjGOdvaBf5G/kip0
 QsBY9cgMMBPZiquqD86kCvnQpPc8eD3DRerTEDadImYbAZlYzLpNFV6iDPGl8fx+wEO5LiY+Cbd
 Be7OGe7QVj1J68bmrdt/DtaIlpjijBozXpLlwyIb4jJnk10BEGnVqqC2ibmM=
X-Gm-Gg: AZFdTZdjOhi2qBfCcuqMtCyVOzY5nt+/kUCY74FLkjHp2rXxmIxb7EGe5CImT3foQRs
 kaGTiCnCHB4ZkSSvrBakYYa3KQ5hc8wLIGbxCu0EbA3wwFcG4g7IVPZlqBgvj1fyGemLEy8FaXi
 zckqgb1QL46tZODAdfPYlQ+Kfj+fIz3gAq4L4gd/vUOo4zb2GnM8IDJrevsQi74Fg+Eb1LvixQ1
 mQfNONW2WpcHZJ/FuYph9nEkj7Ki3RZXzoLXg5zZWjQZrLmEoqtRWiYR93K1PkGv0Um4EiNXH4j
 QEDuXWXJmBtqBZO2djUYDv6/3JQAhIcTUax4F/mX/wQDH6GGTDxxrPUkxKPdl7T+qT/FiqcpXvI
 G+oCQX64Ax4LNFYh3mrmGl6Go721vy46020DffjbkR/iYULQa5x6HP/b8rnijF2hAqMnc/K3vpZ
 8nu7Qpj7Moig==
X-Received: by 2002:a05:701a:c9e2:20b0:1b5:bcb7:2176 with SMTP id
 a92af1059eb24-1b5d70de060mr10134056c88.16.1796655327463; 
 Mon, 07 Dec 2026 06:55:27 -0800 (PST)
X-Received: by 2002:a05:701a:c9e2:20b0:1b5:bcb7:2176 with SMTP id
 a92af1059eb24-1b5d70de060mr10134028c88.16.1796655326903; 
 Mon, 07 Dec 2026 06:55:26 -0800 (PST)
Received: from ani-lenovo.lan ([106.219.132.228])
 by smtp.googlemail.com with ESMTPSA id
 a92af1059eb24-1b5d642e254sm36750505c88.4.2026.12.07.06.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:55:26 -0800 (PST)
From: Ani Sinha <anisinha@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>
Cc: Ani Sinha <anisinha@redhat.com>, qemu-trivial@nongnu.org,
 kvm@vger.kernel.org, qemu-devel@nongnu.org
Subject: [PATCH 1/3] sev: cosmetic - add a comment explaining inspection of vm
 state
Date: Mon,  7 Dec 2026 20:24:25 +0530
Message-ID: <20261207145431.51847-2-anisinha@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207145431.51847-1-anisinha@redhat.com>
References: <20261207145431.51847-1-anisinha@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nRvPGbdWwwilDrnToTDQytwIelORk9akgZbrUuRAed0_1796655328
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A comment is added that helps to clarify why we are inspecting the guest state
from a function that is called during the sev guest reset.

CC: qemu-trivial@nongnu.org
Signed-off-by: Ani Sinha <anisinha@redhat.com>
---
 target/i386/sev.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac..aee771f692 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2063,6 +2063,22 @@ static void sev_handle_reset(Object *obj, ResetType type)
     SevCommonState *sev_common = SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
     SevCommonStateClass *klass = SEV_COMMON_GET_CLASS(sev_common);
 
+    /*
+     * This callback is meant to be executed only for sev-es and sev-snp
+     * guests that are being reset. When the confidential guest is
+     * first initialized, the reset callback is called from
+     * qemu_machine_creation_done() -> qdev_machine_creation_done() ->
+     * qemu_system_reset() -> pc_machine_reset() -> qemu_devices_reset()
+     * At that point, qmp_x_exit_preconfig() -> qmp_cont() -> vm_start()
+     * has not been called yet, so the state of the VM is not in running state
+     * yet.
+     * Therefore, this check makes sure that this function bails out in this
+     * case.
+     * launch_finish() in vm initialization case is called from
+     * qpm_cont() -> vm_start() -> vm_prepare_start() -> vm_state_notify()
+     * which calls handlers registered using qemu_add_vm_change_state_handler()
+     * including sev_vm_state_change().
+     */
     if (!runstate_is_running()) {
         return;
     }
-- 
2.56.0


